#Requires -Version 7.0
#Requires -Modules Pester

BeforeAll {
    $repo = (Resolve-Path "$PSScriptRoot/../..").Path
    $sync = "$repo/src/aa-sdlc/scripts/Sync-Ldl.ps1"
    $platform = if ($IsWindows) { 'windows' } elseif ($IsMacOS) { 'darwin' } else { 'linux' }
    $arch = [Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture.ToString().ToLowerInvariant().Replace('x64', 'amd64')
    $cli = "$repo/.config/node_modules/@devpossible/ldl/native/ldl-$platform-$arch"
    if ($IsWindows) { $cli += '.exe' }
    $file = 'ldl/requirements/drink.requirements.ton'

    function New-Draft {
        & $cli create $file --id F-001 --title Coffee --path drinks/coffee.feature | Out-Null
        & $cli add $file scenario F-001-01 --title Order --steps 'When I order' --steps 'Then I get coffee' | Out-Null
    }

    function New-Approval {
        New-Draft
        & $cli update $file scenario SC1 --status Approved --ticket TEST-1 --approval demo-review --if-sha256 (Get-FileHash $file).Hash.ToLowerInvariant() | Out-Null
        & $sync -Cli $cli
    }
}

Describe 'Consumer LDL workflow' {
    BeforeEach {
        $project = Join-Path $TestDrive "project $([guid]::NewGuid())"
        New-Item -ItemType Directory -Path "$project/ldl/requirements", "$project/features" -Force | Out-Null
        Copy-Item "$repo/ldl/*.workspace.ton" "$project/ldl"
        Push-Location $project
        "version: 1`nscope: project`nrequirements: ldl" | Set-Content aa.config.yaml
        '* text=auto eol=lf' | Set-Content .gitattributes
    }
    AfterEach { Pop-Location }

    It 'supports zero and draft-only records without accepting stray generated output' {
        & $sync -Cli $cli -Check
        New-Draft
        & $sync -Cli $cli
        & $sync -Cli $cli -Check
        Get-Content docs/knowledge/Requirements/drinks/coffee.md -Raw | Should -Match 'Draft'
        'stale' | Set-Content features/old.feature
        { & $sync -Cli $cli -Check } | Should -Throw '*No Approved*'
    }

    It 'checks the Git index independently and rejects approval reuse even after regeneration' {
        git init -q
        New-Approval
        git add .gitattributes aa.config.yaml ldl/requirements.workspace.ton ldl/review.workspace.ton $file features/ldl-gherkin.json features/drinks/coffee.feature docs/knowledge/Requirements/drinks/coffee.md
        git -c user.name=test -c user.email=test@example.invalid -c commit.gpgsign=false commit -qm 'test: baseline'
        $LASTEXITCODE | Should -Be 0
        'unstaged' | Add-Content features/drinks/coffee.feature
        & $sync -Cli $cli -Check -Staged
        git add features/drinks/coffee.feature
        git restore --worktree --source HEAD features/drinks/coffee.feature
        { & $sync -Cli $cli -Check -Staged 2>$null } | Should -Throw '*gherkin failed*'
        (Get-Content $file -Raw).Replace('I get coffee', 'I get tea') | Set-Content $file
        & $sync -Cli $cli
        { & $sync -Cli $cli -Check -Base HEAD } | Should -Throw '*Stale approval*'
    }

    It 'binds review evidence to behavior and governance' {
        New-Approval
        & $sync -Cli $cli -Snapshot | Set-Content reviewed.json
        & $sync -Cli $cli -Check -Evidence reviewed.json
        Copy-Item "$repo/ldl/framework.governance.ton" ldl
        { & $sync -Cli $cli -Check -Evidence reviewed.json } | Should -Throw '*snapshot differs*'
    }

    It 'protects manual pages and rejects ambiguous output roots and narrowed workspaces' {
        New-Draft
        New-Item docs/knowledge/Requirements/drinks -ItemType Directory -Force | Out-Null
        'manual' | Set-Content docs/knowledge/Requirements/drinks/coffee.md
        { & $sync -Cli $cli } | Should -Throw '*unmanaged page*'
        (Get-Content ldl/review.workspace.ton -Raw).Replace('true', 'false') | Set-Content ldl/review.workspace.ton
        { & $sync -Cli $cli } | Should -Throw '*workspace scope*'
        "folders:`n  reviews: features/review" | Add-Content aa.config.yaml
        { & $sync -Cli $cli } | Should -Throw '*Overlapping*'
    }
}
