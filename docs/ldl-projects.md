# Use LDL in an AA-SDLC project

The opt-in workflow uses LDL 0.10.0, Git, PowerShell 7.4 or later and
`powershell-yaml`. Use a verified native [LDL release](https://ldlspec.com/cli)
or Node.js 22+ with the pinned npm package. A server is optional. Check the CLI
version on the machine running the hook as well as in CI.

## Start a project

From a new project directory using the AA build containing this change, run the following.

```powershell
Install-Module powershell-yaml -Scope CurrentUser
npm install -g @devpossible/ldl@0.10.0
ldl version
aa init -requirements ldl
$sync = './scripts/aa-sdlc/Sync-Ldl.ps1'
& $sync -Check
```

The CLI sets `requirements: ldl` in project config. The default remains `pages`.
The generated hook checks the staged snapshot, including partial staging. Run the
helper at the repository root. Use `-Cli <path>` to select a specific binary.
If an existing hook was preserved, include the following in that hook and propagate
its exit status. Verify the effective hook location with `git config core.hooksPath`.

```sh
pwsh -NoProfile -NonInteractive -File scripts/aa-sdlc/Sync-Ldl.ps1 -Check -Staged || exit 1
```

Keep Git line endings at LF for TON, generated Gherkin, the manifest and the managed
helper. Review existing attributes before combining rules. Include the managed helper,
its hash file, the workspace files and the empty requirements folder marker in Git.
The root build stubs still require project-specific implementation. Add the check below
to build lint and to the merge pipeline. The [SDK](../ldl/README.md) uses its own
generator for the extra registry and executor checks.

## Upgrade an existing LDL project

Install LDL 0.10.0 locally and in CI, then run `aa update`. Review the LDL tool
version in `aa.config.yaml` and any project-specific pins. Keep existing workspaces
as a matching pair. The helper reads `.ton` and `.ldl.ton` projects, and never
renames your files. Use the actual filenames in commands and MCP configuration.

New files use UTF-8 TON syntax and the `.ldl` extension. Keep `specVersion` at
`"1.0"` without an entity key registry or `"1.1"` with one. LDL's default project
manifest is `project.ldl` at the project root. AA uses two explicit workspaces
under `ldl/` and does not require a project manifest.

To migrate filenames, first run the existing checks and save a clean baseline.
Rename each source once, preserving its bytes and IDs. Use `*.requirements.ldl`
and `*.governance.ldl`. Rename both workspaces to `requirements.workspace.ldl`
and `review.workspace.ldl`. Update the recursive include lists in the
[requirements workspace](../ldl/requirements.workspace.ldl) and the
[review workspace](../ldl/review.workspace.ldl) to cover the extensions in use.
Keep the same requirements filters in each.
Update exact paths in CI, MCP, links and Git attributes. Run the helper, inspect
the updated manifest and review pages, compare the generated features, and run
`& $sync -Check -Base HEAD` before committing. Refresh reviewed snapshots after
reviewing the changed source paths. Never keep two copies of the same feature.

## Review one ticket

```powershell
$file = 'ldl/requirements/receipts.requirements.ldl'
ldl create $file --id F-001 --title 'Order receipts' --path orders/receipts.feature
ldl add $file scenario F-001-01 --title 'Show the order number' --steps 'When I submit an order' --steps 'Then I see its order number'
& $sync
Get-Content docs/knowledge/Requirements/orders/receipts.md
$reviewed = (Get-FileHash $file -Algorithm SHA256).Hash.ToLowerInvariant()
```

Capture the source revision and reviewed hash on the ticket before requesting approval.
Share the generated page with the stakeholder. Record requested edits as Draft changes.
After a rejection regenerate the page and obtain review of the new hash. Use the
actual ticket and external approval reference. For an edit to an Approved scenario,
first reopen it with a separate `ldl update $file scenario F-001-01 --status Draft`.
Preserve the approved integration branch until its replacement is ready.

```powershell
ldl update $file scenario F-001-01 --status Approved --ticket $ticket --approval $reviewReference --if-sha256 $reviewed
& $sync
& $sync -Check
& $sync -Snapshot
ldl gherkin $file --strict --scenario F-001-01
```

Use a separate working tree for concurrent tickets. Save previews outside the full
output tree. A draft-only project has review pages and no runnable feature. When
retiring the last approval, review the affected output paths and reconcile them
explicitly. Review the old manifest and diff before any full-workspace `--prune`.
Keep the original sources, reasons and IDs. Remove obsolete review views only after
checking links. Recheck all outputs after recovery from an interrupted write.

## Authority and evidence

Keep the `-Snapshot` JSON with the independently reviewed revision in protected
review storage. Retrieve it without reserializing it. Each record binds the feature
and scenario including steps, tags, examples, ticket, status and approval. The same
snapshot covers the project's governance documents. Verify ticket scope and reviewer
identity outside the repository. A candidate cannot authorize itself by writing JSON.

```powershell
# Fetch the trusted target revision and the independently reviewed snapshot first.
pwsh -NoProfile -File scripts/aa-sdlc/Sync-Ldl.ps1 -Check -Base $targetCommit -Evidence $reviewedSnapshot
if ($LASTEXITCODE) { throw 'Requirements verification failed' }
```

Use a trusted copy of the check in protected CI when validating untrusted branches.
Check the base against its actual Git object, including any previous authoring root.
A standalone `-Check` verifies local consistency only. A base comparison detects
lost IDs, reassignment, changed retirement history and unchanged approvals on edited
behavior. Human review must verify new claims and external evidence. Bind the
runner report and UAT result separately to the candidate commit, environment,
scenario IDs and manifest hash. Rerun affected proof after changes.

## Governance and agent access

Use a project-owned `ldl/<name>.governance.ldl`. Start with the structure in the
[LDL example](https://github.com/DevPossible/LogicDefinitionLibrary/blob/v0.10.0/docs/examples/checkpoints.governance.ldl)
and replace all illustrative IDs, decisions, license, results and evidence with the
project's own records. Keep the library Draft while under review. Record supported
doctrines there, link the mission, audience and non-goals from Overview, and preserve
immutable decision numbers, dates, rationale, alternatives and scoped successors.
Use public IDs in tickets and typed relationships. Keys such as SC1 are file-local.

```powershell
ldl links --workspace ldl/review.workspace.ldl
ldl impact --workspace ldl/review.workspace.ldl 'F-001#scenario/F-001-01' --incoming
ldl mcp --workspace ldl/review.workspace.ldl --stdio --read-only
```

Configure the agent with absolute executable and workspace paths. Allow writing
only for authorized authors. Use the requirements folder for new feature creation
when appropriate. Confirm the create preview and hash. Creation writes immediately.
Discard only clears staged edits. Inspect the saved files after conflicts or partial
saves, then validate the complete review workspace. Keep secrets out of published
evidence. Use the CLI when MCP is unavailable.

## Rehearse migration

Start from a clean revision and preserve an immutable snapshot of the original
pages, generated files, approval history, governance, customizations and hook.
For Confluence, export and reconcile legacy tables under the project's own root.
Never import Markdown generated from LDL. Use a current page installation's helper
or the SDK's `src/aa-sdlc/scripts/ConvertTo-Ldl.ps1`.

```powershell
$convert = './scripts/aa-sdlc/ConvertTo-Ldl.ps1'
& $convert -SourceRoot docs/knowledge/Requirements -Format Pages
& $convert -SourceRoot docs/knowledge/Requirements -Format Pages -Destination ../page-rehearsal
& $convert -SourceRoot features -Format Gherkin -Destination ../gherkin-rehearsal
```

Use only the commands applicable to your project. With no destination, assessment
reads input only. Each destination must be new and outside the source. Inspect
`inventory.json` for original hashes and statuses. Resolve missing or duplicate IDs,
conflicting paths, unsupported syntax and any validation errors before continuing.
Gherkin alone has unknown historical approval. Active proposals start Draft even
if the original table says Approved. Preserve retired cases and recover missing
reasons from the archive. Review notes, attachments and other unsupported metadata
against the originals separately.

Compare public IDs, inherited tags, descriptions, setup, steps, example rows and
test bindings across the snapshots. In a disposable clone set `requirements: ldl`
and add the tools to the project config. Run `aa init` and copy the reviewed
proposals into `ldl/requirements/`. Keep legacy trees outside the managed output
roots. Generate review pages and reapprove only confirmed cases. Run the same
test suites against both versions. Investigate every omission or difference.

Recheck the source hashes. Switch config, sources, CI, links, hooks, tooling and
generated views in one reviewed change. Preserve legacy readers for recovery and
replace old build lint calls. Reinstalling or updating alone never performs this
conversion. If cutover fails, restore the prior matching set and verify its checks.
After any new authoring, freeze writes and reconcile every subsequent edit before
restoring the previous workflow. See the [rollout checklist](plan-ldl-migration.md).
