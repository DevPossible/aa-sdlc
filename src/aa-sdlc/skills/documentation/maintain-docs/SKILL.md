---
name: maintain-docs
description: "Audit the feature files, the documentation, and the knowledge base for drift from the requirement sources and the code, fix what is wrong, and raise tickets for what needs an owner. Recurring; each run anchors on a maintenance ticket."
aa:
  discipline: documentation
  step: maintain-docs
  guidance_sets: [every-step, anchored-step, repository-write]
  guidance: [G-18, G-37, G-53]
  requires: [R-06, R-16, R-30, R-42]
---

# /aa-doc-maintain-docs

Audit the feature files, the documentation, and the knowledge base for drift from the requirement sources and the code, fix what is wrong, and raise tickets for what needs an owner. Recurring; each run anchors on a maintenance ticket.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Regenerate views and verify links, status and anchors. Route requests from the published view back to Draft edits.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The project's requirement sources and other pages under its knowledge root, the feature files, and the documents folder
- Changes merged since the last audit

## Procedure

1. **Anchor and set the scope.** Read the maintenance ticket, its knowledge base page, and the
   previous health report with the revision and source revisions it audited. Audit only what is
   this project's: the pages under `conventions.knowledge.root` and the tickets
   `conventions.ticket.filter` selects, never the rest of a shared space or ticket project (T-14,
   G-55). Compute the range of changes merged since then and list the requirement sources, feature
   files, code, and documents changed in it (G-02). The scope of this run is that list plus
   anything the ticket names; record the head revision and the source revisions the audit is made
   against.
2. **Verify generated behavior.** Run the configured provenance check and compare review links and source revisions.
3. **Classify drift.** Preserve intended edits as Draft proposals under a ticket. Regenerate stale views from reviewed sources.
4. **Check every Approved scenario is linked to a ticket.** For every Approved scenario on the
   project's requirement sources, confirm it carries its ticket tag and that the ticket links back to
   the source and the scenario id (G-19, G-26). A missing link is added where the ticket is this
   project's; anything else is raised for its owner.
5. **Check the rest of the documentation against the pages, the code, and the running
   software.** Other pages under the project's root, developer documentation, runbooks, and the
   development environment configuration must agree with the requirement sources and name things that
   exist; run what they say to run where possible. A document that states behaviour no scenario
   states is a conflict: raise it as a question on the ticket, never absorb it into a page or
   quietly correct it (G-18, T-12). Documentation for something that no longer exists is deleted
   and the deletion listed. Anything a fresh clone would need and cannot find in the repository
   is a gap (O-16, G-37).
6. **Fix what this run can fix, on a branch linked to the ticket.** Each correction or deletion
   traces to a finding in the report (G-42). Change only pages under the project's own root and
   its own tickets; a problem in a shared space's structure or in another project's page or
   ticket is named for its owner, not changed (G-55). Raise a ticket in the configured project
   for anything that needs an owner, a decision, or more than this run, and link it from the
   anchor ticket (G-27, G-26).
7. **Write the health report in the knowledge base,** under the project's own root (G-53), for a
   reader who was not there (G-24): the revision range and source revisions checked, what was
   checked, what was fixed, what was deleted, what was ticketed and to which ticket, and what
   was not checked (G-15).
8. **Stage and present, then update the ticket.** Stage the documentation changes as one change
   set with a Conventional Commit message naming the ticket (G-33, G-39), present the staged
   diff and the message; honor existing explicit task commit authorization (O-17, G-40).
   Update the ticket with the report link, the tickets raised, and what remains (G-12). Then
   report.

## Artifacts

**Up-to-date documentation** in wherever it lives; changes on a branch linked to the ticket. Done when:

- Every generated feature matches its reviewed source and passes the configured provenance check
- Every Approved scenario is linked to a ticket (G-19)
- No documented behaviour contradicts a scenario or the running software

**Documentation health report** in the knowledge base. Done when:

- Lists what was checked, what was fixed, and what is ticketed for someone else

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
- `src/aa-sdlc/skills/aa-guidance/sets/repository-write.md`: What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.

*For this step:*

- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- Start from the requirement sources and walk outward. They are the truth; every feature file, page, and document is checked against them, never the reverse.
- Delete confidently. Documentation for something that no longer exists is worse than none; remove it and say so in the report.
- A contradiction between a document and a scenario is a conflict to surface, not something to quietly fix; a scenario changes only in its source, with its owner's approval (T-12).
- Audit only what is this project's, the pages under its knowledge root and the tickets its filter selects; a problem in a shared space or another project's page is named for its owner, not changed (T-14).

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
