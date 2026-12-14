<!-- Generated from ldl/requirements/business-analysis/refine-requirements.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ba-refine-requirements turns draft scenarios into testable ones · F-004

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `9bb0009aeb642e10c70905aaa700bc271efeb2a98f5ab8fb92067077a2dae7fd`

## Feature

<a id="ldl:F-004:feature:F-004"></a>

### F-004

**Output path**  business-analysis/refine-requirements.feature

**Tags**  @agent · @business-analysis · @O-01 · @O-15

**Description**  Close the gaps in the Draft scenarios: apply stakeholder answers to the feature page first,<br>split scenarios that describe two outcomes, make every step observable, approve what the<br>stakeholder confirms and tag it with its ticket, pull the Approved scenarios into the<br>repository, and record the technical constraints the scenarios must live within.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with draft scenarios, a question log, and answers from stakeholders

## Scenarios

<a id="ldl:F-004:scenario:F-004-01"></a>

### F-004-01 · An answer changes the feature page first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-01

- Given a question in the log has been answered
- When "/aa-ba-refine-requirements" applies the answer
- Then the scenario on its feature page is changed first
- And the ticket's acceptance criteria follow from the page
- And the ticket is not edited before the page
- And no feature file is edited

<a id="ldl:F-004:scenario:F-004-02"></a>

### F-004-02 · Two outcomes become two scenarios

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-02

- Given a scenario's Then describes two outcomes that could fail independently
- When "/aa-ba-refine-requirements" refines it
- Then it is split into two scenarios, one behaviour each

<a id="ldl:F-004:scenario:F-004-03"></a>

### F-004-03 · Every step is observable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-03

- Given a scenario says the feature "should work correctly"
- When "/aa-ba-refine-requirements" refines it
- Then the step is replaced with concrete Given, When, Then steps a test could observe
- And a step that cannot be made observable is recorded as a question on the ticket

<a id="ldl:F-004:scenario:F-004-04"></a>

### F-004-04 · Every scenario is linked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-04

- When "/aa-ba-refine-requirements" finishes a feature page
- Then every Approved scenario is tagged with its ticket
- And the ticket links to the feature page and the ids of its scenarios

<a id="ldl:F-004:scenario:F-004-05"></a>

### F-004-05 · An unanswered question stays open with an owner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-05

- Given a question in the log has no answer
- When "/aa-ba-refine-requirements" finishes
- Then the question remains on the ticket as an open question with an owner
- And no scenario is invented to close it

<a id="ldl:F-004:scenario:F-004-06"></a>

### F-004-06 · A mock-up offered as an answer is evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-06

- Given a stakeholder answered a question with a mock-up
- When "/aa-ba-refine-requirements" applies it
- Then it writes the scenario the mock-up implies
- And what the mock-up does not show is logged as a question

<a id="ldl:F-004:scenario:F-004-07"></a>

### F-004-07 · The technical constraints are recorded with their sources

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-07

- Given Technical Analysis and Security have stated constraints
- When "/aa-ba-refine-requirements" records them
- Then a technical constraints document in the knowledge base lists each constraint with its source
- And the document is linked from the epic
- And a constraint that contradicts a scenario is a question on the ticket

<a id="ldl:F-004:scenario:F-004-08"></a>

### F-004-08 · The changes are staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-08

- When "/aa-ba-refine-requirements" finishes
- Then the pulled feature files, and the changed pages where they are in the documents folder, are staged with a Conventional Commit message
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-004:scenario:F-004-09"></a>

### F-004-09 · Only what the stakeholder confirmed is Approved and pulled

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/refine-requirements.md#F-004-09

**Tags**  @G-19 · @G-54

- Given a feature page with one scenario the stakeholder confirmed and one still in question
- When "/aa-ba-refine-requirements" finishes the page
- Then the confirmed scenario is Approved and tagged with its ticket
- And the scenario still in question stays Draft
- And the page is pulled, so only the Approved scenario reaches the features folder

## Relationships

<a id="ldl:F-004:relationship:O-01-F-004-01"></a>

### O-01-F-004-01

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-01](#ldl:F-004:scenario:F-004-01)

<a id="ldl:F-004:relationship:O-15-F-004-01"></a>

### O-15-F-004-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-01](#ldl:F-004:scenario:F-004-01)

<a id="ldl:F-004:relationship:O-01-F-004-02"></a>

### O-01-F-004-02

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-02](#ldl:F-004:scenario:F-004-02)

<a id="ldl:F-004:relationship:O-15-F-004-02"></a>

### O-15-F-004-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-02](#ldl:F-004:scenario:F-004-02)

<a id="ldl:F-004:relationship:O-01-F-004-03"></a>

### O-01-F-004-03

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-03](#ldl:F-004:scenario:F-004-03)

<a id="ldl:F-004:relationship:O-15-F-004-03"></a>

### O-15-F-004-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-03](#ldl:F-004:scenario:F-004-03)

<a id="ldl:F-004:relationship:O-01-F-004-04"></a>

### O-01-F-004-04

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-04](#ldl:F-004:scenario:F-004-04)

<a id="ldl:F-004:relationship:O-15-F-004-04"></a>

### O-15-F-004-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-04](#ldl:F-004:scenario:F-004-04)

<a id="ldl:F-004:relationship:O-01-F-004-05"></a>

### O-01-F-004-05

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-05](#ldl:F-004:scenario:F-004-05)

<a id="ldl:F-004:relationship:O-15-F-004-05"></a>

### O-15-F-004-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-05](#ldl:F-004:scenario:F-004-05)

<a id="ldl:F-004:relationship:O-01-F-004-06"></a>

### O-01-F-004-06

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-06](#ldl:F-004:scenario:F-004-06)

<a id="ldl:F-004:relationship:O-15-F-004-06"></a>

### O-15-F-004-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-06](#ldl:F-004:scenario:F-004-06)

<a id="ldl:F-004:relationship:O-01-F-004-07"></a>

### O-01-F-004-07

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-07](#ldl:F-004:scenario:F-004-07)

<a id="ldl:F-004:relationship:O-15-F-004-07"></a>

### O-15-F-004-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-07](#ldl:F-004:scenario:F-004-07)

<a id="ldl:F-004:relationship:O-01-F-004-08"></a>

### O-01-F-004-08

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-08](#ldl:F-004:scenario:F-004-08)

<a id="ldl:F-004:relationship:O-15-F-004-08"></a>

### O-15-F-004-08

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-08](#ldl:F-004:scenario:F-004-08)

<a id="ldl:F-004:relationship:O-01-F-004-09"></a>

### O-01-F-004-09

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-004#scenario/F-004-09](#ldl:F-004:scenario:F-004-09)

<a id="ldl:F-004:relationship:O-15-F-004-09"></a>

### O-15-F-004-09

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-004#scenario/F-004-09](#ldl:F-004:scenario:F-004-09)
