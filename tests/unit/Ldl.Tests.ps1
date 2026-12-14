#Requires -Version 7.0
#Requires -Modules Pester

BeforeAll {
    $repo = (Resolve-Path "$PSScriptRoot/../..").Path
    $script:sync = Join-Path $repo 'scripts/Sync-Ldl.ps1'
    $script:inputFile = 'ldl/requirements/cli/check.requirements.ldl'
    $script:fixture = @'
{
  specVersion = "1.0", format = "ldl-requirements-draft/1",
  feature = {
    id = "F-999", title = "Review a build", tags = ["@cli", "@O-29"],
    path = "cli/check.feature", background = ["Given a candidate"]
  },
  scenarios = [
    { id = "F-999-01", status = "Approved", title = "Inspect <result>",
      ticket = "fixture", approval = "test-only", tags = ["@G-04"],
      steps = ["When I inspect the build", "Then I see <result>"],
      examples = [{ columns = ["result"], rows = [["passed"], ["failed"]] }] },
    { id = "F-999-02", status = "Draft", title = "Unreviewed" },
    { id = "F-999-03", status = "Retired", title = "Old", reason = "Replaced" }
  ],
  relationships = [
    { id = "verify", from = "aa-sdlc/framework@1.0.0#policy/O-29", relation = "governs", to = "F-999#scenario/F-999-01" }
  ]
}
'@
}

Describe 'LDL governance' {
    It 'keeps numbered decisions, scoped amendments and workflow membership aligned' {
        $platform = if ($IsWindows) { 'windows' } elseif ($IsMacOS) { 'darwin' } else { 'linux' }
        $arch = [Runtime.InteropServices.RuntimeInformation]::ProcessArchitecture.ToString().ToLowerInvariant().Replace('x64', 'amd64')
        $cli = "$repo/.config/node_modules/@devpossible/ldl/native/ldl-$platform-$arch"
        if ($IsWindows) { $cli += '.exe' }
        $library = & $cli read "$repo/ldl/framework.governance.ldl" | ConvertFrom-Json -AsHashtable
        $LASTEXITCODE | Should -Be 0
        foreach ($decision in Get-ChildItem "$repo/docs/decisions/0*.md") {
            $number = $decision.Name.Substring(0, 4)
            $entry = $library.decisions["ADR$([int]$number)"]
            $entry.number | Should -Be $number
            $entry.source | Should -Be "docs/decisions/$($decision.Name)"
        }
        $library.decisions.ADR22.amends | Should -Be ADR21
        $library.decisions.ADR22.scope | Should -Match 'Timing'
        $library.decisions.ADR24.status | Should -Be proposed
        foreach ($set in Get-ChildItem "$repo/src/aa-sdlc/workflow/guidance-sets/*.yaml") {
            $data = ConvertFrom-Yaml (Get-Content $set.FullName -Raw)
            ($library.guidanceSets[$data.id] -join ',') | Should -Be ($data.guidance -join ',')
        }
    }
}

Describe 'LDL project sync' {
    BeforeEach {
        $project = Join-Path $TestDrive ([guid]::NewGuid().ToString())
        New-Item -ItemType Directory -Path "$project/ldl/requirements/cli" -Force | Out-Null
        Copy-Item "$repo/ldl/*.ldl", "$repo/ldl/*.template.md" -Destination "$project/ldl"
        Set-Content -LiteralPath "$project/$inputFile" -Value $fixture -NoNewline
    }

    It 'publishes approved behavior with executor tags, shared setup and examples while retaining all review statuses' {
        & $sync -ProjectRoot $project
        $feature = Get-Content -LiteralPath "$project/features/cli/check.feature" -Raw
        $feature | Should -Match '@cli @O-29 @F-999'
        $feature | Should -Match 'Background:\s+Given a candidate'
        $feature | Should -Match '@G-04 @F-999-01\s+Scenario Outline: Inspect <result>'
        $feature | Should -Match 'Examples:\s+\| result \|\s+\| passed \|\s+\| failed \|'
        $feature | Should -Not -Match 'Unreviewed|Old'
        $review = Get-Content -LiteralPath "$project/docs/knowledge/Requirements/cli/check.md" -Raw
        $review | Should -Match 'Unreviewed'
        $review | Should -Match 'Retired'
        & $sync -ProjectRoot $project -Check
        Set-Content "$project/features/cli/check.feature" 'locally edited'
        { & $sync -ProjectRoot $project -Check } | Should -Throw '*gherkin*'
        (Get-Content "$project/features/cli/check.feature") | Should -Be 'locally edited'
    }

    It 'rejects unknown policy references before writing anything' {
        Set-Content "$project/$inputFile" ($fixture.Replace('policy/O-29', 'policy/missing'))
        { & $sync -ProjectRoot $project } | Should -Throw '*links*'
        Test-Path "$project/features" | Should -BeFalse
    }

    It 'checks review pages including changes that have no effect on executable scenarios' {
        & $sync -ProjectRoot $project
        $page = "$project/docs/knowledge/Requirements/cli/check.md"
        Set-Content $page 'hand edit'
        { & $sync -ProjectRoot $project -Check } | Should -Throw '*check.md is missing or stale*'
        (Get-Content $page) | Should -Be 'hand edit'
        & $sync -ProjectRoot $project
        Set-Content "$project/docs/knowledge/Requirements/obsolete.md" 'old'
        { & $sync -ProjectRoot $project -Check } | Should -Throw '*Unexpected requirement page*'
    }

    It 'requires a matching registry entry for every template slot' {
        Add-Content "$project/ldl/tenets.template.md" '{{T-01}}'
        { & $sync -ProjectRoot $project } | Should -Throw '*exactly once*'
    }

    It 'rejects a CLI feature that the integration runner would silently skip' {
        Set-Content "$project/$inputFile" ($fixture.Replace('@cli', '@agent'))
        & $sync -ProjectRoot $project
        $problems = & "$repo/scripts/Test-FeatureStructure.ps1" -FeaturesRoot "$project/features"
        $problems | Should -Match 'integration runner'
    }

    It 'rejects ambiguous executors before writing a feature' {
        Set-Content "$project/$inputFile" ($fixture.Replace('@O-29', '@health'))
        { & $sync -ProjectRoot $project } | Should -Throw '*gherkin*'
        Test-Path "$project/features/cli/check.feature" | Should -BeFalse
    }
}
