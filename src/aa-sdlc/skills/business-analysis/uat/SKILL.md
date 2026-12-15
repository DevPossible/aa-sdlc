---
name: uat
description: "Confirm with the people who asked for it that what was built is what they meant. Walks stakeholders through the scenarios against the built software and records acceptance or the gap."
aa:
  discipline: business-analysis
  step: uat
  guidance_sets: [every-step, anchored-step]
  guidance: [G-18, G-51]
  requires: [R-16, R-17, R-41, R-43, R-51]
---

# /aa-ba-uat

Confirm with the people who asked for it that what was built is what they meant. Walks stakeholders through the scenarios against the built software and records acceptance or the gap.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Walk Approved public IDs against the delivered build. Link observations to the candidate and open Draft corrections separately.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The feature files for the ticket or release, freshly generated from their requirement sources
- A deployed environment the stakeholder can use
- The tests Development and Testing wrote, as evidence

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Compare the generated feature
   files and source revisions with the revision and versions the ticket records they were built
   against (O-13); a scenario that changed since is noted on the ticket before the walkthrough,
   so what is accepted is what was built. Confirm that the deployed environment the
   stakeholder can use is running the build the ticket names.
2. **Assemble the evidence.** Read the tests Development and Testing wrote for the scenarios and
   their most recent results. A scenario with no passing automated test is still walked through,
   and the gap is noted on the ticket.
3. **Write the walkthrough order.** On the ticket, list every scenario for the ticket or release
   in the order the stakeholder will walk them, with the Given each needs set up first. The
   scenarios themselves are the test cases; nothing is rewritten, and none is left out.
4. **Walk the scenario, not the demo.** For each scenario, take the stakeholder through the
   Given, When, Then as written against the deployed environment and observe the result. If
   they want something else, that is a requirement change: it is recorded as a question on the
   ticket and goes through the requirement source (G-18), never through the ticket alone.
5. **Record acceptance by name.** Mark each scenario accepted or not, by whom and on what date,
   with the gap described where not. "UAT passed" is not evidence (T-07).
6. **Turn every gap into work.** A scenario not met is a new ticket for Development, linked to
   this one. A scenario met but not what was meant is a new requirement, raised as a question
   and written as a Draft scenario in its requirement source, under the project's own root, before
   anything else changes (G-18, G-55); it is not a failure of the build. Never edit a feature
   file. No gap is left as a note that fades.
7. **Update the ticket.** Write the UAT results report on the anchor ticket, linked from the
   knowledge base page and back (G-26), with what was accepted, what was not, the tickets
   raised, and what remains (G-12). Where this step changed a requirement source in the documents
   folder, stage it and present the summary with a Conventional Commit message; honor existing explicit task commit authorization (O-17, G-40). Then report.

## Artifacts

**UAT test cases** in the generated feature files, as the scenarios themselves, plus a walkthrough order on the ticket. Done when:

- Every scenario for the ticket is covered by the walkthrough

**UAT results report** in the anchor ticket, linked from the knowledge base page. Done when:

- Each scenario is marked accepted or not, by whom, with the gap described where not
- Every gap is a new ticket or a scenario change, never a note that fades

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

*For this step:*

- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Test the scenario, not the demo. Walk the stakeholder through the Given, When, Then as written; if they want something else, that is a requirement change, and it goes through the requirement source.
- A gap is not a failure of the build if the scenario was met. Record it as a new requirement so Development is not blamed for a discovery miss.
- Record acceptance by name. "Accepted by the product owner on this date" is evidence; "UAT passed" is not.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
