---
name: explore
description: "A time-boxed session using the system with a charter and a testing lens (boundaries, states, errors, interruptions, roles), recording every surprise as a defect, a question, or a new scenario."
aa:
  discipline: testing
  step: explore
  guidance_sets: [every-step, anchored-step]
  guidance: [G-18, G-21, G-23]
  requires: [R-16]
---

# /aa-qa-explore

A time-boxed session using the system with a charter and a testing lens (boundaries, states, errors, interruptions, roles), recording every surprise as a defect, a question, or a new scenario.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Select Approved public IDs from the full manifest. Link actual runner evidence, distinguish omissions and propose gaps as Drafts.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- A charter: what area, what lens, what time box
- The running system and its scenarios

## Procedure

**Use a separate context when explicitly authorized** (G-63, decision record 0021). If this
assignment authorizes the harness to run the `aa-qa` subagent, give it steps 2 to 5 (start the system, work the charter, stop
at the time box, sort the surprises), with the ticket, the charter, and the scenarios for the area,
and write what it returns as the session notes in step 6, saying the findings came from the agent.
Otherwise do those steps yourself, keeping to the charter and the time box.
Installed agents alone grant no delegation authority. Label a fallback as self-review and
never substitute it for independent acceptance that the project requires.

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read the approved scenarios
   for the area. Write the charter on the ticket before touching the system: the area, the lens
   (boundaries, states, errors, interruptions, roles), and the time box (G-23). If any of the
   three is missing, ask. Read what the existing tests already prove for the area (O-08) so the
   session spends its time on what they do not.
2. **Start the system as it runs.** Prefer the repository's container definitions (O-12) so that
   any surprise can be reproduced later. Record the revision and the configuration under test
   at the top of the session notes (T-07).
3. **Work the charter and write as you go.** For each thing tried, note what was done, what
   happened, and whether any scenario says what should have happened (G-21). Interrupt things:
   cancel midway, drop the connection, submit twice, go back, change role. The scenarios almost
   never say what should happen then.
4. **Stop at the time box.** Report what the charter covered and what it did not. If the most
   interesting surprise deserves more, state a second time box for it before continuing, and
   never extend a session silently (G-23).
5. **Sort every surprise.** Behaviour that contradicts a scenario is a defect ticket in the
   configured project, with the steps to reproduce it, linked to this ticket (G-27). Behaviour
   no scenario states is a question on the ticket and a Draft scenario proposed on its feature
   page under the project's knowledge root, never an edit to the feature file (G-18, G-21,
   G-55). Anything unclear is a question. Nothing stays only a note.
6. **Write the session notes on the ticket:** the charter, the environment, what was tried, what
   surprised, and what was concluded, with a link to every ticket and scenario raised (G-12,
   G-24, G-26). If a page in a documents-folder knowledge base was changed, stage it and
   present it with a Conventional Commit message; honor existing explicit task commit authorization
   (O-17, G-40). Then report, naming what the charter did not reach (G-15).

## Artifacts

**Session notes** in the anchor ticket. Done when:

- Records what was tried, what surprised, and what was concluded
- Every surprise is a ticket, a question, or a Draft scenario in its requirement source

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

*For this step:*

- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- **G-23** State a time box for any open-ended investigation before starting it, stop when it is reached, and report what was found either way.
- Follow the charter until the time box, then follow the most interesting surprise. Both halves matter.
- Interrupt things. Cancel midway, lose the connection, double-submit, go back; the scenarios almost never say what should happen.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
