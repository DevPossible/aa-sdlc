# Development Environment

For an installed project see [LDL setup and verification](ldl-projects.md).
The SDK's own generator uses the locked package even when a different global CLI is present.
Set `AA_WEBSITE_PATH` to the matching website checkout before testing a methodology change.

**Status:** current. Last updated 2026-09-22.

What a fresh clone of this repository needs beyond what `./initialize.ps1` installs, which
tools enforce its conventions, and which framework requirements do not apply here and why. This
is the document O-16 and O-21 call the development environment configuration; `/aa-fw-health`
reads it to tell a recorded exception from an unexplained gap.

## What initialize installs

| Tool | For | Installed how |
|------|-----|---------------|
| Pester | the test tiers | PowerShell module, current user |
| powershell-yaml | the structural validators and the review generator | PowerShell module, current user |
| PSScriptAnalyzer | `./build.ps1 -Lint`: formatter check and static analysis of every `*.ps1` | PowerShell module, current user |
| Go toolchain (1.26 or later) | building and testing the `aa` CLI in `src/aa-sdlc-cli/` (decision record 0004) | winget `GoLang.Go` |

Nothing else is required. There is no seed data. `go mod tidy` fetches the module's one
dependency, a YAML library, from the Go module proxy on first build.

## Conventions enforced by tools (O-21)

| Language or format | Formatter | Linter | Runs from |
|--------------------|-----------|--------|-----------|
| PowerShell (`*.ps1`, `*.psd1`) | PSScriptAnalyzer `Invoke-Formatter`, settings in `PSScriptAnalyzerSettings.psd1` | PSScriptAnalyzer `Invoke-ScriptAnalyzer`, same settings | `./build.ps1 -Lint` |
| Go (`src/aa-sdlc-cli/**`) | `gofmt` | `go vet` | `./build.ps1 -Lint` |
| JavaScript (`src/aa-sdlc-cli/npm/aa-sdlc/bin/aa.js`, the one launcher file, decision record 0004) | none adopted for one file | none adopted; `node --check` at pack time | `./pack.ps1` |
| Workflow YAML (`src/aa-sdlc/workflow/**`) | text-convention check in `build.ps1 -Lint`: LF, no tabs, no trailing whitespace, final newline, two-space indent (decision record 0006) | `scripts/Test-WorkflowStructure.ps1` (shape, ids, cross-references) | `./build.ps1`, `./test.ps1 -Tier unit` |
| Gherkin (`features/**`) | text-convention check in `build.ps1 -Lint` (decision record 0006) | `scripts/Test-FeatureStructure.ps1` (one Feature, scenarios with Then and Given or When) | `./build.ps1`, `./test.ps1 -Tier unit` |
| Markdown (`docs/**`, `README.md`, `SKILL.md`) | text-convention check in `build.ps1 -Lint` (decision record 0006); 100-column wrap by convention | `scripts/Test-SkillStructure.ps1` for `SKILL.md` frontmatter; otherwise none | `./build.ps1`, `./test.ps1 -Tier unit` |

Per R-12, health warns that YAML, Gherkin, and Markdown have no linter beyond the structural
validators. That warning is expected and recorded here; it does not block. `.gitattributes`
fixes LF line endings for every text file so the convention check does not fight the checkout.

## Skill authoring aids

| Aid | Where | Use |
|-----|-------|-----|
| `scripts/Sync-SkillGuidance.ps1` | this repository | Regenerates the shared set files in `src/aa-sdlc/skills/aa-guidance/sets/` and every skill's Guidance section from the workflow data and `docs/guidance.md` (decision record 0012). Run after editing guidance, a guidance set, or a step's guidance; `scripts/Test-SkillGuidance.ps1` in the unit tier fails until you do. |
| `semantic-compressor` skill (v2.0.0, vendored) | `.claude/skills/semantic-compressor/`, invoked as `/semantic-compressor` in a Claude Code session on this repository | Fail-closed compression of skill or agent Markdown. For contributed or plugin prose, not the generated core skills, which measured at a 1.01 ratio (decision record 0011). Use `--min-word-ratio 1.1`, list guidance lines under `security_rules` in the inventory, and run `./test.ps1 -Tier unit` after any apply. Never installed for consumers: it sits outside `src/aa-sdlc/`. |

## Knowledge base (R-03)

The SDK authors its own requirements in `ldl/requirements/`. Install Node.js 22 or later
and run `npm ci --prefix .config` or `./initialize.ps1` to install the lockfile version
of LDL locally. Run `./scripts/Sync-Ldl.ps1` to refresh Gherkin and Markdown. Build and
unit tests verify the checked-in outputs offline. See the [authoring guide](../ldl/README.md).

## Secrets (G-38)

None. This repository holds no credentials and needs none to build, test, or pack. The ticket
system and knowledge base are reached through whatever connector the agent already has
(decision record 0002); their credentials live with the connector, never here.

## Deployed environments

None. This repository produces a package (`./pack.ps1` into `.dist/`); it deploys nothing and
runs nothing in an environment. Therefore:

- R-30's configuration-template check does not apply: there are no environments to template.
  The rest of R-30 (migrations, automation, runbooks) applies and is met by the root scripts
  and this document; there are no migrations.
- R-39 (environment settings apart from functional settings) is not applicable.
- R-38 (build once, promote) applies to the package: `pack.ps1` builds the artifact once and
  the release publishes that artifact; there is no per-environment rebuild.

## Connectors in scope (T-05)

| System | Recorded in | Connector at last check | Consequence |
|--------|-------------|-------------------------|-------------|
| Jira project AA | `aa.config.yaml` `conventions.ticket` | Atlassian connector present in the session; devpossible site not granted to it | R-02 and R-22 report unmet until the site is granted; steps produce local artifacts meanwhile |
| Confluence space AS | `aa.config.yaml` `conventions.knowledge` | same connector, same state | R-03 reports unmet until granted; decisions are in `docs/decisions/` regardless |
| GitLab remote | `git remote` | git CLI | R-01 and R-05 met; the pipeline runs here and nowhere else |
| GitHub mirror `DevPossible/aa-sdlc` | GitLab push mirror, protected branches only | none needed; GitLab pushes | private until the licence is chosen; never push to it directly |
| Azure DevOps `OpenSource/aa-sdlc` | GitLab push mirror, every branch | none needed; GitLab pushes | backup only; no pipeline definition may exist there. The mirror authenticates with an Azure DevOps personal access token named `gitlab-mirror-aa-sdlc` (scope: code write) that expires on 2027-09-21; when the mirror reports an authentication error, create a new token with the same scope and update the mirror URL in GitLab (Settings, Repository, Mirroring) |

## Test tiers (O-07)

| Tier | Home | Today |
|------|------|-------|
| unit | `scripts/Test-*.ps1` via `./test.ps1 -Tier unit`, plus the Go tests in `src/aa-sdlc-cli/` | structural and schema validators; the website currency check against the committed HEAD of `website-aasdlc-com` when it is checked out beside this repository (decision records 0007 and 0010), skipped with a warning otherwise; Go tests for config merging, `aa init`, `aa update`, and `aa plugin` |
| integration | `tests/integration/`: godog executes `features/cli/*.feature` (`@cli`) against the built binary | 26 scenarios: 25 pass, 1 pending (a second target does not exist yet) |
| e2e | `tests/e2e/`: Pester installs the packed npm tarballs into a temporary prefix and runs `aa setup` and `aa init`; also checks the health baseline names every requirement | 5 tests |

R-17 (a feature-file executor) is met for the `@cli` subset by godog (decision record 0005).
R-40 (every scenario named by a test) is not applicable to this repository: godog executes the
`@cli` feature files themselves, so no separate test names their scenario ids, and the `@agent`
and `@health` features are contracts that are reviewed, not executed.
`@health` scenarios are verified through the health baseline below; `@agent` scenarios are
contracts and are reviewed, not executed.

## Health baseline, 2026-09-22

The first run of `/aa-fw-health` against this repository, performed by following the skill by
hand (plan task C4). Install: target Claude Code, project scope, package at commit bd4b2c2,
7 skills of 52 steps (framework 7 of 8; every other discipline 0), 7 commands, no plugins.
Every unmet item below is addressed by a plan task or accepted here with a reason.

### Required and unmet

| Id | Status | How probed | Addressed by |
|----|--------|------------|--------------|
| R-02 | unmet | Atlassian connector present in the session; the devpossible site is not granted to it, so no ticket could be read | user authorises the connector for the site (decision 0002) |
| R-22 | unmet | config names project AA; no connector could confirm the project exists, and no branch or commit references a ticket yet | same connector authorisation; first ticket-anchored work |
| R-28 | unmet | 14 of the last 15 commits parse against the configured pattern; fea5773 does not | accepted: history is not rewritten; every commit since conforms |
| R-31 | unmet | 17 commits before 2026-09-22 carry an agent attribution trailer; fea5773 bundles nine concerns | accepted: history is not rewritten; the rule has held since O-17 |
| R-33 | unmet | no commit on the default branch references a ticket | first ticket-anchored work after the connector is authorised |
| R-41 | unmet | added 2026-09-27, after this baseline: `aa.config.yaml` has no ticket kind or state mapping, and the ticket project cannot be read to check one (R-02) | `/aa-fw-init` once the connector is authorised; `aa init` writes the default mapping for new projects |
| R-43 | unmet | added 2026-09-28, after this baseline: the ticket project's workflow, moves, parent links, and board cannot be read until the connector is authorised (R-02) | `/aa-fw-init` once the connector is authorised |
| R-44 | unmet | added 2026-09-28, after this baseline: `aa.config.yaml` records no `stack` or `tools` yet | `/aa-fw-init` records them: PowerShell 7, Git, Go, Pester, powershell-yaml, and the Gherkin runner the tests use |
| R-45 | unmet | added 2026-09-28, after this baseline: nothing to check until R-44 lists the tools; `./initialize.ps1` installs today's set | same |
| R-46 | SDK variant | The LDL manifest binds source and output checksums. Build and unit tests run `Sync-Ldl.ps1 -Check`. | See [decision 0023](decisions/0023-ldl-requirements.md) |
| R-47 | unmet (recommended) | added 2026-09-28: the unit tier and the release workflow run the check, but no local pre-commit hook does | `aa init` in a clone writes the hook |
| R-48 | unmet | added 2026-10-23, after this baseline: the framework's own doctrines are its tenets in `docs/tenets.md`; no doctrines page exists in the Overview section, and the knowledge base cannot be read until the connector is authorised (R-03) | `/aa-fw-init` drafts the doctrines page from `docs/tenets.md` once the knowledge base is reachable |
| R-51 | unmet | added 2026-12-14, after this baseline: the minimum life cycle cannot be judged without the state mapping (R-41); the connector now reaches project AA (AA-1 was created through it on 2026-12-14), so the workflow can be read | `/aa-fw-init` records the mapping and probes R-41, R-43 and R-51 |

### Everything else

| Id | Status | How probed |
|----|--------|------------|
| R-50 | not applicable | added 2026-12-14: `aa.config.yaml` sets no ticket filter; project AA serves only aa-sdlc work, this repository and the website (decision 0007) |
| R-49 | met | added 2026-11-10: this repository has no testing.fullSuite policy, so per-branch remains the default; config schema and CLI round-trip/merge tests cover the opt-in checkpoint policy |
| R-09 | met | PowerShell and Go by their formatters; YAML, Gherkin, Markdown, and JSON by the text-convention check in `build.ps1 -Lint` (decision record 0006) |
| R-01 | met | `git ls-remote` read main on the GitLab remote |
| R-03 | unmet (recommended) | same connector state as R-02; Confluence space AS recorded |
| R-04 | met | PowerShell 7.6.6 shell |
| R-25 | met | `docker --version` reported Docker 29.7.2 |
| R-05, R-06, R-07, R-08, R-16, R-18 | met | remote present; `docs/`, `features/`, `scripts/`, `src/`, `tests/` exist; `aa.config.yaml` parses; ticket pattern `AA-\d+` |
| R-10, R-11, R-19, R-20 | met | `build.ps1`, `test.ps1 -Tier unit`, `initialize.ps1 -SkipTools`, and `pack.ps1 -SkipTests` each ran to completion |
| R-21 | met | unit runs from `test.ps1`; `tests/integration/` and `tests/e2e/` exist and are empty, which O-07 allows |
| R-32 | met | `docs/decisions/` holds 0001 to 0003, contiguous, dated, four sections, no edits after acceptance |
| R-35 | met | `build.ps1 -Lint` passed on 8 scripts and failed on a seeded alias violation |
| R-12 | unmet (recommended) | no linter beyond the structural validators for YAML, Gherkin, Markdown; recorded above |
| R-17 | met for the `@cli` subset | godog runs `features/cli/*.feature` in the integration tier (decision record 0005); `@agent` scenarios have no executor by design |
| R-13 | unmet (recommended) | PowerShell has a skill in the user's scope; YAML, Gherkin, and Markdown have none dedicated |
| R-14, R-15 | present | Claude Code supports commands and hooks; guidance G-01, G-14, G-33, G-40 are enforceable here once hooks are installed (plan task D4) |
| R-23, R-27 | not applicable | no tickets are reachable to sample |
| R-24, R-38 | met | `.gitlab-ci.yml` calls only the root scripts (`build.ps1 -Lint`, `test.ps1`, `pack.ps1`) and `pack.ps1` builds the artifact once; pipeline 8488 on the remote passed both stages (verify 1m08s, pack 1m24s) at commit 59ce81c on 2026-09-22 |
| R-26, R-39 | not applicable | recorded above: no deployed system, no environments |
| R-29 | not applicable | no user interface |
| R-30 | met where applicable | root scripts and this document; no environments to template, no migrations, no manual operations |
| R-40 | not applicable | added 2026-09-27, after this baseline: godog executes the `@cli` feature files themselves and the `@agent` and `@health` features are reviewed contracts, so no separate test names their scenario ids (recorded under Test tiers) |
| R-42 | unmet (recommended) | added 2026-09-27, after this baseline: the knowledge base space cannot be read until the connector is authorised (R-03) |
| R-34 | not applicable | no architecture document; `architect` has not run |
| R-36 | not applicable | the only ecosystem is PowerShell modules, which have no manifest or lock file here |
| R-37 | not applicable | no automated tests exist yet to run twice |
