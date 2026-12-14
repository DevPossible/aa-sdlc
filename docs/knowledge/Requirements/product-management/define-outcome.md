<!-- Generated from ldl/requirements/product-management/define-outcome.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-define-outcome writes down what an initiative is for and how we will know · F-052

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `75b6682571c1cb9582e1a527d7b46bb3ab8910c157fdb2753eb71860f3c6099a`

## Feature

<a id="ldl:F-052:feature:F-052"></a>

### F-052

**Output path**  product-management/define-outcome.feature

**Tags**  @agent · @product-management · @O-15 · @O-18

**Description**  Write the outcome of an initiative as a change in a measure, with the metric, its current<br>value, and the target, who benefits, and what is out of scope, on the anchor epic, so every<br>later step can answer "does this serve the outcome".

**Background**

- Given a project bootstrapped with "aa init"
- And an idea or problem statement for a new initiative

## Scenarios

<a id="ldl:F-052:scenario:F-052-01"></a>

### F-052-01 · The outcome is a change in a measure, not a list of features

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-01

- When "/aa-pd-define-outcome" writes the epic
- Then the outcome is stated as a change in a measure
- And the epic names who benefits and what they can do afterwards that they cannot do now
- And a statement that could be satisfied by shipping something nobody uses is rewritten

<a id="ldl:F-052:scenario:F-052-02"></a>

### F-052-02 · The metric has a baseline and a target

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-02

- When "/aa-pd-define-outcome" writes the epic
- Then the epic names the success metric, its current value, and the target
- And a current value that was estimated rather than measured is labelled as an estimate

<a id="ldl:F-052:scenario:F-052-03"></a>

### F-052-03 · A screenshot that arrives first is evidence, not the requirement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-03

- Given the request arrived as a screenshot with no written goal
- When "/aa-pd-define-outcome" starts
- Then it writes the goal the screenshot implies
- And what the screenshot does not show is recorded as questions on the epic
- And no mock-up is produced

<a id="ldl:F-052:scenario:F-052-04"></a>

### F-052-04 · Scope is drawn in the same place

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-04

- When "/aa-pd-define-outcome" writes the epic
- Then the epic says what is out of scope
- And the assumptions the outcome rests on are listed on it

<a id="ldl:F-052:scenario:F-052-05"></a>

### F-052-05 · A duplicate or conflicting outcome is named before a new one is written

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-05

- Given an existing outcome on the roadmap covers the same measure
- When "/aa-pd-define-outcome" reads the roadmap
- Then it names the existing outcome and the conflict on the epic
- And it does not write a second outcome for the same measure without saying so

<a id="ldl:F-052:scenario:F-052-06"></a>

### F-052-06 · A significant product decision becomes a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-06

- Given choosing this outcome rejected an alternative
- When "/aa-pd-define-outcome" records the outcome
- Then a decision record is written, numbered next in the repository's sequence, and linked from the epic
- And the record is staged and presented, not committed

<a id="ldl:F-052:scenario:F-052-07"></a>

### F-052-07 · No ticket system in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-outcome.md#F-052-07

- Given no ticket system is in scope
- When "/aa-pd-define-outcome" runs
- Then the epic is produced locally
- And the report says so

## Relationships

<a id="ldl:F-052:relationship:O-15-F-052-01"></a>

### O-15-F-052-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-01](#ldl:F-052:scenario:F-052-01)

<a id="ldl:F-052:relationship:O-18-F-052-01"></a>

### O-18-F-052-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-01](#ldl:F-052:scenario:F-052-01)

<a id="ldl:F-052:relationship:O-15-F-052-02"></a>

### O-15-F-052-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-02](#ldl:F-052:scenario:F-052-02)

<a id="ldl:F-052:relationship:O-18-F-052-02"></a>

### O-18-F-052-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-02](#ldl:F-052:scenario:F-052-02)

<a id="ldl:F-052:relationship:O-15-F-052-03"></a>

### O-15-F-052-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-03](#ldl:F-052:scenario:F-052-03)

<a id="ldl:F-052:relationship:O-18-F-052-03"></a>

### O-18-F-052-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-03](#ldl:F-052:scenario:F-052-03)

<a id="ldl:F-052:relationship:O-15-F-052-04"></a>

### O-15-F-052-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-04](#ldl:F-052:scenario:F-052-04)

<a id="ldl:F-052:relationship:O-18-F-052-04"></a>

### O-18-F-052-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-04](#ldl:F-052:scenario:F-052-04)

<a id="ldl:F-052:relationship:O-15-F-052-05"></a>

### O-15-F-052-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-05](#ldl:F-052:scenario:F-052-05)

<a id="ldl:F-052:relationship:O-18-F-052-05"></a>

### O-18-F-052-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-05](#ldl:F-052:scenario:F-052-05)

<a id="ldl:F-052:relationship:O-15-F-052-06"></a>

### O-15-F-052-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-06](#ldl:F-052:scenario:F-052-06)

<a id="ldl:F-052:relationship:O-18-F-052-06"></a>

### O-18-F-052-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-06](#ldl:F-052:scenario:F-052-06)

<a id="ldl:F-052:relationship:O-15-F-052-07"></a>

### O-15-F-052-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-052#scenario/F-052-07](#ldl:F-052:scenario:F-052-07)

<a id="ldl:F-052:relationship:O-18-F-052-07"></a>

### O-18-F-052-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-052#scenario/F-052-07](#ldl:F-052:scenario:F-052-07)
