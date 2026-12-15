---
name: finish-branch
description: "Take a branch from \"the tests pass\" to merged: format changed files, rebase or merge from the target branch, run the configured full-suite or checkpoint merge gate, open or update the merge request linked to the ticket, and transition the ticket."
aa:
  discipline: development
  step: finish-branch
  guidance_sets: [every-step, anchored-step, code-change]
  guidance: [G-13, G-14, G-29, G-51]
  requires: [R-11, R-24, R-41, R-43, R-51]
---

# /aa-dev-finish-branch

Take a branch from "the tests pass" to merged: format changed files, rebase or merge from the target branch, run the configured full-suite or checkpoint merge gate, open or update the merge request linked to the ticket, and transition the ticket.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Verify staged sources and generated files together. Keep full-suite evidence tied to the candidate.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The branch and its ticket
- The project's branch, commit, and merge conventions from the project config
- The merged testing.fullSuite policy (absent mode means per-branch)

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read the ticket, the branch, and the project's branch,
   commit, and merge conventions from the config. If the pull changed a feature file, the
   requirement moved under the branch: say what on the ticket before going further.
2. **Check the history on the branch.** Every commit is a Conventional Commit with the ticket in
   its footer, one concern each (G-33, G-39). If one is not, say which and how to split or
   reword it; never rewrite history the user did not ask you to rewrite.
3. **Respect ownership and commit authorization.** Inspect uncommitted work; touch and stage
   only this task's files. Format and present the diff/message, then commit only under explicit
   user authorization, including standing authorization for this task's local commits (G-40).
   Otherwise leave the task changes for the user's commit. Never absorb another worker's files.
4. **Bring the branch up to date** with the target branch by the project's convention (rebase
   or merge). Resolve conflicts honestly; a conflict that changes behaviour goes on the ticket.
5. **Prove the configured gate.** Format only the files this branch changed (G-01). Read
   `testing.fullSuite` from the merged config. An absent policy or mode means `per-branch`:
   run the full root build with lint and the full test suite, every tier, and quote the output
   (G-04). Under explicit `checkpoint`, for a merge into `integrationBranch`, run build, lint,
   smoke and changed-component suites plus the suites pinning every changed public API,
   schema or shared kernel, and every additional `perMerge` check. Record the commands and
   actual scope/results under G-59; name the integration branch and full run owed at the next
   `checkpointBefore` event. Outside that integration branch the per-branch gate still applies.
   A missing or invalid checkpoint policy cannot justify deferral: name the gap and retain the
   full gate until corrected. If a configured backstop is due, the integration branch also
   needs a full checkpoint before another merge: either merges or days since its last
   successful full run reaching the bound is enough; without a recorded successful run, one
   is due now. Failed or partial runs never reset the bounds.
   In both modes run the feature-file check (G-56) for the project mode, and quote its output; a feature file that fails it blocks
   the merge until its page is changed and pulled. A failing pipeline stage is reproduced
   locally with the same script before anything else is done (G-29). Nothing is skipped or
   suppressed (G-06).
   This is the actual branch-finish gate, not a prerequisite for each development checkpoint
   or scoped local integration. A prior independent run can satisfy its named scope only
   when its candidate, relevant dependencies/environment, requirements, and evidence remain
   valid for the branch as it will be merged. Do not relabel a partial run as the full suite.
   Before each configured event, the integration-branch candidate must pass full build, lint,
   provenance and every tier. Fix checkpoint failures forward and retain their affected claims;
   ticket flaky tests with a distinguishing experiment, never retry-to-green (O-23).
   Release and installed/exposure artifact, full-suite, independent acceptance and authorization
   gates remain unchanged even when those events are not listed in `checkpointBefore`.
6. **Open or update the merge request.** Title and description reference the ticket and
   summarise the change and the tests that prove it. Link the request from the ticket and the
   ticket from the request (G-26).
7. **Respect the gates.** Never bypass a hook, a check, or a protected-branch rule (G-14).
   Merge only if the project's conventions let you and the user granted it; otherwise stop at
   the open request (G-13).
8. **Record integration evidence** on the ticket with the merge request linked (G-12).
   Keep configured In Review until stakeholder acceptance; only release makes it Done
   (G-51). Then report.

## Artifacts

**Merge request** in source control, linked from and to the ticket. Done when:

- Title and description reference the ticket and summarise the change and its tests; every commit on the branch references the ticket (O-19)
- Changed files are formatted; unrelated files are untouched (G-01); the root build passes with the lint switch (O-21)
- Full test suite passes on the branch as it will be merged by default; checkpoint mode passes the scoped gate into the integration branch and records the full run owed (O-29)
- The feature-file check passes on the branch as it will be merged; each feature matches its authoritative source (G-56)
- Every commit is a task-owned cohesive Conventional Commit made under explicit user authorization (O-17)

**Ticket transition** in the ticket system. Done when:

- The ticket retains the configured In review state with the request and merge evidence linked; stakeholder acceptance and release remain separate

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
- `src/aa-sdlc/skills/aa-guidance/sets/code-change.md`: What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.

*For this step:*

- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-14** Never use a bypass flag on a hook, check, or protected branch. If a gate blocks, fix the cause or tell the user.
- **G-29** Put every pipeline step's logic in a root script or a command committed to the repository and call it from the pipeline with the same arguments; when a pipeline step fails, reproduce it locally with that same script before changing anything. A step that can only run in the pipeline is a defect: ticket it and move the logic out.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Format only what you changed. Reformatting untouched files hides the change and creates conflicts for everyone else.
- Bring the branch up to date before the final gate. Default to the whole suite; checkpoint mode uses the mandatory scoped integration-branch merge gate and records the full run owed (O-29), never labelling partial evidence full (G-59).
- Run the feature-file check before opening or merging the request. A feature file that fails it blocks the merge; change the page and pull it, never edit the file (G-56).
- Never bypass a hook or a protected-branch rule. If a gate blocks, fix the cause or tell the user (G-14).
- Merge only if the project's conventions let you; otherwise open the request and stop (G-13).
- Honor explicit local task commit permission; otherwise present task-owned changes without committing (G-40). Remote writes, protected merges and release require separate authorization.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
