---
name: refine-requirements
description: "Close the gaps. Turn draft scenarios into complete, unambiguous, testable ones; record the technical constraints they must live within; link every scenario to its ticket and source."
aa:
  discipline: business-analysis
  step: refine-requirements
  guidance_sets: [every-step, anchored-step, repository-write]
  guidance: [G-16, G-18, G-19, G-35, G-49, G-53, G-57]
  requires: [R-16, R-29, R-42, R-48]
---

# /aa-ba-refine-requirements

Close the gaps. Turn draft scenarios into complete, unambiguous, testable ones; record the technical constraints they must live within; link every scenario to its ticket and source.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Read the exact source, reopen before editing and request review of the digest. Record ticket and approval separately. Reopen affected approvals before changing shared setup.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- Draft scenarios on their requirement sources and the question log from discover
- Answers from stakeholders
- Technical constraints from Technical Analysis and Security, if available

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read the question log from
   discover, the answers stakeholders have given, and the technical constraints from Technical
   Analysis and Security where they exist. Read each requirement source immediately before changing
   it (G-03).
2. **Apply the answers.** Propose edits in the authoritative source first (G-18). Record each
   unresolved question on the ticket with an owner and the next review.
3. **Goals before pictures.** Where an answer arrived as a mock-up or screenshot, write the
   scenario it implies and log what it does not show as a question; the picture is evidence,
   not the requirement (G-35, O-15).
4. **One behaviour per scenario.** Split any scenario whose Then describes two outcomes that
   could fail independently. Replace every "should work correctly" with concrete Given, When,
   Then steps.
5. **Make it executable in principle.** Every step names something a test could observe; a step
   that cannot be observed is rewritten or recorded as a question, never left as a hope. Assign permanent IDs (G-49).
6. **Record review.** Generate only confirmed Approved scenarios. Unresolved cases stay Draft.
   Retire superseded cases with a reason and preserve their IDs.
7. **Record the constraints.** Write the technical constraints document in the knowledge base,
   linked from the epic: the platform, integration, compliance, and performance constraints the
   scenarios must satisfy, each with its source. A constraint that contradicts a scenario is a
   question on the ticket, not a silent edit.
8. **Update the ticket and present the change.** Link the ticket to each requirement source and the
   ids of its scenarios, and each source back (G-19, G-26). Update the ticket with which
   ambiguities were resolved, which remain as open questions, and what remains (G-12). Stage the
   generated feature files, and the changed pages where they are in the documents folder, and
   present the summary with a Conventional Commit message; honor existing explicit task commit authorization (O-17, G-40). Then report.

## Artifacts

**Requirement sources** in the configured requirements source. Done when:

- Every scenario has concrete Given, When, Then steps with no "should work correctly"
- Every scenario the stakeholder confirmed is Approved and tagged with its ticket; the ticket links to the source and the scenario ids
- Ambiguities are resolved or recorded as open questions on the ticket

**Technical constraints document** in the knowledge base, linked from the epic. Done when:

- Lists the constraints (platform, integration, compliance, performance) the scenarios must satisfy, each with its source

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
- `src/aa-sdlc/skills/aa-guidance/sets/repository-write.md`: What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.

*For this step:*

- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-35** Start every requirement from written goals: the outcome, then the scenarios. When a screenshot or mock-up arrives first, treat it as evidence of what someone wants: write the goals and scenarios it implies, record what it does not show as questions on the ticket, get them confirmed, and only then produce a mock-up from them.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- One behaviour per scenario. If a scenario needs "and" in its Then to describe two outcomes that could fail independently, split it.
- Make it executable in principle. Every step must be something a test could observe; if it cannot be observed, it is not a requirement, it is a hope.
- Trace every change. Change the scenario in its requirement source first; the ticket's acceptance criteria follow the page and the repository gets the change by pulling it (T-12). Never edit the ticket first, and never edit a feature file.
- A scenario is Approved when the stakeholder confirms it, not when it reads well. Until then it stays Draft on the page and never reaches the repository.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
