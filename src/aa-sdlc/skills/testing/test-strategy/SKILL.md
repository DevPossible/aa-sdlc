---
name: test-strategy
description: "For an epic or release, decide what will be tested at which tier, what will be automated, what needs exploratory or manual attention, what environments and data are needed, and what will not be tested and why."
aa:
  discipline: testing
  step: test-strategy
  guidance_sets: [every-step, anchored-step]
  guidance: [G-16, G-21]
  requires: [R-16]
---

# /aa-qa-test-strategy

For an epic or release, decide what will be tested at which tier, what will be automated, what needs exploratory or manual attention, what environments and data are needed, and what will not be tested and why.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
Select Approved public IDs from the full manifest. Link actual runner evidence, distinguish omissions and propose gaps as Drafts.
Page-specific instructions apply only to `pages` or an absent setting.

## Anchor

Read the ticket, linked scenarios and supporting context (G-22). Verify the source revision and evidence under G-54. If no ticket system is reachable, record the anchor and artifacts locally, say so, and continue (T-05, T-10).

## Inputs

- The requirement sources for the scope, exported as feature files, and the architecture
- The risk view from Security and Technical Analysis
- Existing suites and their coverage

## Procedure

1. **Check the source.** Read the anchor, linked scenarios and supporting context. Verify the
   current snapshot using G-54. Read every pulled feature
   file, the ticket's knowledge base page, and the architecture it will run on. Read the risk
   view from Security and Technical Analysis and the existing suites. Note the head revision and
   the source revisions the strategy is written against so a later run can tell what changed.
2. **Inventory what is already proven.** For every scenario in scope, list the tests that exist
   for it and the tier each lives in; these are what Development owes for the requirement
   (O-08). Write the table down. The strategy starts where those tests stop (G-21).
3. **Assign every scenario a tier and an approach.** Prove each one at the lowest tier that can
   observe it; the end-to-end tier is for what only end-to-end can see. Say whether it is
   automated, exploratory, or manual, and why. No scenario is left without a row.
4. **Name and rank the risks.** Start from the risk view, then add the ones the requirement does
   not mention: concurrency, data volume, partial failure, and permissions. Rank them; the
   highest get the most tests and the most attention, and each names the scenarios or tests
   that address it or is recorded as a gap.
5. **Decide the environments and data each tier needs.** The end-to-end tier runs against the
   system and its dependencies in containers from the repository's definitions where the stack
   allows (O-12); a dependency that cannot be containerised is named with the tests that will
   depend on it. Every test owns its data and controls time, randomness, and state, so no tier
   relies on a shared environment being in a known condition (O-23).
6. **State what will not be tested, and what is not yet known.** List every out-of-scope item
   with its reason. State every assumption the strategy rests on, and put each question the
   scenarios do not answer on the ticket (G-16, G-21).
7. **Write the strategy in the knowledge base,** linked from the epic and linking back (G-25,
   G-26), for a reader who was not in this session (G-24). Check it against the acceptance:
   every scenario has a tier and an approach, the risks are ranked, the exclusions are reasoned.
8. **Update the ticket** with where the strategy is, the questions raised, and what remains
   (G-12). If the knowledge base is the documents folder, stage the page and present it with a
   Conventional Commit message; honor existing explicit task commit authorization (O-17, G-40).

## Artifacts

**Test strategy** in the knowledge base, linked from the epic. Done when:

- Every scenario is assigned a tier and an approach
- Risks are ranked and the highest have the most attention
- Out-of-scope items are listed with the reason

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/anchored-step.md`: What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

*For this step:*

- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- Push tests down. Prove it at the lowest tier that can observe it; end-to-end tests are for what only end-to-end can see.
- Name the risks the requirement does not mention. Concurrency, data volume, partial failure, and permissions rarely appear in scenarios and usually appear in incidents.

## Report

State what was produced and where, link actual run output and summarize its scope and results, name failures/skips and what remains (G-15). Update the anchor at the meaningful milestone (G-12), referencing one proportionate evidence record instead of repacking unchanged proof. Stage only task-owned changes; honor existing explicit task commit authorization, otherwise present the diff and Conventional Commit message without committing (G-40).
