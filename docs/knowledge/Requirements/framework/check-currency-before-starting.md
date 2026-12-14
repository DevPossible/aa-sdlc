<!-- Generated from ldl/requirements/framework/check-currency-before-starting.requirements.ton by scripts/Sync-Ldl.ps1 -->

# A refined ticket is checked against the repository before work starts · F-019

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f31b59e5759a0b67d23d683ad908265e4b63283a617340ecda85e6c05664a290`

## Feature

<a id="ldl:F-019:feature:F-019"></a>

### F-019

**Output path**  framework/check-currency-before-starting.feature

**Tags**  @framework · @agent · @O-13 · @T-12 · @T-03

**Description**  Refinement has a shelf life. A ticket records the repository revision and the feature page<br>versions its scenarios and plan were checked against. The step that picks it up compares that revision with the repository<br>as it is now, records whether the requirement and the plan still hold, and sends any<br>conflict back to refinement rather than building on it. The framework does not gate; the<br>step performs the check as its first act.

**Background**

- Given a project bootstrapped with "aa init"
- And a ready ticket with linked scenarios and a confirmed implementation plan

## Scenarios

<a id="ldl:F-019:scenario:F-019-01"></a>

### F-019-01 · Refinement and planning record the revision

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-01

**Tags**  @G-31

- When "/aa-rf-refine-ticket" marks the ticket ready
- Then the ticket records the repository revision and the page versions its scenarios were checked against
- When "/aa-ip-plan-implementation" confirms the plan
- Then the ticket records the repository revision the plan was written against

<a id="ldl:F-019:scenario:F-019-02"></a>

### F-019-02 · Nothing the ticket touches has changed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-02

**Tags**  @G-32

- Given no commit since the recorded revision touches the linked feature files or the files the plan names
- And no linked feature page has moved on from the version the ticket records
- When "/aa-dev-implement" starts the ticket
- Then the check is recorded on the ticket as current, naming the revisions compared
- And work proceeds from the plan

<a id="ldl:F-019:scenario:F-019-03"></a>

### F-019-03 · A linked scenario changed since refinement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-03

**Tags**  @G-32 · @G-54

- Given a commit since the recorded revision, or a page version since the one the ticket records, changed a scenario the ticket links
- When "/aa-dev-implement" starts the ticket
- Then the check lists the changed scenario and the commit or page version that changed it
- And a question is added to the ticket asking whether the requirement still holds
- And the ticket is handed back to refinement
- And no code is written for it until the question is answered

<a id="ldl:F-019:scenario:F-019-04"></a>

### F-019-04 · The code the plan names has moved

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-04

**Tags**  @G-32

- Given a commit since the recorded revision removed or reshaped a file the plan names
- When "/aa-dev-implement" starts the ticket
- Then the check lists the file and what changed
- And the plan is marked as needing revision on the ticket
- And "/aa-ip-plan-implementation" is run again before any code is written

<a id="ldl:F-019:scenario:F-019-05"></a>

### F-019-05 · A defect ticket is checked the same way

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-05

**Tags**  @G-32

- Given a defect ticket that names a scenario and a suspected location
- When "/aa-dev-fix-bug" starts the ticket
- Then the check compares the revision the ticket was triaged against with the current head
- And it compares the page versions the ticket records with the pages' current versions
- And changes to the named scenario or location since then are recorded on the ticket

<a id="ldl:F-019:scenario:F-019-06"></a>

### F-019-06 · The check never blocks silently

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-06

- Given the repository has moved since the recorded revision
- When any step starts the ticket
- Then it says what it found and what it decided
- And it does not refuse to run, and it does not proceed without saying so

<a id="ldl:F-019:scenario:F-019-07"></a>

### F-019-07 · Health reports tickets started without a check

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/check-currency-before-starting.md#F-019-07

**Tags**  @R-27

- Given in-progress tickets in the configured project record no currency check
- When "/aa-fw-health" runs
- Then R-27 is reported as unmet with those tickets listed

## Relationships

<a id="ldl:F-019:relationship:O-13-F-019-01"></a>

### O-13-F-019-01

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-01](#ldl:F-019:scenario:F-019-01)

<a id="ldl:F-019:relationship:O-13-F-019-02"></a>

### O-13-F-019-02

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-02](#ldl:F-019:scenario:F-019-02)

<a id="ldl:F-019:relationship:O-13-F-019-03"></a>

### O-13-F-019-03

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-03](#ldl:F-019:scenario:F-019-03)

<a id="ldl:F-019:relationship:O-13-F-019-04"></a>

### O-13-F-019-04

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-04](#ldl:F-019:scenario:F-019-04)

<a id="ldl:F-019:relationship:O-13-F-019-05"></a>

### O-13-F-019-05

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-05](#ldl:F-019:scenario:F-019-05)

<a id="ldl:F-019:relationship:O-13-F-019-06"></a>

### O-13-F-019-06

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-06](#ldl:F-019:scenario:F-019-06)

<a id="ldl:F-019:relationship:O-13-F-019-07"></a>

### O-13-F-019-07

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-019#scenario/F-019-07](#ldl:F-019:scenario:F-019-07)
