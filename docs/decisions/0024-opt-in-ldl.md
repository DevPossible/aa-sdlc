# 0024 Opt in to LDL in installed projects

**Date** 2026-12-14 | **Status** proposed | **Scope** projects explicitly choosing LDL

## Context

Stakeholders need to review changes without learning Git. A page and an LDL document
cannot independently authorize the same behavior.

## Options

- Preserve page authoring in every project.
- Use one project setting to choose the authoring workflow.
- Convert all projects during update.

## Decision

Use the project setting. In LDL mode review all statuses through generated Markdown,
edit the versioned source with the CLI or scoped MCP, and export Approved behavior.
Keep page authoring as the default. This proposal amends 0019 only in the selected
projects. The SDK trial remains scoped by 0023.

## Consequences

Stakeholders need an accessible channel for requested edits and review of the exact
revision. Check both the staged files and release candidate. Require a migration
rehearsal, recovery evidence and a separate decision before changing defaults.
