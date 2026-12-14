<!-- Generated from ldl/requirements/project-management/plan-iteration.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pm-plan-iteration commits ready tickets to an iteration against computed capacity · F-055

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `4080b72e4193480ad22c8a4ba1dbec767bbc22ca2d36c032d249aeea07f1e6f7`

## Feature

<a id="ldl:F-055:feature:F-055"></a>

### F-055

**Output path**  project-management/plan-iteration.feature

**Tags**  @agent · @project-management · @O-10 · @T-06 · @T-13

**Description**  Commit a set of ready tickets to an iteration against known capacity, in priority order, and<br>record the commitment and the risks in the ticket system. Capacity is computed from what was<br>actually completed, and the commitment is a proposal until the people doing the work agree.

**Background**

- Given a project bootstrapped with "aa init"
- And an ordered backlog in the ticket system with some tickets marked ready

## Scenarios

<a id="ldl:F-055:scenario:F-055-01"></a>

### F-055-01 · Capacity is computed from recent completions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-01

- When "/aa-pm-plan-iteration" determines capacity
- Then the completed size of recent iterations is read from the ticket system
- And the capacity is calculated with a tool and quoted with the iterations it came from
- And a capacity figure the user supplies is recorded beside the computed one as an assumption

<a id="ldl:F-055:scenario:F-055-02"></a>

### F-055-02 · The iteration is filled in priority order and stops at capacity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-02

- When "/aa-pm-plan-iteration" selects tickets
- Then tickets are added from the top of the ordered backlog with a running total computed with a tool
- And selection stops when the next ticket would exceed capacity
- And a lower ticket is not pulled over a higher one because it is smaller unless the higher one is blocked

<a id="ldl:F-055:scenario:F-055-03"></a>

### F-055-03 · A ticket without grounded sizing is not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-03

- Given a ready ticket whose size does not cite implementation thinking
- When "/aa-pm-plan-iteration" considers it
- Then the ticket is not committed
- And the ticket records that it needs refinement before it can be committed

<a id="ldl:F-055:scenario:F-055-04"></a>

### F-055-04 · A dependency on an uncommitted ticket is resolved, not ignored

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-04

- Given a candidate ticket depends on a ticket that is not in the iteration
- When "/aa-pm-plan-iteration" selects tickets
- Then both tickets are committed or neither is
- And the iteration records which was chosen and why

<a id="ldl:F-055:scenario:F-055-05"></a>

### F-055-05 · Risks and assumptions are recorded on the iteration

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-05

- When "/aa-pm-plan-iteration" writes the plan
- Then the iteration records the capacity figures and their source
- And the iteration records carry-over with its reasons, blocked items, and any agreed overage

<a id="ldl:F-055:scenario:F-055-06"></a>

### F-055-06 · The commitment is proposed, not imposed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-06

- When "/aa-pm-plan-iteration" has a candidate plan
- Then the committed list, the total against capacity, and the risks are presented
- And no tickets are moved into the iteration until the people doing the work agree

<a id="ldl:F-055:scenario:F-055-07"></a>

### F-055-07 · Without a ticket system the plan is produced locally

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/plan-iteration.md#F-055-07

- Given no ticket system is in scope
- When "/aa-pm-plan-iteration" runs
- Then the plan is written locally and the report says so
- And the local plan is staged and presented, not committed

## Relationships

<a id="ldl:F-055:relationship:O-10-F-055-01"></a>

### O-10-F-055-01

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-01](#ldl:F-055:scenario:F-055-01)

<a id="ldl:F-055:relationship:O-10-F-055-02"></a>

### O-10-F-055-02

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-02](#ldl:F-055:scenario:F-055-02)

<a id="ldl:F-055:relationship:O-10-F-055-03"></a>

### O-10-F-055-03

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-03](#ldl:F-055:scenario:F-055-03)

<a id="ldl:F-055:relationship:O-10-F-055-04"></a>

### O-10-F-055-04

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-04](#ldl:F-055:scenario:F-055-04)

<a id="ldl:F-055:relationship:O-10-F-055-05"></a>

### O-10-F-055-05

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-05](#ldl:F-055:scenario:F-055-05)

<a id="ldl:F-055:relationship:O-10-F-055-06"></a>

### O-10-F-055-06

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-06](#ldl:F-055:scenario:F-055-06)

<a id="ldl:F-055:relationship:O-10-F-055-07"></a>

### O-10-F-055-07

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-055#scenario/F-055-07](#ldl:F-055:scenario:F-055-07)
