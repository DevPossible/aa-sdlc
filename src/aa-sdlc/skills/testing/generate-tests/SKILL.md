---
name: generate-tests
description: "Start from the scenarios and the tests Development wrote, then apply general testing strategies to find and test what the requirement did not say. Every gap becomes a question on the ticket and a Draft scenario on the requirement source."
aa:
  discipline: testing
  step: generate-tests
  guidance_sets: [every-step, anchored-step, repository-write, test-writing]
  guidance: [G-07, G-18, G-19, G-21, G-49]
  requires: [R-16, R-17, R-40]
---

# /aa-qa-generate-tests

Start from the scenarios and the tests Development wrote, then apply general testing strategies to find and test what the requirement did not say. Every gap becomes a question on the ticket and a Draft scenario on the requirement source.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Select Approved public IDs from the full manifest. Link actual runner evidence, distinguish omissions and propose gaps as Drafts.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The ticket's scenarios and the tests already written for them
- The test strategy for the epic
- The built code, read for branches and states the scenarios do not mention

## Procedure

**Use a separate context when explicitly authorized** (G-63, decision record 0021). If this
assignment authorizes the harness to run the `aa-qa` subagent, give it steps 2 to 4 (read Development's tests, read the built
code for what the scenarios do not say, sort the findings), with the ticket, its scenarios, and the
branch, and write the tests from what it returns in step 5, saying the findings came from the agent.
Otherwise do those steps yourself, without relying on what you know of how the code was meant to
work.
Installed agents alone grant no delegation authority. Label a fallback as self-review and
never substitute it for independent acceptance that the project requires.

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Then read the generated
   scenarios and the test strategy for the epic. Confirm the change Development made for the
   ticket is at the head; if the ticket records a revision or source revisions, compare them with
   the head and the pages now, and record what changed on the ticket (O-13). Run the tiers the
   ticket touches from the root test script and keep the output as the starting point (G-04).
2. **Read Development's tests and say what they cover.** For each scenario, list the unit,
   integration, and end-to-end tests that already prove it (O-08). Write that coverage on the
   ticket. This step starts where those tests stop and never duplicates one (G-21).
3. **Read the built code for what the scenarios do not say.** Look for branches, states, and
   inputs no scenario names, and look hardest at the seams: between components, between tiers,
   and between the system and its dependencies. List each candidate with the strategy that
   found it: boundaries, state transitions, error and recovery paths, concurrency, realistic
   interaction sequences (G-21).
4. **Sort every finding before writing a test.** Behaviour a scenario states but no test proves
   is a test to write. Behaviour the code has that no scenario states is a question on the
   ticket and a Draft scenario proposed in its requirement source, tagged with the ticket, with its id
   cell left empty for G-49 to fill (G-07, G-19). The feature file is never
   edited; the scenario reaches the repository when its owner approves it and the page is pulled
   again (G-18). Propose it only on a page under the project's own knowledge root (G-55). A gap
   is never left as a comment in test code.
5. **Write the tests on a branch that references the ticket** (G-39). Unit tests live with the
   project; integration and end-to-end tests live under the tests folder (G-25). Every test
   controls time, randomness, state, and dependencies, and runs alone and in any order with the
   same result (O-23, G-46); end-to-end tests run against containers started from the
   repository's definitions where the stack allows (O-12). Each test names the scenario or the
   question it serves (G-42).
6. **Prove the suite.** Run the touched tiers from the root test script, then each new test on
   its own and the tier in shuffled order, and quote the output (G-04, O-23). A new test that
   fails because the software is wrong is a defect ticket linked to this one; it is never
   weakened, skipped, or retried into green (G-06).
7. **Stage and present.** Stage the tests, and the page changes where the knowledge base is the
   documents folder, as one change set with a Conventional Commit message naming the ticket
   (G-33, G-39), present the staged diff and the message; honor existing explicit task commit authorization (O-17, G-40).
8. **Update the ticket** with which scenarios now have tests beyond Development's, the questions
   raised and the Draft scenarios proposed, any defect tickets, and what remains, linked both
   ways (G-12, G-26). Then report.

## Artifacts

**Extended test suite** in unit tests with the project; integration and e2e under tests/. Done when:

- Adds tests for boundaries, state transitions, error and recovery paths, concurrency, and realistic interaction sequences where relevant
- Does not duplicate Development's tests

**Gaps as scenarios and questions** in the configured requirements source and the anchor ticket. Done when:

- Every behaviour found that the requirement did not specify is a question on the ticket and a Draft scenario proposed in its requirement source

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
- `src/aa-sdlc/skills/aa-guidance/sets/repository-write.md`: What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
- `src/aa-sdlc/skills/aa-guidance/sets/test-writing.md`: What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.

*For this step:*

- **G-07** Write business-facing behaviour as Gherkin scenarios in the features folder before the change, and technical behaviour as executable tests alongside it.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- Read Development's tests first and say what they cover. Your job starts where theirs stops.
- Test the seams. The boundaries between components, between tiers, and between the system and its dependencies are where the requirement was vaguest.
- Every test you add runs alone and in any order with the same result. Control time, randomness, state, and dependencies; never lean on another test having run first (O-23).
- A Draft scenario on the requirement source is a real scenario awaiting an answer; it reaches the repository only when its owner approves it. Do not leave gaps as comments in test code, and never add them to a feature file (G-18).

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
