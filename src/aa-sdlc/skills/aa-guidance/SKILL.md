---
name: aa-guidance
description: "The guidance sets every AA-SDLC step reads: one file per set under sets/. Not a command; the step skills name the sets they need and point here."
aa:
  shared: true
---

# aa-guidance

This folder holds the guidance sets the AA-SDLC steps share, one file per set under `sets/`.
A step skill's Guidance section names the sets it reads and gives this folder's path; read
those files before starting the step. Each file states the set's purpose and every rule in it,
verbatim from the framework's guidance registry, with its id.

| Set | For |
|-----|-----|
| `every-step` | Every step, whatever the discipline |
| `anchored-step` | Every step that anchors on a ticket |
| `repository-write` | Every step that writes to the repository |
| `code-change` | Every step that changes code, configuration, or infrastructure |
| `test-writing` | Every step that writes or generates tests |
| `framework-authoring` | The framework's own authoring commands, in the aa-sdlc repository |

The files are generated from the workflow data (`src/aa-sdlc/workflow/guidance-sets/` and
`docs/guidance.md` in the framework repository) by `scripts/Sync-SkillGuidance.ps1`; do not edit
them by hand. This folder is installed beside the step skills and has no command of its own
(decision record 0012).

An explicitly authorized project-local fork records its original installation identity and
the changes to backport. Before regeneration or upgrade, compare and deliberately migrate
those changes; never rewrite original checksums to present a fork as an unchanged install.

## Requirements source

Resolve the current project's `aa.config.yaml` on every invocation. No setting means
`pages`. An unknown value is a configuration error. Without a project, health reports
the missing configuration. Never infer the mode from a global installation.

### LDL workflow

1. For `requirements: ldl`, use `folders.ldl` (default `ldl/`). Read
   `review.workspace.ldl` for governance and requirements. Use a read-only MCP
   session for review or run `ldl links --workspace ldl/review.workspace.ldl` with
   LDL 0.10.0. Resolve public IDs and inspect `ldl impact` in both directions.
   Use the actual workspace pair in older `.ton` or `.ldl.ton` projects. Check the
   include patterns before adding files. Keep one source per ID. The optional
   root `project.ldl` manifest is separate from the review workspace.
   Check the ticket's source, governance, manifest and candidate revisions before reuse.
2. Propose changes in `requirements/*.requirements.ldl` including subfolders.
   Use TON syntax and preserve the document's specVersion (1.0 or 1.1).
   Start with `ldl create` and `ldl add` or scoped MCP. Preview creation before
   applying it. Creation persists immediately. Inspect, validate and save subsequent
   staged edits. On a conflict reread and reconcile every affected file.
3. Reopen Approved behavior in a separate update before edits. Reopen all affected
   approvals for shared changes. Review the exact bytes with the owner through the
   ticket and rendered view. Use `ldl update` with the reviewed `--if-sha256`, real
   ticket and approval reference. Preserve retired IDs and reasons. An agent assertion
   cannot substitute for review. Keep accepted decisions immutable.
4. From the root run `pwsh -File scripts/aa-sdlc/Sync-Ldl.ps1` to publish. Use
   `-Check` for verification, `-Check -Staged` for the index, and `-Snapshot` to
   record reviewed inputs. In this SDK use `./scripts/Sync-Ldl.ps1` and its
   `-Check` switch with the pinned package. Adapt paths to project folders.
   Keep ticket previews out of the managed tree. Save all sources, manifest,
   generated Gherkin and review Markdown together.
5. Treat page links as review links. Skip legacy page operations and header checks.
   Record proof against the actual candidate. A link or an export alone proves no
   execution. A change to the reviewed inputs requires an impact assessment.

### Pages workflow

For `pages` or missing mode, edit the feature page under the project knowledge
root. Assign IDs with `Add-FeatureId.ps1` or the next unused IDs. Pull approved
scenarios with `scripts/aa-sdlc/Sync-FeatureFiles.ps1 -KnowledgeRoot <folder> -FeaturesRoot <features>`
or use `ConvertFrom-FeaturePage` in `AaFeatures.psm1` on retrieved pages.
Record page versions. Check headers with `Test-FeatureProvenance.ps1` and run the
pull with `-Check` for local pages. Seed existing Gherkin with
`ConvertTo-KnowledgePages.ps1` only after review. Never edit generated Gherkin.
