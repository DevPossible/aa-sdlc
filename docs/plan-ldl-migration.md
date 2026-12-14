# Plan for migrating AA-SDLC to LDL

**Opt-in implemented, rollout pending · 2026-12-14 · SDK baseline `916f852` · LDL CLI `0.9.0`**

**Recommendation.** Make LDL the authoring format for new AA-SDLC projects after a successful
installed-project pilot. Give existing projects an explicit, reversible migration. Keep the
page workflow operational until its users have a tested way to move. An upgrade alone must
never change where a project's requirements are edited.

The first end-to-end milestone is a real ticket taken from discovery through acceptance in a clean
consumer repository. The product owner must be able to review the behavior, change it
through an agent, reject a proposal, and verify exactly what shipped without editing TON.
The CLI, skills, hooks and pipeline must agree on the same revision.

This document is the local work record. See the [project guide](ldl-projects.md) and
[implementation evidence](readiness/ldl-pilot.md). The baseline below describes the
starting revision. Checked skill groups mean the source, generated instructions and
installation paths were updated. Live agent behavior and stakeholder review are
separate release checks. An open item may have partial implementation.

## Implementation status

| Area | Completed locally | Remaining before broader adoption |
|---|---|---|
| Authority | ADR24 describes explicit project opt-in. F-095 adds three Draft scenarios. | Product and technical owners review the ADRs, scope changes and scenario approvals. |
| Installation | Project-only mode, standalone generation, mode-aware update, staged Git check, CLI and MCP pilots | Validate older clients and project-specific tools, plugins and custom hooks on a real upgrade. |
| Governance | All 24 decisions linked, including two proposals. The 63 guidance rules now generate the registry. | Review the Draft library and perform a product-specific doctrine migration with its owner. |
| Evidence | Base comparison, protected snapshot comparison, invalidation tests and synthetic trace exercise | Configure a trusted review store in the consumer pipeline. Verify identity and acceptance with a real ticket. |
| Conversion | Read-only assessment and isolated proposals tested against the archived SDK and Gherkin fixtures | Reconcile unsupported content, test a real downstream cutover and recover changes authored after cutover. |
| Delivery | Build, package, installation and regression checks recorded in the evidence report | Complete independent UAT, hosted pipelines, platform gaps and explicit release authorization. |

## Starting point

- [x] Verify the [published specification](https://ldlspec.com/spec), [CLI](https://ldlspec.com/cli),
  [workspace guide](https://ldlspec.com/workspace) and [0.9.0 release](https://github.com/DevPossible/LogicDefinitionLibrary/blob/v0.9.0/docs/releases/0.9.0.md).
  The CLI release and TON specification versions are separate. The profiles remain experimental.
- [x] Run `./scripts/Sync-Ldl.ps1 -Check` at the baseline. The [SDK workspace](../ldl/README.md)
  has 94 features, 841 Approved scenarios, 12 Retired scenarios, 14 tenets, 29 opinion
  policies and 1,133 typed links. Use these counts to detect losses during conversion.
- [x] Identify the boundary of [ADR 0023](decisions/0023-ldl-requirements.md). It is proposed
  and covers this SDK only. Four of 23 numbered decisions are represented in LDL. The
  framework library is Draft. Its doctrine and guidance collections are empty.
- [x] Inventory all 58 skill files. Four mention LDL, 40 still mention page-specific behavior,
  48 inherit `anchored-step`, and nine inherit `code-change`. These groups overlap. Only
  checking for the word LDL would miss inherited instructions and overcount useful changes.
- [x] Inspect [initialization](../src/aa-sdlc-cli/internal/initcmd/init.go),
  [updates](../src/aa-sdlc-cli/internal/updatecmd/update.go) and the
  [SDK generator](../scripts/Sync-Ldl.ps1). New projects still get page helpers, page
  provenance hooks and page-oriented build instructions. The SDK generator assumes this
  repository's package location, registries, templates and directory layout.

## What owns each fact

| Fact | Authoritative location in LDL mode | Generated or linked views |
|---|---|---|
| Feature, scenario, approval, retirement, examples | One requirements document per feature in Git | Approved Gherkin, all-status Markdown, ticket selections |
| Product mission, audience, doctrines and non-goals | Project governance library for supported records, one linked product overview for remaining narrative | Overview, doctrine checks and decision links |
| Framework tenets, opinions, policies and guidance | Versioned SDK governance library, with consumer additions in their own library | Registries, skill guidance, website and impact reports |
| Decisions | Numbered records with immutable acceptance history and scoped successors | Human-readable ADRs at stable URLs, ticket links |
| Work state, priority, delivery authorization and acceptance | Project ticket system or the existing documented local fallback | IDs, reviewed revisions and evidence links |
| Step membership, procedures and health probes | Workflow YAML, skills, capability definitions and check implementations | Commands, agents, discipline review, health results |
| Observed results | Test runner, CI and reviewer records bound to the candidate | Linked cases, evidence references and release summary |
| Collaboration | Knowledge base for discussion, discovery notes, guides and published views | Proposed changes flow back to the owner of the source |

Keep the two workspaces. Strict export reads only requirements. Review, MCP and
`ldl links` include the applicable governance libraries. Keep SDK and product authorities
distinct. A project's rules cannot silently change the SDK, grant tool access or waive a
consumer policy. Never maintain two editable copies of one fact.

## Decisions to settle before the default changes

| Decision | Proposed direction | Proof needed |
|---|---|---|
| Existing vs new projects | Explicit LDL opt-in first. Switch fresh initialization after the pilot. Unconfigured existing projects keep pages. | Upgrade, reinstall and rollback on real page and LDL fixtures |
| Approval authority | Existing product and decision owners retain authority. Bind review to exact content and ticket. | A raw edit retaining stale approval fails even after regeneration |
| Output ownership | Commit the full approved feature tree, manifest and review pages. Ticket subsets go to stdout or isolated folders. | Two unrelated tickets cannot delete each other's outputs |
| Distribution | Pin one tested CLI release per project. Use the same version in automation and MCP. Support CLI-only use and a native installation without Node. | Clean installs with npm and verified standalone binaries |
| Legacy support | Keep the importer and a maintained page path during transition. Decide retirement separately after successful conversions. | Named consumers, migration evidence, support window and recovery drill |

## Delivery checklist

| Order | Work | Relative effort | Release decision |
|---|---|---|---|
| 1 | Agree on authority and save the baseline | Small | Approve a limited pilot |
| 2–3 | Install, author, review and execute one ticket | Large | Continue only after the pilot proves stakeholder access and provenance |
| 4–5 | Migrate governance and update the skills | Large | Verify both modes across the framework |
| 6 | Rehearse conversion and recovery | Large | Authorize one project at a time |
| 7 | Validate distributions and roll out | Medium per candidate | Decide opt-in, default and retirement separately |

Effort reflects the number of interacting systems and the risk of data loss.
The highest risk is carrying an approval forward after the behavior it covers changed.

### 1. Agree on the contract and protect the baseline

**Lead** Product management and technical analysis. **Depends on** the baseline only.

- [ ] Open an AA epic and split these phases into independently reviewable changes. Record
  the agreed scope and owner. Decide ADR23 separately from the downstream default.
  Write a scoped successor to [0019](decisions/0019-knowledge-base-is-the-source-of-truth-for-requirements.md)
  for installed projects. Preserve the original reasoning about stakeholder access.
  Keep the AA contract about behavior and evidence portable. Use the LDL CLI directly
  for supported operations and keep AA-specific checks in AA.
- [ ] Reconcile T-01, T-03 through T-05, T-07, T-10 through T-12 and T-14 with O-01,
  O-04, O-13, O-18, O-19, O-27 and O-28. Specify which operations can continue with a
  warning, which require review, and which must fail closed before merge or release.
- [ ] Draft runner-neutral acceptance scenarios for both modes. Review F-001–F-009,
  F-010, F-012, F-014, F-019, F-032, F-037, F-047, F-050, F-063–F-066, F-074,
  F-078, F-083, F-087, F-093 and F-094. Retain historical meaning and stable IDs.
  Reopen changed scenarios through review. Preserve page-specific tests where still supported.
- [ ] Freeze a comparison report by public ID, status, title, executor, tags, ordered steps,
  Background, examples and path. Record the source of all archival approvals. The SDK has
  827 Approved records with no recorded ticket. Preserve that limitation and exclude the
  archival marker from future approvals.
- [ ] Assign short investigations to the empty-workspace case, staged Git checks, approval
  evidence and stakeholder access. Limit each to one working day before documenting the
  result or splitting a separate decision.

**Exit** An owner can identify the source, reviewer, applicable configuration and expected
outputs for every pilot action. No approved scenario has been silently rewritten.

### 2. Ship the smallest usable project integration

**Lead** Development and framework. **Depends on** phase 1.

- [x] Define a project-owned requirements mode and relative workspace, output and review
  paths in [the config schema](../src/aa-sdlc/schemas/aa.config.schema.json),
  [Go configuration](../src/aa-sdlc-cli/internal/config/config.go), `docs/formats.md` and
  fixtures. Treat these as proposed settings. Project selection must survive config
  round trips and override inherited defaults as one unit. Reject conflicting roots,
  output collisions, path escapes and ambiguous ownership before writing.
- [x] Separate generic validation and generation from SDK-only registry rendering.
  Package the supported project assets through `src/aa-sdlc/scripts/`,
  `scripts/Sync-EmbeddedContent.ps1`, build and pack. Keep the SDK's own records out
  of consumer projects. Prove the installed helper works without the SDK checkout.
- [x] Teach `aa init` to scaffold an opted-in project, including the first empty workspace,
  managed folders, instructions, tool version and local/CI check. Update the generated
  root scripts and hook. Preserve custom hooks and local edits. Report the exact manual
  integration when automatic installation cannot safely proceed.
- [ ] Teach `aa setup`, `aa update`, plugin install/update and `aa uninstall` what they
  own. Upgrade only managed tooling. Never overwrite project sources, approvals, edits
  or customizations. Test an old client reading new configuration before recommending
  downgrade. A globally installed skill must resolve the current project's mode each time.
- [ ] Use LDL directly through CLI or scoped MCP. Declare the tool in project prerequisites,
  check its version, and verify offline operation after setup. Test a missing CLI, wrong
  version, no MCP support, folder paths with spaces, read-only checkout and parallel agents.
- [x] Handle zero Approved scenarios explicitly. LDL strict export rejects an empty overall
  selection. Permit a new empty or draft-only project to author and review records.
  Distinguish that state from missing sources, a broken scan or removal of the last
  previously approved scenario. Require an explicit reconciliation of existing outputs.

**Exit** A clean installed project can create a Draft, render a review, approve it, generate
one executable scenario and reject a hand edit. Repeating initialization is harmless.
A page project remains byte-identical outside the advertised tool update.

### 3. Make review, provenance and evidence trustworthy

**Lead** Business analysis, testing and development. **Depends on** phase 2.

- [ ] Define the ticket snapshot. Record public IDs, source revision, reviewed content
  digests, applicable governance versions, selection, generator version, output identity
  and candidate commit. Reuse current evidence only for its original scope. When a
  dependency changes, report which review or proof must be repeated.
- [ ] Follow the [LDL review lifecycle](https://github.com/DevPossible/LogicDefinitionLibrary/blob/v0.9.0/docs/requirements.md).
  Separate authoring from approval. Verify the reviewer and reviewed revision against
  ticket or code review history.
  Compare against the trusted base for direct file edits, merged branches, stale hashes,
  unreviewed status changes, ID reuse and altered retirement history. Use `--if-sha256` to reject stale writes. Preserve approval
  evidence across sequential approvals in one file. Reopen all affected approvals before
  changing shared setup. Keep the last approved revision available until replacement.
  Require a real ticket and approval reference for new approvals, and a reason for retirement.
- [ ] Validate complete workspace membership and `ldl links` before publishing. Run
  strict generation with the configured executor list and offline `--check`. Check
  missing, extra and edited outputs, omissions, duplicate IDs, unsupported syntax,
  stale pages and tags. Test partial staging against the Git index and CI against
  the actual candidate. Keep the existing full-suite and checkpoint rules intact.
- [ ] Test MCP creation, preview, staged changes, discard, conflicting writes and interrupted
  group saves. Creation persists immediately. Do not present discard as deletion. Use
  least-privilege scopes and never publish unsaved buffers or credentials.
- [ ] Adapt the pilot versions of discovery, refinement, implementation, review and UAT.
  Prove a complete ticket in a disposable installed project. Change a requirement,
  reject one revision, approve the next, implement, test, review and perform UAT.
  Repeat with CLI alone. Change a governing policy after planning and demonstrate that
  stale proof is detected. Exercise another ticket concurrently.

**Exit** A reviewer can reproduce what was approved and executed. A passing schema,
a reference, a generated file or an agent assertion alone cannot satisfy acceptance.

### 4. Bring governance and traceability under review

**Lead** Technical analysis and product management. **Depends on** phase 1 for inventory,
phase 3 for enforcement. Keep the governance conversion separate from project rollout.

- [x] Classify each of the other 19 ADRs. Preserve the full text, numbers, dates,
  disposition, scope and original permalinks. Use a linked immutable archive where LDL
  cannot faithfully represent an old record. Demonstrate that ADR22 changes only the
  timing in ADR21 and that ADR23 cannot change an installed project's contract.
- [ ] Reconcile all 14 tenets and 29 policies with the templates and workflow guidance
  sets. Classify [guidance](guidance.md) as policy, advisory text or executable procedure.
  Move supported advice once and regenerate its registry. Preserve stable anchors,
  ordering and the distinction between mandatory and recommended behavior. Exercise
  a scoped amendment, a conflict and a rejected proposal before publishing a version.
- [ ] Model project doctrines separately. Pilot discovery, approval, amendment and impact
  review with an existing Overview page. Keep unsupported context linked. Confirm that
  a consumer can stay on its chosen governance version when the SDK publishes another.
- [x] Adopt keyed 1.1 records for new content. Validate existing unkeyed 1.0 records
  without bulk renumbering. Use public IDs for cross-document references and tickets.
  Resolve references against the pinned library version. Keep document-local keys private.
- [ ] Exercise each [supported relationship](https://github.com/DevPossible/LogicDefinitionLibrary/blob/v0.9.0/docs/traceability.md)
  with real records and a negative fixture. Report dangling targets, missing expected
  relationships, conflicting tags and stale evidence separately.

| LDL relationship | AA check that remains necessary |
|---|---|
| Doctrine constrains requirement | Identify the actual named requirement. List scenario-only documents needing human mapping. |
| Decision establishes policy | Apply amendment scope and preserve unaffected policy history. |
| Policy governs scenario | Reconcile explicit opinion tags, including inherited feature tags, with reviewed scope. |
| Scenario verifiedBy case | Resolve the public ID in the native runner or name the manual acceptance procedure. |
| Case hasEvidence evidence | Inspect the original result, assertion, environment, candidate and reviewer. |

- [ ] Exercise forward impact on a policy and reverse impact from evidence. Report the
  two governance paths independently. LDL has no direct typed edge from a tenet to
  a skill or from a requirement to a scenario in this set. Keep explicit AA mappings
  and list unknowns. Do not invent cases or links to make coverage appear complete.

**Exit** The reviewer can follow one policy change through affected scenarios to real
evidence, and one doctrine change to the governed requirement. Missing coverage is visible.

### 5. Update shared guidance and all 58 skills

**Lead** Framework maintainers with each discipline owner. **Depends on** phase 2 for
routing and phases 3–4 for the final checks. Start with the skills used in the pilot.

- [x] Update the source of `anchored-step` and `code-change` first. Inspect G-04, G-18,
  G-19, G-22, G-31, G-32, G-49, G-54 and G-56–G-59. Resolve the active project,
  mode, revision and ticket scope before reading or writing. Describe CLI and MCP
  paths, read-only review, failure recovery and where to publish feedback once.
- [ ] Reconcile [capabilities](requirements.md) R-03, R-16, R-17, R-27, R-32, R-40,
  R-42 and R-44–R-48 with their LDL requirements, workflow steps, probes and remediation
  messages. A healthy LDL project must pass without an editable requirements page.
  A stale manifest must fail the provenance check even if an old page header exists.
  Health reports the issue without blocking work.

#### Skill review checklist

Check each group against the [skill sources](../src/aa-sdlc/skills/) and installed copies.
Allow an unchanged skill to pass with an explicit reason and a run showing correct behavior.
The checkbox covers body text, shared guidance, examples, references and generated outputs.

- [x] **Framework** — `init`, `extend`, `health`, `whatsnext` select the right mode,
  identify drift and direct repairs to its source.
- [x] **Framework authors** — `new-discipline`, `new-step`, `new-process`, `new-tenet`,
  `new-opinion` generate consistent records, scenarios, workflow entries and skills.
  Correct the obsolete `fw/new-step` path to `framework/new-step`.
- [x] **Shared** — `aa-guidance` explains authority, review and publication in either mode.
- [x] **Business analysis** — `discover`, `refine-requirements`, `uat` author drafts,
  obtain review and compare accepted behavior to the exact delivered revision.
- [x] **Product management** — `discover-doctrines`, `define-doctrines`, `amend-doctrines`,
  `check-doctrines`, `define-outcome`, `iterate`, `prioritise` use current governance
  and route behavior changes through review.
- [x] **Technical analysis** — `architect`, `decide`, `spike` preserve decision scope,
  alternatives and evidence. Exploratory results cannot approve behavior.
- [x] **Refinement and planning** — `plan-work`, `refine-ticket`, `plan-implementation`,
  `breakdown-tasks` record public IDs, dependencies, reviewed revisions and gaps.
- [x] **Development** — `setup-environment`, `implement`, `fix-bug`, `optimize`,
  `review`, `finish-branch` verify the toolchain, approved selection, full-suite
  checkpoints and provenance. A bug fix cannot silently change expected behavior.
- [x] **Testing** — `test-strategy`, `generate-tests`, `e2e-tests`, `explore`,
  `performance-test` distinguish executed scenarios, exploratory findings, omissions
  and untested acceptance criteria.
- [x] **Documentation and UX** — `document-feature`, `maintain-docs`, `prototype`,
  `review-ux` link to stable views and send proposed corrections to the authoring flow.
- [x] **Project management** — `plan-iteration`, `status`, `retrospective` distinguish
  approval, implementation, execution and stakeholder acceptance.
- [x] **Operations** — `setup-infrastructure`, `setup-pipeline`, `observability`,
  `validate-production` check candidate identity and attach retrievable results.
- [x] **Security** — `threat-model`, `security-test`, `maintain-security` review tool
  scope, access and exposure of sensitive evidence in published views.
- [x] **Release** — `prepare-release`, `release`, `rollback` bind the bundle to the
  approved revision and recover a matching set of sources and outputs.
- [x] **Support** — `triage`, `respond-incident`, `postmortem` trace observed behavior
  to the shipped revision and open follow-up changes without rewriting history.

#### Generated instructions

- [x] Regenerate via `Sync-SkillGuidance.ps1`, `Sync-Agents.ps1` and
  `Build-DisciplineReview.ps1`. Verify the workflow, skill structure and guidance
  checks. Add a regression test that catches unconditional page pulls, header checks,
  Gherkin writes and edits to generated registries in an LDL workflow. Keep positive
  tests for the page path. Repeat generation to prove a clean second run.

**Exit** All 58 skills have a recorded disposition. A fresh agent can switch between a
page project and an LDL project without carrying instructions from one into the other.

### 6. Convert existing projects without losing history

**Lead** Framework and business analysis with a pilot project owner. **Depends on**
phases 2–3 for a rehearsal and phases 4–5 for cutover.

- [ ] Inventory each source by owner, stable ID, path, revision, status and hash.
  Capture an immutable export of local pages or Confluence, the current feature tree,
  approvals, decisions, doctrines, ticket links, config, custom hooks and tooling.
  Identify the last matching revision and flag changes on either side since then.
- [x] Build a repeatable, read-only assessment and a separate conversion into a scratch
  tree. Reuse legacy readers for known page formats. Reject generated LDL Markdown
  as input. For Gherkin-only projects, recover behavior and public IDs, then require
  review of missing status, ticket, approval and retirement information.
- [ ] Report every unresolved ID, conflicting revision, duplicate path, unknown executor,
  unsupported step table or Doc String, missing attachment and unrepresentable record.
  Preserve originals. Keep the whole project on its existing workflow until every
  exception is resolved. Never drop content or infer approval from executable text.
- [ ] Compare by public ID and meaning. Include tag inheritance, step order, Background,
  outline rows, inactive records, test bindings and links. Run both suites against
  the same candidate in isolation. Require zero unexplained differences and a named
  review for each intentional change. Repeat from the same input for identical outputs.
- [ ] Recheck source revisions immediately before cutover. If they moved, reconcile and
  repeat the comparison. Switch source, config, scripts, hooks, manifest, generated
  views, links and CI together in one reviewed change. Mark former authoring surfaces
  read-only where authorized, otherwise publish explicit instructions for requesting edits.
- [ ] Check new authoring, a retirement and a recovery after the switch. Exercise
  interrupted exports, obsolete pages and renamed paths. Inspect pending manifests
  before retrying. Limit `--prune` to a reviewed full export of unchanged managed files.
  Protect custom files and keep the recovery snapshot through the support window.

**Exit** A page-backed project and a Gherkin-only fixture both pass the comparison and
recovery drill. A stakeholder can find the current behavior from an old link and request
a change without a Git checkout.

### 7. Release in stages and verify what users receive

**Lead** Release management with testing, operations and documentation.
**Depends on** phases 1–6. Run this matrix on each release candidate.

- [ ] Add fixtures under `tests/fixtures` and exercise the relevant Go packages,
  PowerShell units, integration, end-to-end and harness suites. Cover Windows,
  Linux and macOS, path case, spaces, line endings, Unicode and offline checks.
  Test an empty repository, existing page project, opted-in LDL project and the SDK.
- [ ] Run initialization, lint, build, all test tiers and packaging in a disposable
  checkout. Inspect the actual archive, embedded CLI content and installed scripts.
  Verify setup, update, reinstall, mixed client versions and uninstall with local edits.
  Cover the 22 supported targets in the [target registry](../src/aa-sdlc/targets/targets.yaml)
  for generated content. Record actual agent runs separately, including one MCP-capable
  target and one CLI-only target. Keep unsupported targets clearly identified.
- [ ] Check `.github/workflows/release.yml` and `.gitlab-ci.yml` against clean and
  deliberately stale candidates. Verify failed generation cannot publish a bundle.
  Preserve existing executor coverage for `@cli`, `@agent` and `@health`. Report skipped
  or unavailable environments, flaky checks and remaining manual coverage by name.
- [x] Update the README, development setup, design, vocabulary, formats, feature
  tooling and backport docs, onboarding, release notes and troubleshooting. Label
  legacy instructions by mode. Regenerate the website methodology and check currency
  against the intended website revision. Test historical anchors and published links.
- [ ] **Opt-in release.** Record the candidate, tool lock, comparison reports, test
  results, stakeholder feedback, recovery timings, unresolved risks and owners in
  the release readiness record. Exercise one new and one upgraded project through a
  full ticket, including a product owner who works outside Git. Keep defaults unchanged.
- [ ] **New-project default.** Require recorded product, framework and release approval
  after both pilots pass, no unexplained loss or stale approvals, a successful rollback
  and support documentation. Test the default on a clean machine and confirm an
  existing unconfigured project remains on pages after update.
- [ ] **Later retirement decision.** Inventory remaining page users, agree on notice and
  support periods and verify archive access before removing any legacy path. Preserve
  import and recovery guidance for historical checkouts.

**Exit** Each released configuration has an owner, repeatable install, verified behavior,
known recovery procedure and accessible review path.

## Recovery and stop conditions

| Trigger | Immediate action | Proof before resuming |
|---|---|---|
| Ambiguous source, unsupported behavior or missing review during rehearsal | Stop conversion. Keep the live authoring path unchanged and retain the discrepancy report. | Resolve each discrepancy and rerun from an immutable snapshot. |
| Failed export, drift or partial save | Stop publication. Preserve edits and compare source, managed files and manifest with the last good revision. | Regenerate in isolation, inspect the diff and run the offline check twice. |
| Cutover fails before new edits | Restore the matching source, tool lock, mode, scripts, hook, CI and outputs together. Reopen the previous authoring path. | Old workflow passes and old links resolve. |
| New changes already exist in LDL | Freeze writes, preserve all new revisions and evidence, then repair forward or reconcile every delta into the restored system with the owners. | Recompare by ID and obtain fresh approval for changed content before resuming writes. |
| Regression after wider rollout | Halt further adoption and revert the new-project default in a corrective release. Preserve opted-in project sources and compatible tooling. | Repeat affected pilots and publish recovery instructions. |

## Verification and next decision

The current SDK comparison starts with these commands after initialization. Run the
build and test commands as the implementation lands. Record the revision,
environment, suite counts and actual outcomes. An unavailable tier stays open.

```powershell
$ldl = '.config/node_modules/@devpossible/ldl/ldl.cjs'
node $ldl version
node $ldl links --workspace ldl/review.workspace.ldl
./scripts/Sync-Ldl.ps1 -Check
./build.ps1 -Lint
./test.ps1 -Tier all
./test.ps1 -Tier harness
```

**Next decision.** Select an existing page project and a new project with owners who
can review the full ticket lifecycle. Keep the existing default until both pilots
pass the acceptance, governance and recovery checks.
