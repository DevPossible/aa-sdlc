#Requires -Version 7.4
<#
.SYNOPSIS
    Rehearse conversion from local legacy page exports or tagged Gherkin without touching the originals.
.DESCRIPTION
    The default assessment returns inventory and findings. Supplying -Destination writes a fresh
    scratch directory with Draft and Retired records plus the inventory. Prior statuses and
    hashes are historical references. Review all proposed content before authorizing a cutover.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$SourceRoot,
    [Parameter(Mandatory)][ValidateSet('Pages', 'Gherkin')][string]$Format,
    [string]$Destination,
    [string]$Cli = 'ldl'
)

$ErrorActionPreference = 'Stop'
$parser = Import-Module "$PSScriptRoot/AaFeatures.psm1" -PassThru -Force
$source = (Resolve-Path -LiteralPath $SourceRoot).Path
if (!(Test-Path -LiteralPath $source -PathType Container)) { throw 'SourceRoot must be a directory.' }
if ($Destination) {
    $target = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
    if ((Test-Path -LiteralPath $target) -or $target.StartsWith($source + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Use a new scratch destination outside the source tree.'
    }
    if ((& $Cli version) -ne '0.10.0' -or $LASTEXITCODE) { throw 'LDL 0.10.0 is required for conversion.' }
}

function ConvertTo-LdlProposal($Feature, $OutputPath, $History, $SourceReference) {
    $meta = [ordered]@{ id = $Feature.Id; title = $Feature.Name; path = $OutputPath }
    if ($Feature.Tags.Count) { $meta.tags = @($Feature.Tags) }
    if ($Feature.Description.Count) { $meta.description = $Feature.Description -join "`n" }
    if ($Feature.Background.Count) { $meta.background = @($Feature.Background | ForEach-Object { "$($_.Keyword) $($_.Text)" }) }
    $keys = [ordered]@{ FE1 = "feature/$($Feature.Id)" }
    $scenarios = @(
        foreach ($s in $Feature.Scenarios) {
            if ($s.Id -cnotmatch "^$($Feature.Id)-\d+$" -or $seen.ContainsKey($s.Id)) { throw "Missing, inconsistent or duplicate scenario ID '$($s.Id)'." }
            $seen[$s.Id] = $true
            $keys["SC$($keys.Count)"] = "scenario/$($s.Id)"
            $History[$s.Id] = if ($Format -eq 'Pages') { $s.Status } else { 'Unknown' }
            $row = [ordered]@{ id = $s.Id; title = $s.Name; status = 'Draft' }
            if ($s.Status -eq 'Retired') {
                $row.status = 'Retired'
                $row.reason = 'Not recorded'
                $row.source = "$SourceReference#$($s.Id)"
            }
            if ($s.Tags.Count) { $row.tags = @($s.Tags) }
            if ($s.Steps.Count) { $row.steps = @($s.Steps | ForEach-Object { "$($_.Keyword) $($_.Text)" }) }
            if ($s.Kind -eq 'Scenario Outline') {
                if ($s.Examples.Count -lt 2) { throw "Missing examples for $($s.Id)" }
                $row.examples = @(@{ columns = $s.Examples[0]; rows = $s.Examples.GetRange(1, $s.Examples.Count - 1) })
            }
            $row
        }
    )
    $parts = @('specVersion = "1.1"', 'format = "ldl-requirements-draft/1"')
    $parts += 'feature = ' + (ConvertTo-Json -InputObject $meta -Depth 10 -Compress)
    $parts += 'entityKeys = ' + (ConvertTo-Json -InputObject $keys -Compress)
    if ($scenarios.Count) { $parts += 'scenarios = ' + (ConvertTo-Json -InputObject $scenarios -Depth 10 -Compress) }
    "{`n  $($parts -join ",`n  ")`n}`n"
}

$seen = @{}
$proposals = [ordered]@{}
$filter = if ($Format -eq 'Pages') { '*.md' } else { '*.feature' }
$report = @(
    foreach ($file in Get-ChildItem -LiteralPath $source -Filter $filter -Recurse -File -Force | Sort-Object FullName) {
        $relative = [IO.Path]::GetRelativePath($source, $file.FullName).Replace('\', '/')
        $item = [ordered]@{ input = $relative; sha256 = ''; feature = ''; path = ''; history = [ordered]@{}; problem = '' }
        try {
            if ($file.LinkType) { throw "Linked input $relative" }
            $item.sha256 = (Get-FileHash -LiteralPath $file.FullName).Hash
            $text = [IO.File]::ReadAllText($file.FullName)
            if ($text -match '(?i)<!-- Generated from ') { throw 'A generated review page cannot be imported.' }
            if ($Format -eq 'Pages') {
                $feature = & $parser { param($value) Read-FeaturePage -Markdown $value } $text
                if ($feature.File -notmatch '^[\w-]+$') { throw "Invalid page file stem '$($feature.File)'." }
                $path = $relative.Substring(0, $relative.LastIndexOf('/') + 1) + $feature.File + '.feature'
            } else {
                if ([regex]::Matches($text, '(?m)^\s*Feature:').Count -ne 1) { throw 'Expected exactly one feature.' }
                $feature = & $parser { param($value) Read-FeatureText -Text $value } $text
                $path = $relative
            }
            $item.feature = $feature.Id
            $item.path = $path
            if ($path -cnotmatch '^[a-zA-Z0-9_./ -]+\.feature$' -or $path.Split('/') -match '^($|\.git)$|[. ]$') { throw "Unsafe output path $path" }
            if ($feature.Id -cnotmatch '^F-\d+$' -or $seen.ContainsKey($feature.Id)) { throw "Missing or duplicate feature ID '$($feature.Id)'." }
            if ($proposals.Contains($path)) { throw "Duplicate output path $path" }
            $seen[$feature.Id] = $true
            $proposals[$path] = ConvertTo-LdlProposal $feature $path $item.history "sha256:$($item.sha256):$relative"
        } catch { $item.problem = $_.Exception.Message }
        [pscustomobject]$item
    }
)
if (!$report.Count) { throw "No $Format files found." }
if ($Destination) {
    New-Item -ItemType Directory -Path $target -ErrorAction Stop | Out-Null
    if (!($report | Where-Object problem)) {
        foreach ($item in $report) {
            $output = Join-Path $target ('requirements/' + ($item.path -creplace '\.feature$', '.requirements.ldl'))
            [IO.Directory]::CreateDirectory((Split-Path $output)) | Out-Null
            [IO.File]::WriteAllText($output, $proposals[$item.path])
            & $Cli read $output | Out-Null
            if ($LASTEXITCODE) { $item.problem = 'LDL validation failed. Preserve the source and resolve before migration.' }
        }
    }
    ConvertTo-Json -InputObject $report -Depth 8 | Set-Content -LiteralPath (Join-Path $target 'inventory.json') -Encoding utf8NoBOM
}
$report
if ($report | Where-Object problem) { throw 'Conversion blocked. Resolve all inventory findings before cutover.' }
