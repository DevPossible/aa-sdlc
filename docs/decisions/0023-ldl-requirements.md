# 0023 Generate SDK feature files and review pages from repository requirements

**Date** 2026-12-14 | **Status** proposed | **Scope** SDK repository

## Context

[Decision 0019](0019-knowledge-base-is-the-source-of-truth-for-requirements.md)
moved authoring to the knowledge base so stakeholders could work without Git.
The SDK needs to follow a policy to the scenarios it governs, keep retired IDs
and verify the exact inputs used to build the package. The old table importer
has no model for those relationships.

## Options

- Keep editing tables and maintain the policy links separately. Two edits would
  be necessary whenever the scope of a policy changes.
- Allow edits to both Markdown and LDL. An agent would have to reconcile competing
  revisions before publishing either.
- Review edits to one versioned LDL source through the CLI or MCP, then generate
  Markdown for stakeholders and Gherkin for the executors.

## Decision

Trial the third option in the SDK. The [governance library](../../ldl/framework.governance.ldl)
records ADR23 as a scoped amendment to ADR19. The existing F-037 page contracts,
O-01, R-46 and the page helpers still describe the installed workflow.
The SDK uses the LDL manifest for provenance instead of page headers.

## Consequences

Contributors install a pinned build dependency. Stakeholders can review all statuses
in Markdown and request changes through a scoped agent. Only reviewed scenarios reach
feature execution. The [migration notes](../../ldl/README.md) describe the historical
evidence and its limits. Confirm that stakeholders can actually propose and review
changes before extending the trial to installed projects.
