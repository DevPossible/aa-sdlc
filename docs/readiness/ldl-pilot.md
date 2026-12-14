# LDL opt-in pilot evidence

**Local implementation record · 2026-12-14 · candidate `168ab44` · LDL 0.9.0**

The [migration checklist](../plan-ldl-migration.md) tracks rollout. This record
covers local technical verification before publication. No project owner has
accepted a downstream cutover. See the [release record](../releases/0.7.0.md).

## Source and behavior

| Check | Observation |
|---|---|
| SDK generation | 95 feature records, 841 exported scenarios, 12 historical retirements, three new Drafts and 1,133 typed relationships. The manifest excludes all three F-095 scenarios. |
| Historical rehearsal | Extracted `docs/knowledge/Requirements` from Git `2c4c073` into a disposable tree and ran `ConvertTo-Ldl.ps1 -Format Pages`. All 94 documents passed LDL validation. |
| Comparison | Compared public IDs, feature paths, titles, descriptions, tags, Backgrounds, ordered steps, examples and historical status by scenario against the SDK. Zero differences. |
| Approval limits | The rehearsal inventory preserved 841 previous Approved statuses and 12 retirements. New proposals remain Draft. The SDK baseline separately retains 827 historical approvals lacking a ticket. These records do not identify a reviewer. |
| Governance | Verified all 24 source links and guidance set membership. ADR22 amends only full-suite timing. ADR23 and ADR24 remain proposed. The framework library remains Draft. |
| Impact | Traced ADR22 to O-29 and affected scenarios. Exercised all five typed relations in the LDL checkpoint example, including reverse impact from evidence. The example is synthetic. |
| Website | Regenerated the methodology and home page on the website branch `refactor/ldl-requirements` at `ca889e0`. Its 11 site tests passed. Set `AA_WEBSITE_PATH` to that checkout for the SDK's committed-site comparison. |

## Verification performed during implementation

- The SDK build with lint, structural checks, Go unit and Go feature suites passed.
  Targeted Go statement coverage was 82.4% for config, 85.5% for init and 80.7% for update.
- The combined PowerShell run passed 81 unit and four integration tests. These
  include stale approvals after regeneration, partial staging, a changed governance
  snapshot, conflicting layouts, the page importer and MCP preview, create, discard
  and save. Each mode installs its intended helpers byte-for-byte.
- A disposable Linux project used the native CLI without Node for authoring.
  It went from empty to Draft to Approved, checked the actual staged commit,
  compared the candidate with Git and preserved generated behavior on update.
- The Linux harness exercised user installation, project installation in both
  modes and removal for 18 available targets. Windsurf, Roo, Zed and Warp lacked
  headless installs in this image. The harness checks installation without
  signing into the target or invoking a model.
- The unsigned local pilot `0.0.0-ldl.2` packaged the launcher plus six native
  targets for Windows, macOS and Linux on x64 and ARM64. All seven end-to-end
  checks passed on Windows x64. The npm lifecycle test used an isolated home and package prefix.
  It rejected an obsolete review hash, approved a revised fixture, generated
  Gherkin and preserved sources across update and uninstall. Test approval
  references are fixtures only.

## Reproduce the checks

Use a clean checkout with the matching website revision. Packaging replaces the
checkout's distribution folder, so keep unrelated artifacts in a different tree.

```powershell
./initialize.ps1
./build.ps1 -Lint
./test.ps1 -Tier unit
./test.ps1 -Tier integration
./pack.ps1 -Version 0.0.0-ldl.2 -SkipTests
./test.ps1 -Tier e2e
./test.ps1 -Tier harness
```

Check the harness JSON for the number of installed targets and all reported
problems. The Docker tier covers installation and removal. It does not sign in
to an agent service. Cross-compilation alone gives no runtime evidence.

## Evidence still needed

- A product owner outside Git must request, reject, revise and accept behavior in
  a real ticket. Verify the external reviewer and protect the accepted snapshot.
- Reconcile real downstream Confluence content, test bindings, custom hooks,
  plugin combinations and older clients. Rehearse rollback after new edits.
- Validate MCP concurrent edits and partial group-save recovery in a real client.
  Test live agent behavior across projects. Verify actual macOS execution.
- Run protected GitHub and GitLab pipelines and independent release checks.
  Obtain the scoped decisions and rollout approvals before switching defaults.
  The [project guide](../ldl-projects.md) gives the recovery procedure.
