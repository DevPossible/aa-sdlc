<!-- Generated from ldl/requirements/ux-design/review-ux.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ux-review-ux uses the built software the way a user would · F-082

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `6c4cfcf51c5dc5029ad6af7591cb5f34d510b212d29ddf286233b23623bdd380`

## Feature

<a id="ldl:F-082:feature:F-082"></a>

### F-082

**Output path**  ux-design/review-ux.feature

**Tags**  @agent · @ux-design · @O-15

**Description**  Follow each scenario literally against the running feature, then wander as a user would,<br>record every finding with what was expected, what happened, and its severity, and route each<br>finding to Development as a defect or to Business Analysis as a requirement change.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket whose feature is running, with scenarios and a prototype

## Scenarios

<a id="ldl:F-082:scenario:F-082-01"></a>

### F-082-01 · The scenarios are checked against the prototype before reviewing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-01

- Given a scenario changed after the prototype was made
- When "/aa-ux-review-ux" starts
- Then it notes the changed scenario on the ticket
- And a difference between the prototype and the scenario is not recorded as a finding

<a id="ldl:F-082:scenario:F-082-02"></a>

### F-082-02 · The literal pass comes first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-02

- When "/aa-ux-review-ux" reviews a scenario
- Then it does exactly the Given, When, Then as written
- And it compares what happened with the Then and with the mockup that names the scenario
- And every difference is recorded as a finding

<a id="ldl:F-082:scenario:F-082-03"></a>

### F-082-03 · The wander comes second

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-03

- When "/aa-ux-review-ux" has completed the literal pass
- Then it uses the feature the way a user would, including the wrong order and an empty state
- And every surprise is recorded as a finding whether or not a scenario covers it

<a id="ldl:F-082:scenario:F-082-04"></a>

### F-082-04 · Every finding has the same shape

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-04

- When "/aa-ux-review-ux" records a finding
- Then the finding names the scenario or flow, what was expected, what happened, and the severity

<a id="ldl:F-082:scenario:F-082-05"></a>

### F-082-05 · A defect goes to Development

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-05

- Given the software does not do what a scenario says
- When "/aa-ux-review-ux" classifies the finding
- Then it is recorded as a defect
- And a ticket linked to this one is raised for Development

<a id="ldl:F-082:scenario:F-082-06"></a>

### F-082-06 · A wrong scenario goes to Business Analysis

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-06

- Given the software does what the scenario says but the interaction fails the user
- When "/aa-ux-review-ux" classifies the finding
- Then it is recorded as a requirement change
- And a question is raised on the ticket for the feature file to change first, then the mock-up

<a id="ldl:F-082:scenario:F-082-07"></a>

### F-082-07 · Behaviour shown only by the mock-up is a question

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-07

- Given the mock-up shows behaviour that no scenario states
- When "/aa-ux-review-ux" compares the software with the mock-up
- Then the behaviour is recorded as a question on the ticket, not as a defect

<a id="ldl:F-082:scenario:F-082-08"></a>

### F-082-08 · Findings above cosmetic become tickets

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-08

- Given a finding has a severity above cosmetic
- When "/aa-ux-review-ux" finishes
- Then the finding is a ticket in the configured ticket project linked to this one
- And cosmetic findings are listed on the knowledge base page

<a id="ldl:F-082:scenario:F-082-09"></a>

### F-082-09 · The findings are recorded on the ticket and the page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/review-ux.md#F-082-09

- When "/aa-ux-review-ux" finishes
- Then the usability findings are on the anchor ticket and the knowledge base page, linked both ways
- And the ticket records the tickets raised and what was not exercised

## Relationships

<a id="ldl:F-082:relationship:O-15-F-082-01"></a>

### O-15-F-082-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-01](#ldl:F-082:scenario:F-082-01)

<a id="ldl:F-082:relationship:O-15-F-082-02"></a>

### O-15-F-082-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-02](#ldl:F-082:scenario:F-082-02)

<a id="ldl:F-082:relationship:O-15-F-082-03"></a>

### O-15-F-082-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-03](#ldl:F-082:scenario:F-082-03)

<a id="ldl:F-082:relationship:O-15-F-082-04"></a>

### O-15-F-082-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-04](#ldl:F-082:scenario:F-082-04)

<a id="ldl:F-082:relationship:O-15-F-082-05"></a>

### O-15-F-082-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-05](#ldl:F-082:scenario:F-082-05)

<a id="ldl:F-082:relationship:O-15-F-082-06"></a>

### O-15-F-082-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-06](#ldl:F-082:scenario:F-082-06)

<a id="ldl:F-082:relationship:O-15-F-082-07"></a>

### O-15-F-082-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-07](#ldl:F-082:scenario:F-082-07)

<a id="ldl:F-082:relationship:O-15-F-082-08"></a>

### O-15-F-082-08

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-08](#ldl:F-082:scenario:F-082-08)

<a id="ldl:F-082:relationship:O-15-F-082-09"></a>

### O-15-F-082-09

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-082#scenario/F-082-09](#ldl:F-082:scenario:F-082-09)
