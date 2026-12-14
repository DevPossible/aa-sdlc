<!-- Generated from ldl/requirements/refinement/refine-ticket.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-rf-refine-ticket brings one ticket to the definition of ready · F-059

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `78daf78ec2875d8145833393fc57d485a30ebbc1167f25cb229236331d876e61`

## Feature

<a id="ldl:F-059:feature:F-059"></a>

### F-059

**Output path**  refinement/refine-ticket.feature

**Tags**  @agent · @refinement · @O-10 · @O-13 · @T-12

**Description**  Scenarios linked and complete, acceptance criteria checkable, size grounded in implementation<br>thinking, dependencies clear, questions answered or owned, and the repository revision<br>recorded so the step that picks the ticket up can see what moved.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with draft scenarios and open questions

## Scenarios

<a id="ldl:F-059:scenario:F-059-01"></a>

### F-059-01 · Scenarios are read before the description

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-01

- When "/aa-rf-refine-ticket" starts
- Then it reads the linked scenarios first
- And the acceptance criteria it records are the scenarios, not a restatement

<a id="ldl:F-059:scenario:F-059-02"></a>

### F-059-02 · A gap becomes a question, not a guess

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-02

- Given a scenario the ticket needs does not exist
- When "/aa-rf-refine-ticket" notices
- Then a question is added to the ticket for Business Analysis
- And no scenario is invented

<a id="ldl:F-059:scenario:F-059-03"></a>

### F-059-03 · A scope-changing question blocks readiness

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-03

- Given an open question would change the scope of the ticket
- When "/aa-rf-refine-ticket" assesses readiness
- Then the ticket is reported as not ready however small it looks

<a id="ldl:F-059:scenario:F-059-04"></a>

### F-059-04 · The size is grounded in thinking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-04

- When "/aa-rf-refine-ticket" sizes the ticket
- Then the ticket first records what changes, what is unknown, and what could go wrong
- And the size cites that reasoning
- And a number requested before the thinking exists is given as a labelled range and not recorded

<a id="ldl:F-059:scenario:F-059-05"></a>

### F-059-05 · The revision is recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-05

- When "/aa-rf-refine-ticket" marks the ticket ready
- Then the ticket records the repository revision its scenarios were checked against

<a id="ldl:F-059:scenario:F-059-06"></a>

### F-059-06 · Not ready is said plainly

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/refine-ticket.md#F-059-06

- Given one item of the definition of ready is not met
- When "/aa-rf-refine-ticket" finishes
- Then the ticket says which item is unmet and whether it proceeds anyway

## Relationships

<a id="ldl:F-059:relationship:O-10-F-059-01"></a>

### O-10-F-059-01

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-01](#ldl:F-059:scenario:F-059-01)

<a id="ldl:F-059:relationship:O-13-F-059-01"></a>

### O-13-F-059-01

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-01](#ldl:F-059:scenario:F-059-01)

<a id="ldl:F-059:relationship:O-10-F-059-02"></a>

### O-10-F-059-02

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-02](#ldl:F-059:scenario:F-059-02)

<a id="ldl:F-059:relationship:O-13-F-059-02"></a>

### O-13-F-059-02

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-02](#ldl:F-059:scenario:F-059-02)

<a id="ldl:F-059:relationship:O-10-F-059-03"></a>

### O-10-F-059-03

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-03](#ldl:F-059:scenario:F-059-03)

<a id="ldl:F-059:relationship:O-13-F-059-03"></a>

### O-13-F-059-03

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-03](#ldl:F-059:scenario:F-059-03)

<a id="ldl:F-059:relationship:O-10-F-059-04"></a>

### O-10-F-059-04

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-04](#ldl:F-059:scenario:F-059-04)

<a id="ldl:F-059:relationship:O-13-F-059-04"></a>

### O-13-F-059-04

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-04](#ldl:F-059:scenario:F-059-04)

<a id="ldl:F-059:relationship:O-10-F-059-05"></a>

### O-10-F-059-05

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-05](#ldl:F-059:scenario:F-059-05)

<a id="ldl:F-059:relationship:O-13-F-059-05"></a>

### O-13-F-059-05

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-05](#ldl:F-059:scenario:F-059-05)

<a id="ldl:F-059:relationship:O-10-F-059-06"></a>

### O-10-F-059-06

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-059#scenario/F-059-06](#ldl:F-059:scenario:F-059-06)

<a id="ldl:F-059:relationship:O-13-F-059-06"></a>

### O-13-F-059-06

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-059#scenario/F-059-06](#ldl:F-059:scenario:F-059-06)
