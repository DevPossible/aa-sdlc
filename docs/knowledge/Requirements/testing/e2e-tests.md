<!-- Generated from ldl/requirements/testing/e2e-tests.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-qa-e2e-tests proves through the whole system what only it can prove · F-076

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `e152a0e6d2d50361a40f76732722e5683c79d913193f7d2d862240340464ae2f`

## Feature

<a id="ldl:F-076:feature:F-076"></a>

### F-076

**Output path**  testing/e2e-tests.feature

**Tags**  @agent · @testing · @O-07 · @O-12 · @O-23

**Description**  Automate the scenarios the strategy assigns to the end-to-end tier by driving the system the<br>way a user does, against the system and its dependencies started in containers from the<br>repository, with a visual regression suite where a user interface exists.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with scenarios assigned to the end-to-end tier and container definitions in the repository

## Scenarios

<a id="ldl:F-076:scenario:F-076-01"></a>

### F-076-01 · The environment comes from the repository, not from a shared server

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-01

- When "/aa-qa-e2e-tests" starts the system
- Then the system and its dependencies are started in containers from the committed definitions
- And the revision under test is recorded on the ticket
- And the environment is torn down after the run

<a id="ldl:F-076:scenario:F-076-02"></a>

### F-076-02 · A dependency that cannot be containerised is marked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-02

- Given a dependency with no container definition and no faithful stand-in
- When "/aa-qa-e2e-tests" writes a test that needs it
- Then the test is marked as depending on a shared environment
- And the reason is recorded on the ticket

<a id="ldl:F-076:scenario:F-076-03"></a>

### F-076-03 · Development's happy-path tests are extended, not repeated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-03

- Given Development wrote a happy-path end-to-end test for a scenario
- When "/aa-qa-e2e-tests" handles that scenario
- Then it does not write the happy path again
- And it adds what the strategy assigns that the happy path does not cover

<a id="ldl:F-076:scenario:F-076-04"></a>

### F-076-04 · Tests drive the real entry points and own their data

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-04

- When "/aa-qa-e2e-tests" writes a test
- Then the test acts through the system's real entry points and not its internals
- And the test creates the data it needs and removes it afterwards
- And the test is tagged with the scenario it proves

<a id="ldl:F-076:scenario:F-076-05"></a>

### F-076-05 · The tier runs from the root test script in any order

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-05

- When "/aa-qa-e2e-tests" proves the suite
- Then the end-to-end tier runs from the root test script with the tier selected
- And each new test passes alone and the tier passes in shuffled order
- And the output is quoted

<a id="ldl:F-076:scenario:F-076-06"></a>

### F-076-06 · An intermittent failure is retained, never retried into acceptance

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-06

- Given a new test passes on one run and fails on the next
- When "/aa-qa-e2e-tests" sees this
- Then its failure and affected claim are retained with a defect ticket and distinguishing experiment
- And quarantine requires explicit authorization and leaves affected acceptance unresolved
- And no retry is added around it

<a id="ldl:F-076:scenario:F-076-07"></a>

### F-076-07 · Visual baselines are versioned and reviewed when they change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-07

- Given the system has a user interface
- When "/aa-qa-e2e-tests" builds the visual regression suite
- Then the baselines are versioned beside the tests
- And a changed baseline appears in the staged diff rather than being accepted silently

<a id="ldl:F-076:scenario:F-076-08"></a>

### F-076-08 · The suite is staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/e2e-tests.md#F-076-08

- When "/aa-qa-e2e-tests" finishes
- Then the tests, baselines, and feature file changes are staged as one change set with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task
- And the ticket records which scenarios now have end-to-end tests and what remains

## Relationships

<a id="ldl:F-076:relationship:O-07-F-076-01"></a>

### O-07-F-076-01

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-01](#ldl:F-076:scenario:F-076-01)

<a id="ldl:F-076:relationship:O-12-F-076-01"></a>

### O-12-F-076-01

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-01](#ldl:F-076:scenario:F-076-01)

<a id="ldl:F-076:relationship:O-23-F-076-01"></a>

### O-23-F-076-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-01](#ldl:F-076:scenario:F-076-01)

<a id="ldl:F-076:relationship:O-07-F-076-02"></a>

### O-07-F-076-02

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-02](#ldl:F-076:scenario:F-076-02)

<a id="ldl:F-076:relationship:O-12-F-076-02"></a>

### O-12-F-076-02

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-02](#ldl:F-076:scenario:F-076-02)

<a id="ldl:F-076:relationship:O-23-F-076-02"></a>

### O-23-F-076-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-02](#ldl:F-076:scenario:F-076-02)

<a id="ldl:F-076:relationship:O-07-F-076-03"></a>

### O-07-F-076-03

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-03](#ldl:F-076:scenario:F-076-03)

<a id="ldl:F-076:relationship:O-12-F-076-03"></a>

### O-12-F-076-03

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-03](#ldl:F-076:scenario:F-076-03)

<a id="ldl:F-076:relationship:O-23-F-076-03"></a>

### O-23-F-076-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-03](#ldl:F-076:scenario:F-076-03)

<a id="ldl:F-076:relationship:O-07-F-076-04"></a>

### O-07-F-076-04

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-04](#ldl:F-076:scenario:F-076-04)

<a id="ldl:F-076:relationship:O-12-F-076-04"></a>

### O-12-F-076-04

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-04](#ldl:F-076:scenario:F-076-04)

<a id="ldl:F-076:relationship:O-23-F-076-04"></a>

### O-23-F-076-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-04](#ldl:F-076:scenario:F-076-04)

<a id="ldl:F-076:relationship:O-07-F-076-05"></a>

### O-07-F-076-05

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-05](#ldl:F-076:scenario:F-076-05)

<a id="ldl:F-076:relationship:O-12-F-076-05"></a>

### O-12-F-076-05

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-05](#ldl:F-076:scenario:F-076-05)

<a id="ldl:F-076:relationship:O-23-F-076-05"></a>

### O-23-F-076-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-05](#ldl:F-076:scenario:F-076-05)

<a id="ldl:F-076:relationship:O-07-F-076-06"></a>

### O-07-F-076-06

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-06](#ldl:F-076:scenario:F-076-06)

<a id="ldl:F-076:relationship:O-12-F-076-06"></a>

### O-12-F-076-06

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-06](#ldl:F-076:scenario:F-076-06)

<a id="ldl:F-076:relationship:O-23-F-076-06"></a>

### O-23-F-076-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-06](#ldl:F-076:scenario:F-076-06)

<a id="ldl:F-076:relationship:O-07-F-076-07"></a>

### O-07-F-076-07

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-07](#ldl:F-076:scenario:F-076-07)

<a id="ldl:F-076:relationship:O-12-F-076-07"></a>

### O-12-F-076-07

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-07](#ldl:F-076:scenario:F-076-07)

<a id="ldl:F-076:relationship:O-23-F-076-07"></a>

### O-23-F-076-07

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-07](#ldl:F-076:scenario:F-076-07)

<a id="ldl:F-076:relationship:O-07-F-076-08"></a>

### O-07-F-076-08

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-076#scenario/F-076-08](#ldl:F-076:scenario:F-076-08)

<a id="ldl:F-076:relationship:O-12-F-076-08"></a>

### O-12-F-076-08

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-076#scenario/F-076-08](#ldl:F-076:scenario:F-076-08)

<a id="ldl:F-076:relationship:O-23-F-076-08"></a>

### O-23-F-076-08

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-076#scenario/F-076-08](#ldl:F-076:scenario:F-076-08)
