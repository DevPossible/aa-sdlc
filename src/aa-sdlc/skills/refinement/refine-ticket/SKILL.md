---
name: refine-ticket
description: "Bring one ticket to the definition of ready: scenarios linked and complete, acceptance criteria checkable, size agreed, dependencies clear, questions answered or owned."
aa:
  discipline: refinement
  step: refine-ticket
  guidance_sets: [every-step, anchored-step]
  guidance: [G-16, G-18, G-28, G-31, G-51]
  requires: [R-16, R-23, R-27, R-41, R-43, R-51]
---

# /aa-rf-refine-ticket

Bring one ticket to the definition of ready: scenarios linked and complete, acceptance criteria checkable, size agreed, dependencies clear, questions answered or owned.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Select reviewed public IDs, capture the exact source revision and record unresolved dependencies before planning.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The ticket and its linked scenarios on their requirement sources
- Open questions on the ticket
- The team's definition of ready from the project config or knowledge base

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read only this project's tickets and the pages under its
   knowledge root (G-55). Read the scenarios before the ticket description: the description is
   what someone thought, the scenarios are what was agreed. Read the open questions and the
   team's definition of ready from the project config or knowledge base.
2. **Scenarios linked and complete.** Every scenario the ticket delivers is Approved on its
   requirement source, tagged there with the ticket, and concrete enough to test, and the ticket links
   to the page and names the scenario ids (G-19). A scenario still in Draft is not agreed, and
   the ticket is not ready until its owner approves it. The acceptance criteria are the
   scenarios, never a restatement. A gap found here goes back to Business Analysis as a
   question on the ticket, never forward as a guess; a requirement changes on its page, never in
   the ticket or a feature file (G-18).
3. **Dependencies and questions.** Dependencies are links to other tickets, not prose. Every
   open question has an answer or an owner (G-16). A ticket with an unanswered question that
   changes the scope is not ready, however small it looks.
4. **Size from the thinking, not the title.** Before any number, write on the ticket what
   changes, what is unknown, and what could go wrong, at a depth that matches the stakes: a
   sentence for a small change, a request for plan-implementation for a large one. Record the
   size citing that reasoning (O-10). If a number is asked for before the thinking exists, give
   a labelled range and do not record it as the size.
5. **Record the revision and the source revisions** the scenarios were checked against, so the
   step that picks the ticket up can see what moved in the repository and on the pages (O-13,
   G-31, G-54).
6. **Say whether it is ready.** Either it meets every item of the definition of ready, or the
   ticket says which item it does not and why it proceeds anyway. Neither is hidden.
7. **Update the ticket** with the outcome and what remains (G-12). Then report.

## Artifacts

**Ready ticket** in the ticket system. Done when:

- Meets every item of the definition of ready, or says which item it does not and why it proceeds anyway
- Acceptance criteria are the scenarios, not a restatement of them
- Size is recorded with the implementation thinking that grounds it, and cites it
- Records the repository revision and the requirement source versions the scenarios were checked against (O-13, G-54)

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

*For this step:*

- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-31** When a ticket is refined or its plan is confirmed, record on the ticket the repository revision its scenarios and plan were checked against.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Read the scenarios before the ticket description. The description is what someone thought; the scenarios are what was agreed.
- Size from the thinking, not the title. Before putting a number on it, write on the ticket what changes, what is unknown, and what could go wrong, at a depth that matches the stakes; a sentence for a small change, a full plan-implementation for a large one (O-10).
- A ticket with an unanswered question that changes the scope is not ready, however small it looks.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
