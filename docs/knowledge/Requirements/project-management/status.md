<!-- Generated from ldl/requirements/project-management/status.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pm-status reports status from the record, not from memory · F-057

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f885bd46b0ae2bcece280e93c769b1d87a03cb0644dd2d1c647ffbcf8612747c`

## Feature

<a id="ldl:F-057:feature:F-057"></a>

### F-057

**Output path**  project-management/status.feature

**Tags**  @agent · @project-management · @O-03 · @T-04 · @T-07

**Description**  Produce a status report for an iteration, epic, or release from the ticket system and source<br>control: done, in progress, blocked, at risk, and why. Every claim traces to a ticket or a<br>merge request, blockers come first, and what could not be seen is said.

**Background**

- Given a project bootstrapped with "aa init"
- And an iteration in the ticket system with committed tickets and branches referencing them

## Scenarios

<a id="ldl:F-057:scenario:F-057-01"></a>

### F-057-01 · Counts come from a tool and are quoted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-01

- When "/aa-pm-status" reports on the iteration
- Then the tickets in scope are counted by state with a tool
- And the report quotes the counts, such as how many of the committed tickets are done, in review, and blocked
- And no state is described with a word like "most"

<a id="ldl:F-057:scenario:F-057-02"></a>

### F-057-02 · Every claim traces to a ticket or a merge request

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-02

- When "/aa-pm-status" produces the report
- Then each item in the report links to the ticket or merge request that evidences it

<a id="ldl:F-057:scenario:F-057-03"></a>

### F-057-03 · Source control can contradict the ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-03

- Given a ticket marked done whose branch is not merged
- When "/aa-pm-status" reads source control for the scope
- Then the ticket is reported as at risk
- And the report names the unmerged branch as the reason

<a id="ldl:F-057:scenario:F-057-04"></a>

### F-057-04 · Blocked items come first and name an owner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-04

- Given two tickets are blocked
- When "/aa-pm-status" assembles the report
- Then the blocked and at-risk items appear before the finished ones
- And each names its blocker and who owns unblocking it

<a id="ldl:F-057:scenario:F-057-05"></a>

### F-057-05 · The report says what changed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-05

- Given a previous status report exists
- When "/aa-pm-status" produces the new report
- Then it lists the items that changed state, the blockers raised or cleared, and the scope added or removed since the previous report

<a id="ldl:F-057:scenario:F-057-06"></a>

### F-057-06 · An unreachable system is reported, not omitted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-06

- Given source control cannot be reached
- When "/aa-pm-status" produces the report
- Then the report says source control was unreachable and what it would have covered

<a id="ldl:F-057:scenario:F-057-07"></a>

### F-057-07 · The report is returned and posted only if asked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/project-management/status.md#F-057-07

- When "/aa-pm-status" finishes
- Then the report is returned to the user
- And it is posted to the knowledge base or the iteration ticket only when the user asked for that

## Relationships

<a id="ldl:F-057:relationship:O-03-F-057-01"></a>

### O-03-F-057-01

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-01](#ldl:F-057:scenario:F-057-01)

<a id="ldl:F-057:relationship:O-03-F-057-02"></a>

### O-03-F-057-02

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-02](#ldl:F-057:scenario:F-057-02)

<a id="ldl:F-057:relationship:O-03-F-057-03"></a>

### O-03-F-057-03

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-03](#ldl:F-057:scenario:F-057-03)

<a id="ldl:F-057:relationship:O-03-F-057-04"></a>

### O-03-F-057-04

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-04](#ldl:F-057:scenario:F-057-04)

<a id="ldl:F-057:relationship:O-03-F-057-05"></a>

### O-03-F-057-05

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-05](#ldl:F-057:scenario:F-057-05)

<a id="ldl:F-057:relationship:O-03-F-057-06"></a>

### O-03-F-057-06

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-06](#ldl:F-057:scenario:F-057-06)

<a id="ldl:F-057:relationship:O-03-F-057-07"></a>

### O-03-F-057-07

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-057#scenario/F-057-07](#ldl:F-057:scenario:F-057-07)
