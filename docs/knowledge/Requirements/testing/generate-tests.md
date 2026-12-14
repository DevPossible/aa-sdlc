<!-- Generated from ldl/requirements/testing/generate-tests.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-qa-generate-tests tests what the requirement did not say · F-078

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `282790fed5e2bd99de3b68ac4e9c6823eeaad10f5bf295b600a0ab0fea087ba4`

## Feature

<a id="ldl:F-078:feature:F-078"></a>

### F-078

**Output path**  testing/generate-tests.feature

**Tags**  @agent · @testing · @O-08 · @O-23

**Description**  Start from the scenarios and the tests Development wrote, then apply boundaries, state<br>transitions, error and recovery paths, concurrency, and realistic interaction sequences to<br>find what the requirement did not say. Every gap is a question on the ticket and a pending<br>scenario in the feature file, and every test added is deterministic and independent.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket whose scenarios have been implemented with Development's tests passing

## Scenarios

<a id="ldl:F-078:scenario:F-078-01"></a>

### F-078-01 · Development's coverage is read and recorded before any test is written

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-01

- When "/aa-qa-generate-tests" starts
- Then it records on the ticket which tests already prove each scenario and at which tier
- And no test it adds duplicates one of them

<a id="ldl:F-078:scenario:F-078-02"></a>

### F-078-02 · A changed scenario is surfaced before work starts

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-02

- Given the ticket records the revision it was refined against
- And a linked scenario changed since that revision
- When "/aa-qa-generate-tests" starts
- Then it records on the ticket what changed
- And it says so before writing any test

<a id="ldl:F-078:scenario:F-078-03"></a>

### F-078-03 · Behaviour no scenario states becomes a question and a pending scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-03

- Given the built code has a branch no scenario describes
- When "/aa-qa-generate-tests" finds it
- Then a question naming the branch is on the ticket
- And a pending scenario tagged with the ticket is in the feature file
- And no gap is left as a comment in test code

<a id="ldl:F-078:scenario:F-078-04"></a>

### F-078-04 · Added tests are deterministic and independent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-04

- When "/aa-qa-generate-tests" adds a test
- Then the test controls time, randomness, state, and external dependencies
- And it passes when run alone and when the tier runs in shuffled order
- And no test sleeps or calls a live service

<a id="ldl:F-078:scenario:F-078-05"></a>

### F-078-05 · Tests land in the tier's home and the seams are covered

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-05

- When "/aa-qa-generate-tests" writes tests for a scenario
- Then unit tests are with the project and integration and end-to-end tests are under the tests folder
- And tests exist for the boundaries between components, tiers, and dependencies where the scenario touches them

<a id="ldl:F-078:scenario:F-078-06"></a>

### F-078-06 · A new test that exposes a defect becomes a ticket, not a weakened test

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-06

- Given a new test fails because the software is wrong
- When "/aa-qa-generate-tests" runs the suite
- Then a defect ticket linked to the anchor ticket records the failure with its output
- And the test is not weakened, skipped, or retried

<a id="ldl:F-078:scenario:F-078-07"></a>

### F-078-07 · The change is staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-07

- When "/aa-qa-generate-tests" finishes
- Then the tests and feature file changes are staged as one change set with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task
- And the ticket records what was added, the questions raised, and what remains

<a id="ldl:F-078:scenario:F-078-08"></a>

### F-078-08 · Tests beyond Development's come from a separate mind where one is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/generate-tests.md#F-078-08

- Given the harness has explicit authorization to run the aa-qa subagent
- When "/aa-qa-generate-tests" runs
- Then it hands the reading of Development's tests and of the built code, and the sorting of the findings, to the aa-qa subagent
- And where no separate reviewer is authorized or available it does that work itself, without relying on how the code was meant to work

## Relationships

<a id="ldl:F-078:relationship:O-08-F-078-01"></a>

### O-08-F-078-01

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-01](#ldl:F-078:scenario:F-078-01)

<a id="ldl:F-078:relationship:O-23-F-078-01"></a>

### O-23-F-078-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-01](#ldl:F-078:scenario:F-078-01)

<a id="ldl:F-078:relationship:O-08-F-078-02"></a>

### O-08-F-078-02

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-02](#ldl:F-078:scenario:F-078-02)

<a id="ldl:F-078:relationship:O-23-F-078-02"></a>

### O-23-F-078-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-02](#ldl:F-078:scenario:F-078-02)

<a id="ldl:F-078:relationship:O-08-F-078-03"></a>

### O-08-F-078-03

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-03](#ldl:F-078:scenario:F-078-03)

<a id="ldl:F-078:relationship:O-23-F-078-03"></a>

### O-23-F-078-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-03](#ldl:F-078:scenario:F-078-03)

<a id="ldl:F-078:relationship:O-08-F-078-04"></a>

### O-08-F-078-04

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-04](#ldl:F-078:scenario:F-078-04)

<a id="ldl:F-078:relationship:O-23-F-078-04"></a>

### O-23-F-078-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-04](#ldl:F-078:scenario:F-078-04)

<a id="ldl:F-078:relationship:O-08-F-078-05"></a>

### O-08-F-078-05

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-05](#ldl:F-078:scenario:F-078-05)

<a id="ldl:F-078:relationship:O-23-F-078-05"></a>

### O-23-F-078-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-05](#ldl:F-078:scenario:F-078-05)

<a id="ldl:F-078:relationship:O-08-F-078-06"></a>

### O-08-F-078-06

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-06](#ldl:F-078:scenario:F-078-06)

<a id="ldl:F-078:relationship:O-23-F-078-06"></a>

### O-23-F-078-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-06](#ldl:F-078:scenario:F-078-06)

<a id="ldl:F-078:relationship:O-08-F-078-07"></a>

### O-08-F-078-07

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-07](#ldl:F-078:scenario:F-078-07)

<a id="ldl:F-078:relationship:O-23-F-078-07"></a>

### O-23-F-078-07

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-07](#ldl:F-078:scenario:F-078-07)

<a id="ldl:F-078:relationship:O-08-F-078-08"></a>

### O-08-F-078-08

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-078#scenario/F-078-08](#ldl:F-078:scenario:F-078-08)

<a id="ldl:F-078:relationship:O-23-F-078-08"></a>

### O-23-F-078-08

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-078#scenario/F-078-08](#ldl:F-078:scenario:F-078-08)
