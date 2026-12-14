---
name: discover
description: "Capture what stakeholders need, as they say it and as they mean it. Produces the initial requirements as draft scenarios and a question log of everything not yet answered."
aa:
  discipline: business-analysis
  step: discover
  guidance_sets: [every-step, anchored-step, repository-write]
  guidance: [G-16, G-18, G-19, G-35, G-49, G-57]
  requires: [R-16, R-29, R-48]
---

# /aa-ba-discover

Capture what stakeholders need, as they say it and as they mean it. Produces the initial requirements as draft scenarios and a question log of everything not yet answered.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Capture needs as Draft scenarios with permanent public IDs and observable steps. Link open questions and the review page to the epic.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The anchor epic and its outcome
- Stakeholder input: a conversation, a transcript, a document, or a session with the user
- Existing system documentation and the project's requirement sources
- Any screenshot or mock-up offered as the request, treated as evidence rather than as the requirement (O-15)

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read the existing feature
   pages under the project's own root and the system documentation for the area, so a need
   already stated is recognised rather than written twice; read nothing from another project's
   pages as this project's (G-55).
2. **Take the input as it arrives.** A conversation, a transcript, a document, or a session with
   the user. If it arrives as a screenshot or mock-up, treat it as a witness, not a
   specification: write the goals and scenarios it implies and log what it does not show as
   questions (G-35, O-15). The mock-up is regenerated from the confirmed scenarios later.
3. **Record Draft behavior.** Use the configured source and stable public IDs (G-49). Capture
   observable Given, When and Then steps. Preserve exclusions and link questions to the epic.
4. **Ask the confirming question, not the leading one.** Where the input is ambiguous, ask
   "What happens when X?" rather than "So when X happens you need Y?", and record the answer as
   a scenario or as a question.
5. **Record what was not said.** Silence on error cases, permissions, and edge conditions is a
   question, not an assumption. Put every question in the question log on the anchor epic with
   its context and an owner (G-16).
6. **Check where the truth lives.** Every stated need is now a scenario or an explicit
   non-requirement on a requirement source; nothing lives only in the ticket, a feature file, or the
   conversation. A requirement found only in the ticket, or in a feature file no page generates,
   is raised as a conflict, never absorbed (G-18).
7. **Update the epic and present the change.** Link the epic to each requirement source and its
   scenario ids, and each source back (G-19, G-26). Update the epic with what was captured, the
   question log, and what remains (G-12). Where the pages are in the documents folder, stage the
   new and changed pages and present the summary with a Conventional Commit message; honor existing explicit task commit authorization (O-17, G-40). Then report.

## Artifacts

**Initial requirements** in the configured requirements source as Draft scenarios, tagged with the epic. Done when:

- Every stated need is a scenario or an explicit non-requirement
- Business objectives and scope boundaries appear in the feature description
- Every feature and scenario has its id, and the epic links to each source and its scenario ids

**Question log** in the anchor epic, as open questions. Done when:

- Every unanswered question has context and an owner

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
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Write it as Gherkin from the first pass. A requirement captured in prose has to be translated later and loses something each time; a Draft scenario on a requirement source can be wrong in a way everyone can see, and the repository gets it only once it is Approved.
- Ask the confirming question, not the leading one. "So when X happens you need Y?" invites agreement; "What happens when X?" invites the truth.
- Record what was not said. Silence on error cases, permissions, and edge conditions is a question, not an assumption.
- A picture is a witness, not a specification. When the request arrives as a screenshot or mock-up, write the goals and scenarios it implies, log what it does not show as questions, and let the mock-up be regenerated from the confirmed scenarios later (O-15).

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
