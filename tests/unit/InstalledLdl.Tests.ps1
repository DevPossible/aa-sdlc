#Requires -Version 7.0
#Requires -Modules Pester

BeforeAll {
    $repo = (Resolve-Path "$PSScriptRoot/../..").Path
    $sync = "$repo/src/aa-sdlc/scripts/Sync-Ldl.ps1"
    $platform = if ($IsWindows) { 'windows' } elseif ($IsMacOS) { 'darwin' } else { 'linux' }
    $arch = [Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture.ToString().ToLowerInvariant().Replace('x64', 'amd64')
    $cli = "$repo/.config/node_modules/@devpossible/ldl/native/ldl-$platform-$arch"
    if ($IsWindows) { $cli += '.exe' }
    $file = 'ldl/requirements/drink.requirements.ldl'

    function New-Draft {
        & $cli create $file --id F-001 --title Coffee --path drinks/coffee.feature | Out-Null
        & $cli add $file scenario F-001-01 --title Order --steps 'When I order' --steps 'Then I get coffee' | Out-Null
    }

    function Invoke-LdlSession([array]$Calls) {
        $id = 1
        $requests = @(
            '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"aa-test","version":"1"}}}'
            '{"jsonrpc":"2.0","method":"notifications/initialized"}'
            foreach ($call in $Calls) {
                $id++
                @{ jsonrpc = '2.0'; id = $id; method = 'tools/call'; params = $call } | ConvertTo-Json -Depth 10 -Compress
            }
        )
        $replies = @($requests | & $cli mcp --folder ldl/requirements --stdio 2>$null | ForEach-Object { $_ | ConvertFrom-Json })
        $LASTEXITCODE | Should -Be 0
        $replies.Count | Should -Be ($Calls.Count + 1)
        foreach ($reply in $replies | Select-Object -Skip 1) {
            $reply.result.isError | Should -BeFalse
            $reply.result.content[0].text | ConvertFrom-Json
        }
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
        Copy-Item "$repo/ldl/*.workspace.ldl" "$project/ldl"
        Push-Location $project
        "version: 1`nscope: project`nrequirements: ldl" | Set-Content aa.config.yaml
        '* text=auto eol=lf' | Set-Content .gitattributes
    }
    AfterEach { Pop-Location }

    It 'keeps MCP drafts private until save and distinguishes immediate creation from discard' {
        $name = 'drink.requirements.ldl'
        $create = @{ name = 'ldl_create'; arguments = @{ file = $name; id = 'F-001'; title = 'Drink'; path = 'drink.feature' } }
        $preview = Invoke-LdlSession @($create)
        Test-Path $file | Should -BeFalse
        $create.arguments.apply = $true
        $create.arguments.ifSha256 = $preview.sha256
        $add = @{ name = 'ldl_add'; arguments = @{
                file = $name; kind = 'scenario'; id = 'F-001-01'
                properties = @{ title = 'Order'; steps = @('When I order', 'Then I get coffee') }
            }
        }
        $discard = @{ name = 'ldl_discard'; arguments = @{ file = $name } }
        Invoke-LdlSession @($create, $add, $discard) | Out-Null
        Get-Content $file -Raw | Should -Not -Match 'F-001-01'
        $save = @{ name = 'ldl_save'; arguments = @{ file = $name } }
        Invoke-LdlSession @($add, $save) | Out-Null
        & $sync -Cli $cli
        Get-Content docs/knowledge/Requirements/drink.md -Raw | Should -Match 'F-001-01'
        Test-Path features/drink.feature | Should -BeFalse
    }

    It 'rehearses page and Gherkin imports without promoting historical scenarios' {
        $convert = "$repo/src/aa-sdlc/scripts/ConvertTo-Ldl.ps1"
        Import-Module "$repo/src/aa-sdlc/scripts/AaFeatures.psm1" -Force
        New-Item legacy/topic -ItemType Directory -Force | Out-Null
        $text = "@F-001`nFeature: Coffee`n  Background:`n    Given beans`n  @F-001-01`n  Scenario Outline: Cup`n    When I order <size>`n    Then I get coffee`n    Examples:`n      | size |`n      | large |"
        $text | Set-Content features/drink.feature
        ConvertTo-FeaturePage -Text $text -File drink | Set-Content legacy/topic/page.md
        $inventory = & $convert -SourceRoot legacy -Format Pages
        $inventory.history['F-001-01'] | Should -Be 'Approved'
        $page = & $convert -SourceRoot legacy -Format Pages -Destination pages -Cli $cli
        $page.path | Should -Be 'topic/drink.feature'
        $gherkin = & $convert -SourceRoot features -Format Gherkin -Destination converted -Cli $cli
        $gherkin.history['F-001-01'] | Should -Be 'Unknown'
        foreach ($doc in 'pages/requirements/topic/drink.requirements.ldl', 'converted/requirements/drink.requirements.ldl') {
            $result = & $cli read $doc | ConvertFrom-Json
            $result.scenarios[0].status | Should -Be 'Draft'
            $result.scenarios[0].examples[0].rows[0][0] | Should -Be 'large'
            $result.feature.background[0] | Should -Be 'Given beans'
        }
        { & $convert -SourceRoot features -Format Gherkin -Destination converted -Cli $cli } | Should -Throw '*new scratch*'
        (Get-Content legacy/topic/page.md -Raw).Replace('Approved', 'Retired') | Set-Content legacy/topic/page.md
        $retired = & $convert -SourceRoot legacy -Format Pages -Destination archived -Cli $cli
        $archive = & $cli read archived/requirements/topic/drink.requirements.ldl | ConvertFrom-Json
        $archive.scenarios[0].status | Should -Be 'Retired'
        $archive.scenarios[0].source | Should -Be "sha256:$($retired.sha256):topic/page.md#F-001-01"
        Copy-Item features/drink.feature features/duplicate.feature
        { & $convert -SourceRoot features -Format Gherkin -Destination blocked -Cli $cli } | Should -Throw '*Conversion blocked*'
        Test-Path blocked/requirements | Should -BeFalse
        '<!-- Generated from ldl/demo -->' | Set-Content legacy/topic/page.md
        { & $convert -SourceRoot legacy -Format Pages } | Should -Throw '*Conversion blocked*'
    }

    It 'supports zero and draft-only records without accepting stray generated output' {
        & $sync -Cli $cli -Check
        New-Draft
        & $sync -Cli $cli
        & $sync -Cli $cli -Check
        Get-Content docs/knowledge/Requirements/drinks/coffee.md -Raw | Should -Match 'Draft'
        'stale' | Set-Content features/old.feature
        { & $sync -Cli $cli -Check } | Should -Throw '*No Approved*'
    }

    It 'syncs legacy <ext> workspaces and preserves approval checks across renames' -ForEach @(
        @{ ext = 'ton' }
        @{ ext = 'ldl.ton' }
    ) {
        git init -q
        New-Approval
        $legacy = "ldl/requirements/drink.requirements.$ext"
        Move-Item $file $legacy
        foreach ($name in 'requirements', 'review') {
            $path = "ldl/$name.workspace.ldl"
            $body = (Get-Content $path -Raw) -replace 'include = .*', ('include = ["*.requirements.' + $ext + '"]')
            if ($name -eq 'review') { $body = $body.Replace('"]', ('", "*.governance.' + $ext + '"]')) }
            $body | Set-Content "ldl/$name.workspace.$ext"
            Remove-Item -LiteralPath $path
        }
        & $sync -Cli $cli
        $snapshot = & $sync -Cli $cli -Snapshot | ConvertFrom-Json -AsHashtable
        $snapshot.sources.Keys | Should -Contain $legacy
        git add -- $legacy
        git -c user.name=test -c user.email=test@example.invalid -c commit.gpgsign=false commit -qm 'test: legacy'
        $LASTEXITCODE | Should -Be 0
        Move-Item $legacy $file
        { & $sync -Cli $cli } | Should -Throw '*workspace scope*'
        Copy-Item "$repo/ldl/*.workspace.ldl" ldl
        { & $sync -Cli $cli } | Should -Throw '*one requirements workspace*'
        Remove-Item -LiteralPath "ldl/requirements.workspace.$ext", "ldl/review.workspace.$ext"
        & $sync -Cli $cli
        & $sync -Cli $cli -Check -Base HEAD
        (Get-Content $file -Raw).Replace('I get coffee', 'I get tea') | Set-Content $file
        { & $sync -Cli $cli -Check -Base HEAD } | Should -Throw '*Stale approval*'
    }

    It 'discovers legacy inputs in the new workspace alongside .ldl sources' {
        New-Draft
        Copy-Item "$repo/ldl/framework.governance.ldl" ldl/framework.governance.ldl.ton
        & $sync -Cli $cli
        $snapshot = & $sync -Cli $cli -Snapshot | ConvertFrom-Json -AsHashtable
        $snapshot.governance.Keys | Should -Contain 'ldl/framework.governance.ldl.ton'
        $snapshot.sources.Keys | Should -Contain $file
    }

    It 'checks the Git index independently and rejects approval reuse even after regeneration' {
        git init -q
        New-Approval
        git add .gitattributes aa.config.yaml ldl/requirements.workspace.ldl ldl/review.workspace.ldl $file features/ldl-gherkin.json features/drinks/coffee.feature docs/knowledge/Requirements/drinks/coffee.md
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
        Copy-Item "$repo/ldl/framework.governance.ldl" ldl
        { & $sync -Cli $cli -Check -Evidence reviewed.json } | Should -Throw '*snapshot differs*'
    }

    It 'protects manual pages and rejects ambiguous output roots and narrowed workspaces' {
        New-Draft
        New-Item docs/knowledge/Requirements/drinks -ItemType Directory -Force | Out-Null
        'manual' | Set-Content docs/knowledge/Requirements/drinks/coffee.md
        { & $sync -Cli $cli } | Should -Throw '*unmanaged page*'
        (Get-Content ldl/review.workspace.ldl -Raw).Replace('true', 'false') | Set-Content ldl/review.workspace.ldl
        { & $sync -Cli $cli } | Should -Throw '*workspace scope*'
        "folders:`n  reviews: features/review" | Add-Content aa.config.yaml
        { & $sync -Cli $cli } | Should -Throw '*Overlapping*'
    }
}
