#Requires -Version 7.0
<#
.SYNOPSIS
    Generate this repository's Gherkin and review pages, or check them without writing.
.DESCRIPTION
    Uses the project-local LDL release. The full requirements workspace owns features/.
    Never use a ticket selection to regenerate this tree.
#>
[CmdletBinding()]
param(
    [switch]$Check,
    [string]$ProjectRoot = (Join-Path $PSScriptRoot '..')
)

$ErrorActionPreference = 'Stop'
# Reuse the native executable bundled in the locked npm package across all page renders.
$platform = if ($IsWindows) { 'windows' } elseif ($IsMacOS) { 'darwin' } else { 'linux' }
$arch = [Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture.ToString().ToLowerInvariant().Replace('x64', 'amd64')
$cli = Join-Path $PSScriptRoot "../.config/node_modules/@devpossible/ldl/native/ldl-$platform-$arch"
if ($IsWindows) { $cli += '.exe' }
if (-not (Test-Path -LiteralPath $cli)) { throw "Missing LDL for $platform/$arch. Run npm ci --prefix .config first." }

function Invoke-ProjectLdl {
    $lines = & $cli @args
    if ($LASTEXITCODE -ne 0) { throw "LDL $($args[0]) failed (exit $LASTEXITCODE)." }
    $lines -join "`n"
}

function Sync-ReviewPage([string]$Path, [string]$Content) {
    $content = $Content.TrimEnd("`n") + "`n"
    if ((Test-Path -LiteralPath $Path) -and (Get-Content -LiteralPath $Path -Raw) -ceq $content) { return }
    if ($Check) { throw "$Path is missing or stale. Run ./scripts/Sync-Ldl.ps1." }
    $parent = Split-Path $Path
    if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Path $parent -Force | Out-Null }
    Set-Content -LiteralPath $Path -Value $content -NoNewline -Encoding utf8NoBOM
}

function Format-Registry([string]$Name, $Records) {
    $template = Get-Content -LiteralPath "ldl/$Name.template.md" -Raw
    $ids = @([regex]::Matches($template, '\{\{([OTG]-\d+)\}\}') | ForEach-Object { $_.Groups[1].Value })
    if (Compare-Object -ReferenceObject @($Records.Keys) -DifferenceObject $ids -CaseSensitive) {
        throw "The $Name template must reference each record exactly once."
    }
    foreach ($id in $ids) {
        $record = $Records[$id]
        if ($Name -eq 'tenets') {
            $body = "**$id $($record.statement)**`n$($record.rationale)"
        } elseif ($Name -eq 'guidance') {
            $body = $record.recommendation
        } else {
            $body = @(
                "*The stance:* $($record.requirement)"
                "*Why:* $($record.rationale)"
                "*Rejected:* $($record.alternatives -join ' ')"
                "*Would change our mind:* $($record.reviewQuestion)"
            ) -join "`n"
        }
        $template = $template.Replace("{{$id}}", $body)
    }
    $template
}

Push-Location $ProjectRoot
try {
    $version = (Get-Content "$PSScriptRoot/../.config/package.json" -Raw | ConvertFrom-Json).devDependencies.'@devpossible/ldl'
    if ((Invoke-ProjectLdl version) -ne $version) { throw "Expected LDL $version. Run npm ci --prefix .config." }
    $links = Invoke-ProjectLdl links --workspace ldl/review.workspace.ton | ConvertFrom-Json
    $governance = Invoke-ProjectLdl read ldl/framework.governance.ton | ConvertFrom-Json -AsHashtable
    $tenets = Format-Registry tenets $governance.tenets
    $opinions = Format-Registry opinions $governance.policies
    $guidance = Format-Registry guidance $governance.guidance

    $options = @('gherkin', '--strict', '--workspace', 'ldl/requirements.workspace.ton', '--out', 'features',
        '--executor-tag', '@cli', '--executor-tag', '@health', '--executor-tag', '@agent')
    if ($Check) { $options += '--check' }
    $index = Invoke-ProjectLdl @options | ConvertFrom-Json
    Sync-ReviewPage 'docs/tenets.md' $tenets
    Sync-ReviewPage 'docs/opinions.md' $opinions
    Sync-ReviewPage 'docs/guidance.md' $guidance

    $expected = @{}
    foreach ($doc in $index.documents) {
        $page = 'docs/knowledge/Requirements/' + ($doc.path -creplace '\.feature$', '.md')
        $expected[$page] = $true
        # LDL 0.9.0 leaves a space after the heading for an untitled Examples table.
        $markdown = (Invoke-ProjectLdl markdown "ldl/$($doc.input)") -creplace '(?m)^\*\*Examples\*\* +$', '**Examples**'
        Sync-ReviewPage $page "<!-- Generated from ldl/$($doc.input) by scripts/Sync-Ldl.ps1 -->`n`n$markdown"
    }
    foreach ($file in Get-ChildItem docs/knowledge/Requirements -Recurse -File -Filter '*.md') {
        $path = [IO.Path]::GetRelativePath($PWD.Path, $file.FullName).Replace('\', '/')
        if (-not $expected.ContainsKey($path)) { throw "Unexpected requirement page $path. Review it before removal." }
    }
    Write-Host "LDL: $($index.documents.Count) features, $($links.total) typed links, $($governance.tenets.Count) tenets, $($governance.policies.Count) opinions."
} finally { Pop-Location }
