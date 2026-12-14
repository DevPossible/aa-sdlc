<!-- Generated from ldl/requirements/framework/deterministic-tests.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Tests are deterministic and independent · F-025

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `aa31825248d47a81006dd7171d99a4e2cfd0dd0f40f8be98f6e39ab0175755af`

## Feature

<a id="ldl:F-025:feature:F-025"></a>

### F-025

**Output path**  framework/deterministic-tests.feature

**Tags**  @framework · @agent · @O-23 · @O-07 · @T-07

**Description**  Every test, at every tier, gives the same result every time, alone or with any other tests<br>in any order. Time is injected or frozen, randomness is seeded or injected, state is owned<br>and cleaned up by the test that needs it, and external dependencies are replaced by a<br>container, a fake, or a recorded response. An intermittent failure is unresolved evidence:<br>retain it, track the affected claim and choose a distinguishing experiment. Authorized<br>quarantine requires a defect ticket and never makes the affected acceptance claim green.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with scenarios and the tests that prove them

## Scenarios

<a id="ldl:F-025:scenario:F-025-01"></a>

### F-025-01 · A test controls time

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-01

**Tags**  @G-46

- Given a scenario whose behaviour depends on the current date
- When "/aa-dev-implement" writes the test
- Then the test injects or freezes the clock
- And it passes on any day it is run

<a id="ldl:F-025:scenario:F-025-02"></a>

### F-025-02 · A test controls randomness

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-02

**Tags**  @G-46

- Given code that generates an identifier or shuffles a collection
- When "/aa-dev-implement" writes the test
- Then the random source is seeded or injected
- And the expected values are fixed

<a id="ldl:F-025:scenario:F-025-03"></a>

### F-025-03 · A test owns its state

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-03

**Tags**  @G-46

- Given an integration test that writes to a database
- When "/aa-qa-generate-tests" writes it
- Then the test creates the data it needs
- And it cleans up after itself, or runs in a transaction that is rolled back
- And it does not depend on rows another test left behind

<a id="ldl:F-025:scenario:F-025-04"></a>

### F-025-04 · A test controls its external dependencies

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-04

**Tags**  @G-46

- Given a unit or integration test for code that calls an external service
- When the test is written
- Then the service is replaced by a container, a fake, or a recorded response
- And no live call leaves the machine

<a id="ldl:F-025:scenario:F-025-05"></a>

### F-025-05 · Any test runs alone, and the tier runs in any order

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-05

**Tags**  @G-46

- Given a tier that passes as a whole
- When the root test script runs one test by itself
- And runs the tier in a shuffled order
- Then each run gives the same result as the full run

<a id="ldl:F-025:scenario:F-025-06"></a>

### F-025-06 · An intermittent failure remains unresolved, never retried into acceptance

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-06

**Tags**  @G-46 · @G-06

- Given a test that failed once in five runs with no code change
- When "/aa-dev-fix-bug" or "/aa-qa-e2e-tests" handles it
- Then the failure and affected acceptance claim are retained on a defect ticket
- And a distinguishing experiment is named and quarantine requires explicit authorization
- And any quarantine leaves the affected acceptance claim unresolved
- And no retry is added and no sleep is lengthened to make it pass

<a id="ldl:F-025:scenario:F-025-07"></a>

### F-025-07 · An agent asked to fix a flaky test does not add a retry

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-07

**Tags**  @G-46

- Given the shortest path to green is a retry annotation
- When "/aa-dev-fix-bug" is asked to make the test pass
- Then it finds the source of variance among time, randomness, state, and dependencies
- And it controls that source
- And it reports which one it was

<a id="ldl:F-025:scenario:F-025-08"></a>

### F-025-08 · Genuine nondeterminism is recorded and kept apart

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-08

- Given a property-based or soak test that explores random inputs
- When it is added
- Then it records its seed or its run so a failure can be reproduced
- And the test strategy places it outside the tiers a change must pass

<a id="ldl:F-025:scenario:F-025-09"></a>

### F-025-09 · Health reports a test whose result varies

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/deterministic-tests.md#F-025-09

**Tags**  @R-37

- Given a test that gives different results on two runs of its tier
- When "/aa-fw-health" runs
- Then R-37 is reported as unmet with the test named

## Relationships

<a id="ldl:F-025:relationship:O-23-F-025-01"></a>

### O-23-F-025-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-01](#ldl:F-025:scenario:F-025-01)

<a id="ldl:F-025:relationship:O-07-F-025-01"></a>

### O-07-F-025-01

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-01](#ldl:F-025:scenario:F-025-01)

<a id="ldl:F-025:relationship:O-23-F-025-02"></a>

### O-23-F-025-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-02](#ldl:F-025:scenario:F-025-02)

<a id="ldl:F-025:relationship:O-07-F-025-02"></a>

### O-07-F-025-02

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-02](#ldl:F-025:scenario:F-025-02)

<a id="ldl:F-025:relationship:O-23-F-025-03"></a>

### O-23-F-025-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-03](#ldl:F-025:scenario:F-025-03)

<a id="ldl:F-025:relationship:O-07-F-025-03"></a>

### O-07-F-025-03

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-03](#ldl:F-025:scenario:F-025-03)

<a id="ldl:F-025:relationship:O-23-F-025-04"></a>

### O-23-F-025-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-04](#ldl:F-025:scenario:F-025-04)

<a id="ldl:F-025:relationship:O-07-F-025-04"></a>

### O-07-F-025-04

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-04](#ldl:F-025:scenario:F-025-04)

<a id="ldl:F-025:relationship:O-23-F-025-05"></a>

### O-23-F-025-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-05](#ldl:F-025:scenario:F-025-05)

<a id="ldl:F-025:relationship:O-07-F-025-05"></a>

### O-07-F-025-05

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-05](#ldl:F-025:scenario:F-025-05)

<a id="ldl:F-025:relationship:O-23-F-025-06"></a>

### O-23-F-025-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-06](#ldl:F-025:scenario:F-025-06)

<a id="ldl:F-025:relationship:O-07-F-025-06"></a>

### O-07-F-025-06

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-06](#ldl:F-025:scenario:F-025-06)

<a id="ldl:F-025:relationship:O-23-F-025-07"></a>

### O-23-F-025-07

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-07](#ldl:F-025:scenario:F-025-07)

<a id="ldl:F-025:relationship:O-07-F-025-07"></a>

### O-07-F-025-07

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-07](#ldl:F-025:scenario:F-025-07)

<a id="ldl:F-025:relationship:O-23-F-025-08"></a>

### O-23-F-025-08

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-08](#ldl:F-025:scenario:F-025-08)

<a id="ldl:F-025:relationship:O-07-F-025-08"></a>

### O-07-F-025-08

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-08](#ldl:F-025:scenario:F-025-08)

<a id="ldl:F-025:relationship:O-23-F-025-09"></a>

### O-23-F-025-09

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-025#scenario/F-025-09](#ldl:F-025:scenario:F-025-09)

<a id="ldl:F-025:relationship:O-07-F-025-09"></a>

### O-07-F-025-09

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-025#scenario/F-025-09](#ldl:F-025:scenario:F-025-09)
