<!-- Generated from ldl/requirements/testing/test-strategy.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-qa-test-strategy decides what is tested where, and what is not · F-080

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `bdc6db2da025dbac092f3169974008e407604a8bbab8455c58a545ac2e0df7e8`

## Feature

<a id="ldl:F-080:feature:F-080"></a>

### F-080

**Output path**  testing/test-strategy.feature

**Tags**  @agent · @testing · @O-23

**Description**  For an epic or release, assign every scenario a tier and an approach, rank the risks the<br>requirement does and does not mention, decide the environments and data each tier needs,<br>and list what will not be tested with the reason, in a strategy the knowledge base holds.

**Background**

- Given a project bootstrapped with "aa init"
- And an epic with feature files in scope, an architecture, and a risk view

## Scenarios

<a id="ldl:F-080:scenario:F-080-01"></a>

### F-080-01 · The strategy starts from what Development already proves

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-01

- When "/aa-qa-test-strategy" starts
- Then it lists, for every scenario in scope, the tests that already exist and their tier
- And the strategy assigns work from where those tests stop

<a id="ldl:F-080:scenario:F-080-02"></a>

### F-080-02 · Every scenario gets the lowest tier that can observe it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-02

- When "/aa-qa-test-strategy" assigns tiers
- Then every scenario in scope has a tier and an approach
- And a scenario a unit or integration test can observe is not assigned to the end-to-end tier
- And the end-to-end tier holds only what no lower tier can see

<a id="ldl:F-080:scenario:F-080-03"></a>

### F-080-03 · Risks the requirement does not mention are named and ranked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-03

- Given the scenarios say nothing about concurrency, data volume, partial failure, or permissions
- When "/aa-qa-test-strategy" ranks the risks
- Then each of those appears as a risk with a rank
- And the highest-ranked risks name the most tests

<a id="ldl:F-080:scenario:F-080-04"></a>

### F-080-04 · The end-to-end tier is planned against containers

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-04

- When "/aa-qa-test-strategy" decides the environments
- Then the end-to-end tier is planned against the system and its dependencies in containers from the repository's definitions
- And any dependency that cannot be containerised is named with the tests that will depend on it
- And no tier relies on a shared environment being in a known state

<a id="ldl:F-080:scenario:F-080-05"></a>

### F-080-05 · Exclusions carry a reason and open questions go on the ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-05

- Given a scenario the strategy will not test
- When "/aa-qa-test-strategy" writes the strategy
- Then the scenario is listed as out of scope with the reason
- And every assumption the strategy rests on is stated
- And every question the scenarios do not answer is on the ticket

<a id="ldl:F-080:scenario:F-080-06"></a>

### F-080-06 · The strategy lives in the knowledge base, linked both ways

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/test-strategy.md#F-080-06

- When "/aa-qa-test-strategy" finishes
- Then the strategy is a page in the knowledge base linked from the epic
- And the page links back to the epic
- And the ticket records where the strategy is and what remains

## Relationships

<a id="ldl:F-080:relationship:O-23-F-080-01"></a>

### O-23-F-080-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-01](#ldl:F-080:scenario:F-080-01)

<a id="ldl:F-080:relationship:O-23-F-080-02"></a>

### O-23-F-080-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-02](#ldl:F-080:scenario:F-080-02)

<a id="ldl:F-080:relationship:O-23-F-080-03"></a>

### O-23-F-080-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-03](#ldl:F-080:scenario:F-080-03)

<a id="ldl:F-080:relationship:O-23-F-080-04"></a>

### O-23-F-080-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-04](#ldl:F-080:scenario:F-080-04)

<a id="ldl:F-080:relationship:O-23-F-080-05"></a>

### O-23-F-080-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-05](#ldl:F-080:scenario:F-080-05)

<a id="ldl:F-080:relationship:O-23-F-080-06"></a>

### O-23-F-080-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-080#scenario/F-080-06](#ldl:F-080:scenario:F-080-06)
