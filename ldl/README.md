# Authoring AA-SDLC requirements

The SDK stores one feature per `requirements/<topic>/<name>.requirements.ldl`.
Use UTF-8 TON syntax and keep the existing `specVersion` when renaming a file.
The [project guide](../docs/ldl-projects.md#upgrade-an-existing-ldl-project)
covers older `.ton` and `.ldl.ton` workspaces. Reviewers can read the
[generated pages](../docs/knowledge/Requirements/), including Draft and Retired
scenarios. Only Approved scenarios reach [features](../features/).

## Set up the workspace

From the repository root, run `./initialize.ps1`. If the other prerequisites are
already installed, use Node.js 22+ and `npm ci --prefix .config`. The npm lock
pins the build tool. The examples below use its launcher even if a different
global version is installed.

```powershell
$ldl = '.config/node_modules/@devpossible/ldl/ldl.cjs'
node $ldl version
node $ldl links --workspace ldl/review.workspace.ldl
node $ldl impact --workspace ldl/review.workspace.ldl 'aa-sdlc/framework@1.0.0#decision/ADR22'
node $ldl impact --workspace ldl/review.workspace.ldl 'F-094#scenario/F-094-02' --incoming
```

The requirements workspace includes only feature records. The review workspace also
includes governance. To work through MCP, use `node` with the absolute path to
`ldl.cjs`, then `mcp --workspace <absolute path to review.workspace.ldl> --stdio`.
Use `--read-only` for reviewers. Inspect the staged diff, validate and save before
generating outputs. Unsaved buffers are private to the session.

## Change a scenario

1. Find the ticket's public IDs in the review pages. Check the source revision and
   any linked policies. Use `ldl create` for a new feature, with its own public
   `F-nnn` ID, title, relative output path and executor. Use the next unused ID,
   including retired IDs in the search. Keep the topic and stem of the record and
   output path aligned. Only `features/cli/` uses `@cli`. Other features use one
   of `@agent` and `@health`.
2. Start additions in Draft. Reopen approved scenarios in a separate edit before
   changing wording. Shared feature edits require reopening all affected approvals.
   Preserve public IDs across revisions. Keep the last approved version on the
   integration branch until the new wording has been reviewed.
3. Keep the decision, policy and scenario links current. An opinion tag applies
   to its scenario or all scenarios under the tagged feature. Record its
   `governs` relationship to each approved scenario. Use the
   [checkpoint example](requirements/framework/checkpoint-full-suite.requirements.ldl).
4. Obtain review of the actual file. For approval, pass the real ticket and review
   references and the SHA-256 of the reviewed bytes to the editor. Retire superseded
   scenarios with a reason. See the [LDL review lifecycle](https://github.com/DevPossible/LogicDefinitionLibrary/blob/v0.10.0/docs/requirements.md).
5. Run `./scripts/Sync-Ldl.ps1`, inspect the diff, then run
   `./scripts/Sync-Ldl.ps1 -Check`. Commit the sources and their generated files
   together. Build and unit checks run offline and never regenerate stale files.

For a ticket-specific preview, send the selected Gherkin to stdout. The full
workspace owns the checked-in output directory.

```powershell
$file = 'ldl/requirements/cli/init.requirements.ldl'
node $ldl gherkin $file --strict --scenario F-006-01
node $ldl markdown $file
```

The manifest records source and output digests, public IDs, selection and omissions.
If a feature becomes obsolete, inspect its diff before running the following from
the repository root. LDL only prunes previously managed, unmodified features.
Remove the related obsolete Markdown page after checking its source and links.

```powershell
node $ldl gherkin --workspace ldl/requirements.workspace.ldl --strict --out features --executor-tag '@cli' --executor-tag '@health' --executor-tag '@agent' --prune
./scripts/Sync-Ldl.ps1
```

## Governance and history

[framework.governance.ldl](framework.governance.ldl) contains the tenets and
opinion policies. The two templates preserve section order, public headings
and references for website generation. Add exactly one slot per new record.
The governance library is a draft. Its version is independent of the CLI version.
It holds the numbered decision records, 63 guidance rules, tenets and policies.
Edit guidance recommendations there and place their slots in `guidance.template.md`.
Run `./scripts/Sync-Ldl.ps1`, `./scripts/Sync-SkillGuidance.ps1`,
`./scripts/Sync-Agents.ps1` and `./scripts/Build-DisciplineReview.ps1` in order.
Existing decision records remain immutable. ADR19, ADR21 and ADR22 link back to
the originals. ADR22 amends only the timing of full-suite checks in ADR21.
[ADR23](../docs/decisions/0023-ldl-requirements.md) describes the SDK trial.
Workflow YAML owns step membership. The guidance registry is a generated view.
See [ADR24](../docs/decisions/0024-opt-in-ldl.md) for installed projects.

The initial conversion used Git revision `2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f`.
For example, `git show 2c4c073:docs/knowledge/Requirements/cli/init.md` shows the
historical status table. An imported approval cites that table and scenario ID.
It records the prior Approved status without identifying or authenticating a reviewer.
Missing ticket IDs and retirement reasons are marked `Not recorded`. Reserve that
marker for imported history. Direct file edits can bypass editor transition checks,
so review changed approvals and their evidence in the source diff.

The page importer remains available in installed projects. Running it against the
SDK's generated Markdown would mix two authoring workflows. For recovery, restore
the matching source, lockfile, manifest, review pages and feature tree from one
known revision, then run the offline check.
