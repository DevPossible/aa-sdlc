<!-- Generated from ldl/requirements/support/postmortem.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-sup-postmortem finds contributing causes from the timeline and raises the tickets that prevent recurrence · F-070

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d834fd8cd3c391b24444f117c3053ca8c777f2aae330dd16138b49bf69fefadd`

## Feature

<a id="ldl:F-070:feature:F-070"></a>

### F-070

**Output path**  support/postmortem.feature

**Tags**  @agent · @support · @O-18 · @T-07

**Description**  After an incident is closed, review what happened using the timeline and the evidence, find<br>the contributing causes without blame, record each action as a decision record, and raise the<br>tickets that will prevent recurrence or shorten the next response.

**Background**

- Given a project bootstrapped with "aa init"
- And a closed incident ticket with a timeline and a mitigation record

## Scenarios

<a id="ldl:F-070:scenario:F-070-01"></a>

### F-070-01 · Times are computed from the timeline, not estimated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-01

- When "/aa-sup-postmortem" states the times
- Then time to detect, time to respond, time to restore, and the duration of impact are computed with a tool
- And each quotes the timeline timestamps it was calculated from

<a id="ldl:F-070:scenario:F-070-02"></a>

### F-070-02 · A gap in the timeline is said, not filled

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-02

- Given the timeline has no timestamp for when the incident was detected
- When "/aa-sup-postmortem" states the times
- Then the review says the time to detect could not be computed
- And no timeline entry is reconstructed

<a id="ldl:F-070:scenario:F-070-03"></a>

### F-070-03 · Each decision is asked what made it reasonable at the time

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-03

- When "/aa-sup-postmortem" walks the timeline
- Then for each decision the review records what was known then and what was not

<a id="ldl:F-070:scenario:F-070-04"></a>

### F-070-04 · Causes name systems and decisions, not people

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-04

- When "/aa-sup-postmortem" lists the contributing causes
- Then each cause names a system, a change, or a decision
- And no cause names a person
- And each cause cites the timeline entry or change that evidences it

<a id="ldl:F-070:scenario:F-070-05"></a>

### F-070-05 · One action that removes the cause is preferred

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-05

- Given a cause could be removed or surrounded by checks
- When "/aa-sup-postmortem" chooses the actions
- Then the action that removes the cause is preferred
- And each choice is a decision record with its options and consequences, linked from the incident

<a id="ldl:F-070:scenario:F-070-06"></a>

### F-070-06 · Every action is a ticket with an owner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-06

- When "/aa-sup-postmortem" raises the prevention tickets
- Then every action item is a ticket in the configured ticket project with an owner
- And the review links to each ticket

<a id="ldl:F-070:scenario:F-070-07"></a>

### F-070-07 · The review is in the knowledge base and linked from the incident

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/postmortem.md#F-070-07

- When "/aa-sup-postmortem" finishes
- Then the post-incident review is in the knowledge base
- And the incident ticket links to it
- And any decision records kept in the documents folder are staged and presented, not committed

## Relationships

<a id="ldl:F-070:relationship:O-18-F-070-01"></a>

### O-18-F-070-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-01](#ldl:F-070:scenario:F-070-01)

<a id="ldl:F-070:relationship:O-18-F-070-02"></a>

### O-18-F-070-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-02](#ldl:F-070:scenario:F-070-02)

<a id="ldl:F-070:relationship:O-18-F-070-03"></a>

### O-18-F-070-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-03](#ldl:F-070:scenario:F-070-03)

<a id="ldl:F-070:relationship:O-18-F-070-04"></a>

### O-18-F-070-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-04](#ldl:F-070:scenario:F-070-04)

<a id="ldl:F-070:relationship:O-18-F-070-05"></a>

### O-18-F-070-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-05](#ldl:F-070:scenario:F-070-05)

<a id="ldl:F-070:relationship:O-18-F-070-06"></a>

### O-18-F-070-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-06](#ldl:F-070:scenario:F-070-06)

<a id="ldl:F-070:relationship:O-18-F-070-07"></a>

### O-18-F-070-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-070#scenario/F-070-07](#ldl:F-070:scenario:F-070-07)
