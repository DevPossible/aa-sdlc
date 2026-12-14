<!-- Generated from ldl/requirements/framework/test-responsibility.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Development proves the requirement; Testing goes beyond it · F-042

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `19ce256661943898b0cc57ea2479c63937ab277837bf00778d0f98cc379ee836`

## Feature

<a id="ldl:F-042:feature:F-042"></a>

### F-042

**Output path**  framework/test-responsibility.feature

**Tags**  @framework · @agent · @O-08 · @T-07

**Description**  The Development discipline writes the automated tests that show a requirement is met. The<br>Testing discipline makes the suite as comprehensive as is reasonable and turns every gap it<br>finds into a scenario. Each has a job the other cannot do.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket linked to scenarios on a feature page

## Scenarios

<a id="ldl:F-042:scenario:F-042-01"></a>

### F-042-01 · Implementing a ticket includes the tests that prove it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-01

**Tags**  @G-20

- When "/aa-dev-implement" runs for the ticket
- Then each delivered scenario has passing tests at justified tiers with its test mapping and rationale recorded
- And tests cover the happy paths, relevant permutations and obvious negative cases
- And changed boundaries have integration proof and user-visible flows have happy-path end-to-end proof
- And equivalent assertions are not automatically duplicated at every tier

<a id="ldl:F-042:scenario:F-042-02"></a>

### F-042-02 · A ticket is not done without its tests

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-02

**Tags**  @G-20

- Given the code for the ticket is written
- And the tests that prove it do not yet exist or do not pass
- When "/aa-dev-implement" reports its outcome
- Then the ticket is reported as not done
- And the missing or failing tests are named

<a id="ldl:F-042:scenario:F-042-03"></a>

### F-042-03 · Testing starts from the feature files

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-03

**Tags**  @G-21

- When "/aa-qa-generate-tests" runs for the ticket
- Then it reads the ticket's scenarios first
- And it reads the tests Development already wrote
- And it does not duplicate them

<a id="ldl:F-042:scenario:F-042-04"></a>

### F-042-04 · Testing applies general strategies beyond the requirement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-04

**Tags**  @G-21

- When "/aa-qa-generate-tests" runs for the ticket
- Then it considers boundaries, state transitions, error and recovery paths, and concurrency
- And it considers realistic sequences of user interaction
- And it adds tests for what the requirement did not say

<a id="ldl:F-042:scenario:F-042-05"></a>

### F-042-05 · A gap becomes a question and a scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-05

**Tags**  @G-21 · @T-12

- Given Testing finds behaviour the requirement did not specify
- When "/aa-qa-generate-tests" records the gap
- Then a question is added to the anchor ticket
- And a Draft scenario is proposed on its feature page, tagged with the ticket, pending the answer
- And no feature file is edited; the scenario reaches the repository when it is Approved and pulled

<a id="ldl:F-042:scenario:F-042-06"></a>

### F-042-06 · Neither discipline hides a failure

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/test-responsibility.md#F-042-06

- Given a test written by either discipline fails
- When the step reports its outcome
- Then the failure is reported with its output
- And the test is not skipped, disabled, or weakened to pass

## Relationships

<a id="ldl:F-042:relationship:O-08-F-042-01"></a>

### O-08-F-042-01

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-01](#ldl:F-042:scenario:F-042-01)

<a id="ldl:F-042:relationship:O-08-F-042-02"></a>

### O-08-F-042-02

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-02](#ldl:F-042:scenario:F-042-02)

<a id="ldl:F-042:relationship:O-08-F-042-03"></a>

### O-08-F-042-03

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-03](#ldl:F-042:scenario:F-042-03)

<a id="ldl:F-042:relationship:O-08-F-042-04"></a>

### O-08-F-042-04

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-04](#ldl:F-042:scenario:F-042-04)

<a id="ldl:F-042:relationship:O-08-F-042-05"></a>

### O-08-F-042-05

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-05](#ldl:F-042:scenario:F-042-05)

<a id="ldl:F-042:relationship:O-08-F-042-06"></a>

### O-08-F-042-06

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-042#scenario/F-042-06](#ldl:F-042:scenario:F-042-06)
