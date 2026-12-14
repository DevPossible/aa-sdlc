<!-- Generated from ldl/requirements/support/triage.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-sup-triage turns an incoming report into a ticket that can be acted on · F-072

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `00cd6284ae42c8d07c9ace6d4ebd2b22181ae887457aeb38543bdf927a8a61e1`

## Feature

<a id="ldl:F-072:feature:F-072"></a>

### F-072

**Output path**  support/triage.feature

**Tags**  @agent · @support · @O-09 · @T-04 · @T-13

**Description**  Take an incoming incident, defect report, or request and turn it into a ticket with the right<br>type, severity, priority, and owner, or link it to the existing ticket it duplicates. Severity<br>is impact, priority is order, and a report without enough to act on goes back with questions.

**Background**

- Given a project bootstrapped with "aa init"
- And an incoming report from the channel the project uses

## Scenarios

<a id="ldl:F-072:scenario:F-072-01"></a>

### F-072-01 · Duplicates are found by symptom and linked, not created

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-01

- Given an open ticket describes the same behaviour under a different title
- When "/aa-sup-triage" searches existing tickets
- Then the search uses the symptom, environment, and error text rather than the reporter's title
- And the report is linked to the existing ticket
- And no second ticket is created

<a id="ldl:F-072:scenario:F-072-02"></a>

### F-072-02 · A report without enough to act on goes back with exact questions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-02

- Given the report has no steps to reproduce
- When "/aa-sup-triage" checks it
- Then the ticket records precisely what is missing as questions for the reporter
- And the ticket is not marked triaged while a question that blocks reproduction is open

<a id="ldl:F-072:scenario:F-072-03"></a>

### F-072-03 · Severity is set from impact, per the project's definitions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-03

- Given the reporter insists the issue is critical
- When "/aa-sup-triage" sets severity
- Then the severity follows the project's definitions and the evidence of impact
- And the evidence is written on the ticket beside the severity
- And an unverified impact is recorded as an assumption

<a id="ldl:F-072:scenario:F-072-04"></a>

### F-072-04 · Priority is order, not severity restated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-04

- When "/aa-sup-triage" sets priority
- Then the priority is set relative to the other open tickets
- And the ticket says in one sentence why

<a id="ldl:F-072:scenario:F-072-05"></a>

### F-072-05 · The triaged ticket has a type, severity, priority, and owner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-05

- When "/aa-sup-triage" finishes
- Then the ticket has a type, severity, priority, and owner per the project's definitions
- And it has environment, steps, expected, actual, and impact
- And it links to the scenario it violates where one exists

<a id="ldl:F-072:scenario:F-072-06"></a>

### F-072-06 · A report belonging to another project stays linked from this one

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-06

- Given the report concerns a ticket in a different ticket project
- When "/aa-sup-triage" anchors the work
- Then a ticket is created or used in the repository's configured ticket project
- And the two tickets are linked

<a id="ldl:F-072:scenario:F-072-07"></a>

### F-072-07 · Without a ticket system the triage record is produced locally

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/support/triage.md#F-072-07

- Given no ticket system is in scope
- When "/aa-sup-triage" runs
- Then the triaged record is written locally and the report says so
- And it is staged and presented, not committed

## Relationships

<a id="ldl:F-072:relationship:O-09-F-072-01"></a>

### O-09-F-072-01

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-01](#ldl:F-072:scenario:F-072-01)

<a id="ldl:F-072:relationship:O-09-F-072-02"></a>

### O-09-F-072-02

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-02](#ldl:F-072:scenario:F-072-02)

<a id="ldl:F-072:relationship:O-09-F-072-03"></a>

### O-09-F-072-03

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-03](#ldl:F-072:scenario:F-072-03)

<a id="ldl:F-072:relationship:O-09-F-072-04"></a>

### O-09-F-072-04

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-04](#ldl:F-072:scenario:F-072-04)

<a id="ldl:F-072:relationship:O-09-F-072-05"></a>

### O-09-F-072-05

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-05](#ldl:F-072:scenario:F-072-05)

<a id="ldl:F-072:relationship:O-09-F-072-06"></a>

### O-09-F-072-06

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-06](#ldl:F-072:scenario:F-072-06)

<a id="ldl:F-072:relationship:O-09-F-072-07"></a>

### O-09-F-072-07

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-072#scenario/F-072-07](#ldl:F-072:scenario:F-072-07)
