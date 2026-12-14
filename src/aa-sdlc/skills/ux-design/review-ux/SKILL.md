---
name: review-ux
description: "Use the built software the way a user would and record where the interaction fails the scenario, the prototype, or plain sense. Raises tickets for what it finds."
aa:
  discipline: ux-design
  step: review-ux
  guidance_sets: [every-step, anchored-step]
  guidance: [G-36]
  requires: [R-16, R-29]
---

# /aa-ux-review-ux

Use the built software the way a user would and record where the interaction fails the scenario, the prototype, or plain sense. Raises tickets for what it finds.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Trace prototype decisions to reviewed scenarios. Propose changed expectations as Drafts.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The deployed or locally running feature
- The scenarios, freshly generated from their requirement sources, and the prototype

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Compare the generated feature
   files and source revisions with the revision and versions the ticket records (O-13) and note on
   the ticket any scenario that changed after the prototype was made, so a
   difference between them is not mistaken for a finding. Confirm the deployed or locally
   running feature is the build the ticket names.
2. **Follow the scenario literally first.** For each scenario with a user interface, do exactly
   the Given, When, Then as written and compare what happened with the Then and with the mockup
   that names the scenario (G-36). Record every difference as a finding.
3. **Then wander.** Use the feature the way a user would: the wrong order, the back button, an
   empty state, a second attempt, a slow response. Record every surprise as a finding, whether
   or not a scenario covers it.
4. **Write each finding to the standard.** Each names the scenario or flow, what was expected,
   what happened, and the severity, with a capture as evidence where it helps (T-07).
5. **Distinguish defect from design.** "It does not do what the scenario says" is a defect for
   Development. "The scenario was wrong" is a requirement change for Business Analysis, raised
   as a question on the ticket and proposed on the scenario's requirement source for its owner to
   approve, then the mock-up (G-18, G-36); never edit a feature file.
   Behaviour the mock-up shows that no scenario states is a question, not a defect.
6. **Raise the tickets.** Every finding with severity above cosmetic becomes a ticket in the
   configured ticket project, linked to this one (G-27, G-55). Cosmetic findings are listed on
   the page.
7. **Update the ticket.** Record the usability findings on the anchor ticket and the knowledge
   base page, linked both ways (G-26), with the tickets raised, what was not exercised, and what
   remains (G-12). Then report.

## Artifacts

**Usability findings** in the anchor ticket and the knowledge base page. Done when:

- Each finding names the scenario or flow, what was expected, what happened, and the severity
- Each finding with severity above cosmetic is a ticket

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

*For this step:*

- **G-36** Generate every mock-up from confirmed scenarios and name on it the scenarios it renders. Behaviour a mock-up shows that no scenario states is a question on the ticket, not a requirement; change the scenario first, then the mock-up (T-12).
- Follow the scenario literally first, then wander. The literal pass finds what was missed; the wander finds what was never imagined.
- Distinguish defect from design. "It does not do what the scenario says" goes to Development; "the scenario was wrong" goes to Business Analysis as a requirement change.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
