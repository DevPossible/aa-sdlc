#Requires -Version 7.4
#Requires -Modules powershell-yaml
<#
.SYNOPSIS
    Generate or verify an installed project's full LDL workspace from the repository root.
.DESCRIPTION
    Use -Check -Staged in the hook. CI supplies a trusted -Base revision and an
    independently reviewed -Evidence snapshot for new or changed approvals.
#>
[CmdletBinding()]
param(
    [switch]$Check,
    [switch]$Staged,
    [string]$Base,
    [string]$Evidence,
    [switch]$Snapshot,
    [string]$Cli = 'ldl'
)

$ErrorActionPreference = 'Stop'
$repo = $PWD.Path
$temp = Join-Path ([IO.Path]::GetTempPath()) ('aa-ldl-' + [guid]::NewGuid())
$cliPath = (Get-Command $Cli -CommandType Application, ExternalScript -ErrorAction Stop | Select-Object -First 1).Source

function Invoke-ProjectLdl {
    $lines = & $cliPath @args
    if ($LASTEXITCODE -ne 0) { throw "LDL $($args[0]) failed with exit $LASTEXITCODE." }
    $lines -join "`n"
}

function Get-Digest($Value) {
    $json = ConvertTo-Json -InputObject $Value -Depth 100 -Compress
    [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($json))).ToLowerInvariant()
}

function Test-RootPath([string]$Path) {
    if ($Path -notmatch '^[a-zA-Z0-9_./ -]+$' -or $Path.Split('/') -match '^($|\.git)$|[. ]$') { throw "Unsafe LDL path $Path" }
    $parent = $PWD.Path
    foreach ($part in $Path.Split('/')) {
        $parent = Join-Path $parent $part
        if ((Get-Item -LiteralPath $parent -Force -ErrorAction SilentlyContinue).LinkType) { throw "Linked path $parent" }
    }
}

function Get-WorkspacePattern([string]$File, [string]$Folder, [string[]]$Kinds) {
    $workspace = Invoke-ProjectLdl read $File | ConvertFrom-Json
    $allowed = foreach ($kind in $Kinds) {
        foreach ($ext in $extensions) { "*.$kind.$ext" }
    }
    if ($workspace.folder -cne $Folder -or !$workspace.recursive -or
        @($workspace.include | Where-Object { $_ -cnotin $allowed }).Count -or
        @($workspace.PSObject.Properties.Name | Where-Object { $_ -notin 'specVersion', 'format', 'folder', 'include', 'recursive' }).Count) {
        throw "Unexpected workspace scope in $File. Restore the full project workspace."
    }
    foreach ($kind in $Kinds) {
        if (!($workspace.include -clike "*.$kind.*")) { throw "Missing $kind workspace scope in $File." }
    }
    $workspace.include
}

function Get-WorkspaceFile([string]$Name) {
    $matchesFound = @($extensions | ForEach-Object { "$source/$Name.workspace.$_" } | Where-Object { Test-Path -LiteralPath $_ -PathType Leaf })
    if ($matchesFound.Count -ne 1) { throw "Expected one $Name workspace in $source." }
    $matchesFound[0]
}

function Get-ScenarioRecord($Document, $Scenario) {
    [ordered]@{
        feature = $Document.feature.id
        status = $Scenario.status
        ticket = $Scenario.ticket
        approval = $Scenario.approval
        content = Get-Digest @($Document.feature, $Scenario)
    }
}

function Test-PreviousReview([string]$Revision) {
    $commit = git -C $repo rev-parse --verify --end-of-options "$Revision^{commit}"
    if ($LASTEXITCODE) { throw "Missing comparison revision $Revision" }
    $paths = git -C $repo -c core.quotepath=false ls-tree -r --name-only $commit -- "$source/requirements"
    if ($LASTEXITCODE) { throw 'Cannot inspect base requirements.' }
    foreach ($path in $paths) {
        if ($path -cnotmatch '\.requirements\.(ldl(\.ton)?|ton)$') { continue }
        $old = git -C $repo show "${commit}:$path"
        if ($LASTEXITCODE) { throw "Cannot inspect $path" }
        $copy = Join-Path $temp 'base.requirements.ldl'
        [IO.File]::WriteAllText($copy, ($old -join "`n"))
        $doc = Invoke-ProjectLdl read $copy | ConvertFrom-Json
        if (!$ids.ContainsKey($doc.feature.id)) { throw "Missing feature $($doc.feature.id). Preserve history." }
        foreach ($scenario in $doc.scenarios) {
            $prior = Get-ScenarioRecord $doc $scenario
            $current = $records[$scenario.id]
            if (!$current -or $current.feature -cne $prior.feature) { throw "Missing or reassigned ID $($scenario.id)" }
            if ($current.content -ceq $prior.content) { continue }
            if ($prior.status -eq 'Retired') { throw "Changed retirement history for $($scenario.id)" }
            if ($current.status -eq 'Approved' -and $current.approval -ceq $prior.approval) {
                throw "Stale approval for $($scenario.id). Obtain review of the changed behavior."
            }
        }
    }
}

function Sync-Page([string]$Path, [string]$Text) {
    $Path = Join-Path $PWD.Path $Path
    if (Test-Path -LiteralPath $Path) {
        $old = [IO.File]::ReadAllText($Path).Replace("`r`n", "`n")
        if ($old -ceq $Text) { return }
        if (!$old.StartsWith('<!-- Generated from ')) { throw "Preserving unmanaged page $Path" }
    }
    if ($Check) { throw "Missing or stale $Path. Run Sync-Ldl.ps1." }
    [IO.Directory]::CreateDirectory((Split-Path $Path)) | Out-Null
    [IO.File]::WriteAllText($Path, $Text)
}

if ($Staged -and !$Check) { throw '-Staged requires -Check.' }
if ($Snapshot) { $Check = $true }
if ((Invoke-ProjectLdl version) -cne '0.10.0') { throw 'Expected LDL 0.10.0. Supply its executable with -Cli.' }
if ($Evidence) { $proof = Get-Content -LiteralPath $Evidence -Raw | ConvertFrom-Json -AsHashtable }
[IO.Directory]::CreateDirectory($temp) | Out-Null
Push-Location $repo
try {
    if ($Staged) {
        $index = Join-Path $temp 'index'
        $prefix = $index.Replace('\', '/') + '/'
        git checkout-index --all "--prefix=$prefix"
        if ($LASTEXITCODE) { throw 'Cannot materialize staged files.' }
        Set-Location -LiteralPath $index
        if (!$Base) {
            git -C $repo rev-parse --verify --quiet HEAD | Out-Null
            if (!$LASTEXITCODE) { $Base = 'HEAD' }
        }
    }
    $cfg = ConvertFrom-Yaml (Get-Content -LiteralPath aa.config.yaml -Raw)
    if ($cfg.scope -cne 'project' -or $cfg.requirements -cne 'ldl') { throw 'Expected a project with requirements: ldl.' }
    $source = $cfg.folders.ldl ?? 'ldl'
    $features = $cfg.folders.features ?? 'features'
    $reviews = $cfg.folders.reviews ?? 'docs/knowledge/Requirements'
    $roots = @($source, $features, $reviews)
    foreach ($root in $roots) {
        Test-RootPath $root
        if (@($roots | Where-Object { "$root/" -like "$_/*" }).Count -ne 1) { throw 'Overlapping LDL roots.' }
        if (Test-Path -LiteralPath $root) {
            foreach ($entry in Get-ChildItem -LiteralPath $root -Recurse -Force) {
                if ($entry.LinkType) { throw "Linked file $entry" }
            }
        }
    }
    $extensions = 'ldl', 'ton', 'ldl.ton'
    $requirementsWorkspace = Get-WorkspaceFile 'requirements'
    $reviewWorkspace = Get-WorkspaceFile 'review'
    if ($reviewWorkspace -cne $requirementsWorkspace.Replace('/requirements.workspace.', '/review.workspace.')) {
        throw 'Expected matching requirements and review workspace extensions.'
    }
    $patterns = @(Get-WorkspacePattern $requirementsWorkspace 'requirements' 'requirements')
    $reviewPatterns = @(Get-WorkspacePattern $reviewWorkspace '.' @('requirements', 'governance'))
    if (Compare-Object $patterns @($reviewPatterns -clike '*.requirements.*') -CaseSensitive) {
        throw 'Requirements and review workspace scopes disagree.'
    }
    if (!(Test-Path -LiteralPath "$source/requirements" -PathType Container)) { throw 'Missing requirements folder.' }
    $ids = @{}
    $records = [ordered]@{}
    $sources = [ordered]@{}
    $pages = @{}
    $governance = [ordered]@{}
    $approved = 0
    $files = @(Get-ChildItem -LiteralPath $source -File -Force -Recurse | Where-Object { $_.Extension -in '.ldl', '.ton' } | Sort-Object FullName)
    foreach ($file in $files) {
        $inputPath = [IO.Path]::GetRelativePath($PWD.Path, $file.FullName).Replace('\', '/')
        if ($inputPath -cin $requirementsWorkspace, $reviewWorkspace) { continue }
        if (!($reviewPatterns | Where-Object { $file.Name -clike $_ })) { throw "Unexpected LDL input $inputPath. Check workspace scope." }
        if ($file.Name -cmatch '\.governance\.(ldl(\.ton)?|ton)$') {
            $governance[$inputPath] = Get-Digest (Invoke-ProjectLdl read $inputPath)
            continue
        }
        if ($inputPath -cnotlike "$source/requirements/*") { throw "Unexpected LDL input $inputPath" }
        $json = Invoke-ProjectLdl read $inputPath
        $sources[$inputPath] = Get-Digest $json
        $doc = $json | ConvertFrom-Json
        $path = $doc.feature.path
        Test-RootPath "$features/$path"
        Test-RootPath $path
        if ($path -cnotmatch '\.feature$' -or $ids.ContainsKey($doc.feature.id)) { throw "Bad path or duplicate feature in $inputPath" }
        $ids[$doc.feature.id] = $true
        $page = "$reviews/" + ($path -creplace '\.feature$', '.md')
        if ($pages.ContainsKey($page)) { throw "Duplicate page $page" }
        $pages[$page] = $inputPath
        foreach ($scenario in $doc.scenarios) {
            if ($records.Contains($scenario.id)) { throw "Duplicate ID $($scenario.id)" }
            $records[$scenario.id] = Get-ScenarioRecord $doc $scenario
            if ($scenario.status -eq 'Approved') {
                if (!$scenario.ticket -or !$scenario.approval -or $scenario.ticket -eq 'Not recorded') { throw "Missing review for $($scenario.id)" }
                $approved++
            }
        }
    }
    if ($Base) { Test-PreviousReview $Base }
    if ($ids.Count -or $governance.Count) { $null = Invoke-ProjectLdl links --workspace $reviewWorkspace }
    $snapshotData = [ordered]@{ version = '0.10.0'; roots = $roots; sources = $sources; governance = $governance; scenarios = $records }
    if ($Evidence -and (Get-Digest $proof) -cne (Get-Digest $snapshotData)) { throw 'Reviewed snapshot differs from the candidate.' }
    if (Test-Path -LiteralPath $reviews) {
        foreach ($item in Get-ChildItem -LiteralPath $reviews -Filter '*.md' -Recurse -File) {
            $relative = [IO.Path]::GetRelativePath($PWD.Path, $item.FullName).Replace('\', '/')
            if (!$pages.ContainsKey($relative)) { throw "Unexpected page $relative. Review it before removal." }
        }
    }
    if ($approved) {
        $options = @('gherkin', '--strict', '--workspace', $requirementsWorkspace, '--out', $features)
        if ($Check) { $options += '--check' }
        $manifest = Invoke-ProjectLdl @options | ConvertFrom-Json
        if ($manifest.documents.Count -ne $ids.Count) { throw 'Incomplete export. Check workspace membership.' }
    } elseif ((Test-Path -LiteralPath $features) -and (Get-ChildItem -LiteralPath $features -Recurse -File -Force | Where-Object { $_.Name -notin '.gitkeep', '.gitattributes' })) {
        throw 'No Approved scenarios. Reconcile existing outputs explicitly before removal.'
    }
    foreach ($page in $pages.Keys) {
        $inputPath = $pages[$page]
        $markdown = (Invoke-ProjectLdl markdown $inputPath) -creplace '(?m)^\*\*Examples\*\* +$', '**Examples**'
        Sync-Page $page "<!-- Generated from $inputPath by scripts/aa-sdlc/Sync-Ldl.ps1 -->`n`n$($markdown.TrimEnd())`n"
    }
    if ($Snapshot) { $snapshotData | ConvertTo-Json -Depth 100 }
    else { Write-Host "LDL: $($ids.Count) features, $approved approved, $($records.Count) scenarios." }
} finally {
    Pop-Location
    Remove-Item -LiteralPath $temp -Recurse -Force
}
