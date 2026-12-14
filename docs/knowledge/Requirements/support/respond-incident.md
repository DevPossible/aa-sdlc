<!-- Generated from ldl/requirements/support/respond-incident.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-sup-respond-incident contains an incident and keeps the record as it happens · F-071

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `7926798b9116e9c2bd10d6fc18e90d20cc9ac7acb1d93350779bc99d3fb568fe`

## Feature

<a id="ldl:F-071:feature:F-071"></a>

### F-071

**Output path**  support/respond-incident.feature

**Tags**  @agent · @support · @O-19 · @T-06 · @T-07

**Description**  Coordinate an active incident: keep a timeline on the incident ticket, contain the impact<br>before diagnosing it, communicate at a stated cadence, and close the incident only when<br>restoration is verified with evidence and a post-incident review is scheduled.

**Background**

- Given a project bootstrapped with "aa init"
- And an incident ticket with a severity and a current impact

## Scenarios

<a id="ldl:F-071:scenario:F-071-01"></a>

### F-071-01 · The timeline is written as it happens

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-01

- When "/aa-sup-respond-incident" takes an action or makes an observation
- Then it is recorded on the incident ticket with a timestamp at the time it happens
- And nothing is added to the timeline from memory afterwards

<a id="ldl:F-071:scenario:F-071-02"></a>

### F-071-02 · Containment comes before diagnosis

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-02

- Given a rollback option exists for the last release
- When "/aa-sup-respond-incident" begins
- Then containment such as rollback, turning the feature off, or scaling is chosen before the cause is sought

<a id="ldl:F-071:scenario:F-071-03"></a>

### F-071-03 · Irreversible actions wait for the user

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-03

- Given the user has not granted rollback in advance
- When "/aa-sup-respond-incident" decides to roll back
- Then it stops and asks before doing so
- And the ask and the answer are recorded on the timeline

<a id="ldl:F-071:scenario:F-071-04"></a>

### F-071-04 · Status goes out at a stated cadence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-04

- When "/aa-sup-respond-incident" confirms the incident
- Then a status is sent saying what is known, what is not, what is being done, and who is affected
- And it says when the next status will come
- And each communication is recorded on the ticket with its audience

<a id="ldl:F-071:scenario:F-071-05"></a>

### F-071-05 · Every change made during the incident names the incident

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-05

- Given a fix is made while the incident is open
- When the change is prepared
- Then the branch, the commit message footer, and the merge request name the incident ticket

<a id="ldl:F-071:scenario:F-071-06"></a>

### F-071-06 · Restoration is verified with evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-06

- When "/aa-sup-respond-incident" declares service restored
- Then the dashboards, the cleared alerts, and where possible the broken scenario passing are quoted on the ticket
- And the time to restore is computed from the timeline with a tool

<a id="ldl:F-071:scenario:F-071-07"></a>

### F-071-07 · Closing the incident schedules the review

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/respond-incident.md#F-071-07

- When "/aa-sup-respond-incident" closes the incident
- Then the ticket records the mitigation with links to any rollback or change
- And a post-incident review is scheduled and linked from the incident
- And any change staged during the incident is presented, not committed

## Relationships

<a id="ldl:F-071:relationship:O-19-F-071-01"></a>

### O-19-F-071-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-01](#ldl:F-071:scenario:F-071-01)

<a id="ldl:F-071:relationship:O-19-F-071-02"></a>

### O-19-F-071-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-02](#ldl:F-071:scenario:F-071-02)

<a id="ldl:F-071:relationship:O-19-F-071-03"></a>

### O-19-F-071-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-03](#ldl:F-071:scenario:F-071-03)

<a id="ldl:F-071:relationship:O-19-F-071-04"></a>

### O-19-F-071-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-04](#ldl:F-071:scenario:F-071-04)

<a id="ldl:F-071:relationship:O-19-F-071-05"></a>

### O-19-F-071-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-05](#ldl:F-071:scenario:F-071-05)

<a id="ldl:F-071:relationship:O-19-F-071-06"></a>

### O-19-F-071-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-06](#ldl:F-071:scenario:F-071-06)

<a id="ldl:F-071:relationship:O-19-F-071-07"></a>

### O-19-F-071-07

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-071#scenario/F-071-07](#ldl:F-071:scenario:F-071-07)
