<!-- Generated from ldl/requirements/project-management/retrospective.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-pm-retrospective turns the record of a period into a few improvements with owners · F-056

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `0792f5a53fc3ce725d2c6a8bebb05c374b6bcd030bbf3320ad02474e7c4204cc`

## Feature

<a id="ldl:F-056:feature:F-056"></a>

### F-056

**Output path**  project-management/retrospective.feature

**Tags**  @agent · @project-management · @O-18 · @T-07 · @T-13

**Description**  Look at what actually happened in an iteration, release, or quarter, using the record rather<br>than recollection, and turn it into a small number of concrete improvements, each a decision<br>record and a ticket with an owner and a way to tell whether it worked.

**Background**

- Given a project bootstrapped with "aa init"
- And a completed iteration with ticket history and a previous retrospective in the knowledge base

## Scenarios

<a id="ldl:F-056:scenario:F-056-01"></a>

### F-056-01 · The last retrospective's changes are checked first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-01

- Given the previous retrospective raised improvement tickets
- When "/aa-pm-retrospective" starts
- Then the state of each of those tickets is read
- And any that was not done is recorded as the first finding

<a id="ldl:F-056:scenario:F-056-02"></a>

### F-056-02 · The numbers come before the opinions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-02

- When "/aa-pm-retrospective" measures the period
- Then cycle times, carry-over, reopened tickets, and blockers are computed from the ticket history with a tool
- And the report states what the data shows before what people felt
- And the two are kept distinct

<a id="ldl:F-056:scenario:F-056-03"></a>

### F-056-03 · Input from people is recorded as what people felt

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-03

- Given the user provides input from the people involved
- When "/aa-pm-retrospective" records it
- Then it appears after the numbers, marked as what people felt
- And a disagreement between the data and the input is recorded as a finding

<a id="ldl:F-056:scenario:F-056-04"></a>

### F-056-04 · Three to keep and three to change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-04

- When "/aa-pm-retrospective" draws conclusions
- Then the report names the top three things to keep and the top three to change
- And each names the evidence that put it on the list
- And no more than three changes become actions

<a id="ldl:F-056:scenario:F-056-05"></a>

### F-056-05 · Each change is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-05

- When "/aa-pm-retrospective" records a change
- Then a decision record is written, numbered next in the repository's sequence and dated
- And it states the context, the options considered, the decision, and its consequences
- And it is linked from the anchor ticket

<a id="ldl:F-056:scenario:F-056-06"></a>

### F-056-06 · Each change is a ticket with an owner and a measure

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-06

- When "/aa-pm-retrospective" raises the improvement backlog
- Then every change is a ticket in the configured ticket project with an owner
- And each ticket says how the next retrospective will tell whether it worked

<a id="ldl:F-056:scenario:F-056-07"></a>

### F-056-07 · Records in the repository are staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/retrospective.md#F-056-07

- Given the project keeps decision records in the documents folder
- When "/aa-pm-retrospective" finishes
- Then the new records are staged and presented with a Conventional Commit message
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-056:relationship:O-18-F-056-01"></a>

### O-18-F-056-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-01](#ldl:F-056:scenario:F-056-01)

<a id="ldl:F-056:relationship:O-18-F-056-02"></a>

### O-18-F-056-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-02](#ldl:F-056:scenario:F-056-02)

<a id="ldl:F-056:relationship:O-18-F-056-03"></a>

### O-18-F-056-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-03](#ldl:F-056:scenario:F-056-03)

<a id="ldl:F-056:relationship:O-18-F-056-04"></a>

### O-18-F-056-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-04](#ldl:F-056:scenario:F-056-04)

<a id="ldl:F-056:relationship:O-18-F-056-05"></a>

### O-18-F-056-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-05](#ldl:F-056:scenario:F-056-05)

<a id="ldl:F-056:relationship:O-18-F-056-06"></a>

### O-18-F-056-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-06](#ldl:F-056:scenario:F-056-06)

<a id="ldl:F-056:relationship:O-18-F-056-07"></a>

### O-18-F-056-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-056#scenario/F-056-07](#ldl:F-056:scenario:F-056-07)
