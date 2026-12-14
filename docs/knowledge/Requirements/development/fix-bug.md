<!-- Generated from ldl/requirements/development/fix-bug.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-dev-fix-bug reproduces a defect before fixing its cause · F-011

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `da6af05c13c9517ea7a610ca4969b4da63aac6cabbcbd845b338f3d2191c86e9`

## Feature

<a id="ldl:F-011:feature:F-011"></a>

### F-011

**Output path**  development/fix-bug.feature

**Tags**  @agent · @development · @O-23 · @T-12

**Description**  Reproduce a reported defect with a failing test, find the cause, fix the cause, and prove it<br>with the test now passing, on a branch that references the ticket.

**Background**

- Given a project bootstrapped with "aa init"
- And a defect ticket with symptoms, environment, and steps to reproduce

## Scenarios

<a id="ldl:F-011:scenario:F-011-01"></a>

### F-011-01 · No reproduction, no fix

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-01

- Given the defect cannot be reproduced from the ticket
- When "/aa-dev-fix-bug" runs
- Then the ticket records what was tried
- And it goes back for more information
- And no code is changed

<a id="ldl:F-011:scenario:F-011-02"></a>

### F-011-02 · The cause is found before code is touched

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-02

- When "/aa-dev-fix-bug" investigates
- Then each hypothesis and its test are recorded on the ticket
- And after three hypotheses without evidence it stops and reassesses

<a id="ldl:F-011:scenario:F-011-03"></a>

### F-011-03 · The fix is proven by the test that reproduced it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-03

- Given a failing test reproduces the defect
- When the fix is made
- Then the reproducing test passes
- And the full tier it lives in passes
- And no existing test was weakened, skipped, or retried

<a id="ldl:F-011:scenario:F-011-04"></a>

### F-011-04 · A defect no scenario covers gets a scenario

**Status**  Retired

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-04

- Given the defect violates behaviour no scenario states
- When "/aa-dev-fix-bug" fixes it
- Then a scenario is added to the feature file with the fix

<a id="ldl:F-011:scenario:F-011-05"></a>

### F-011-05 · An intermittent test is controlled, not retried

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-05

- Given the defect is a test that fails one run in five
- When "/aa-dev-fix-bug" fixes it
- Then the source of variance among time, randomness, state, and dependencies is named and controlled
- And no retry is added

<a id="ldl:F-011:scenario:F-011-06"></a>

### F-011-06 · The fix is staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-06

- When the fix passes its proof
- Then it is staged with a fix-typed Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-011:scenario:F-011-07"></a>

### F-011-07 · A defect no scenario covers gets a scenario proposed on its page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/fix-bug.md#F-011-07

**Tags**  @G-18

- Given the defect violates behaviour no scenario states
- When "/aa-dev-fix-bug" fixes it
- Then a Draft scenario is proposed on its feature page for its owner to approve
- And the ticket names the scenario and records it as pending approval
- And no feature file is edited; the scenario reaches the repository when it is Approved and pulled

## Relationships

<a id="ldl:F-011:relationship:O-23-F-011-01"></a>

### O-23-F-011-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-01](#ldl:F-011:scenario:F-011-01)

<a id="ldl:F-011:relationship:O-23-F-011-02"></a>

### O-23-F-011-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-02](#ldl:F-011:scenario:F-011-02)

<a id="ldl:F-011:relationship:O-23-F-011-03"></a>

### O-23-F-011-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-03](#ldl:F-011:scenario:F-011-03)

<a id="ldl:F-011:relationship:O-23-F-011-05"></a>

### O-23-F-011-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-05](#ldl:F-011:scenario:F-011-05)

<a id="ldl:F-011:relationship:O-23-F-011-06"></a>

### O-23-F-011-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-06](#ldl:F-011:scenario:F-011-06)

<a id="ldl:F-011:relationship:O-23-F-011-07"></a>

### O-23-F-011-07

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-011#scenario/F-011-07](#ldl:F-011:scenario:F-011-07)
