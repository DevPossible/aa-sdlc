<!-- Generated from ldl/requirements/release-management/rollback.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-rel-rollback returns production to the previous known-good release · F-062

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `dce4e026c145e881c0a1a6490860602e6082eb0e80378487d2a2c3ad08bf90d9`

## Feature

<a id="ldl:F-062:feature:F-062"></a>

### F-062

**Output path**  release-management/rollback.feature

**Tags**  @agent · @release-management · @O-24

**Description**  The trigger is recorded first, the target is confirmed known-good by its verification record<br>and returned to by its artifact identity through the pipeline, data that will not roll back<br>is named before anything moves, the user is asked before the step, and the cause becomes a<br>ticket.

**Background**

- Given a project bootstrapped with "aa init"
- And a release in production, a previous release with a verification record, and a rollback runbook

## Scenarios

<a id="ldl:F-062:scenario:F-062-01"></a>

### F-062-01 · The trigger is recorded before anything else

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-01

- Given an incident or a failed verification check
- When "/aa-rel-rollback" runs
- Then the trigger is recorded on the release ticket before any other action

<a id="ldl:F-062:scenario:F-062-02"></a>

### F-062-02 · The target must be known-good, not just previous

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-02

- Given the previous release's verification checks failed or were never run
- When "/aa-rel-rollback" chooses the target
- Then it does not use that release
- And it names the most recent release whose verification record passed, or stops and asks

<a id="ldl:F-062:scenario:F-062-03"></a>

### F-062-03 · One-way data changes are named before anything moves

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-03

- Given a schema or data migration since the target release
- When "/aa-rel-rollback" prepares
- Then it names each migration that will not roll back with the code
- And it follows the runbook's data steps, or stops and asks when the runbook is silent

<a id="ldl:F-062:scenario:F-062-04"></a>

### F-062-04 · The user is asked before the rollback

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-04

- When "/aa-rel-rollback" is ready
- Then it presents the current identity, the target identity, the trigger, the data implications, and the pipeline run
- And it rolls back only when the user grants it

<a id="ldl:F-062:scenario:F-062-05"></a>

### F-062-05 · Rollback returns to an identity, not a rebuilt tag

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-05

- Given the user grants the rollback
- When "/aa-rel-rollback" rolls back
- Then the pipeline deploys the target release's immutable artifact identity
- And nothing is rebuilt from the target's tag
- And the run's result is quoted

<a id="ldl:F-062:scenario:F-062-06"></a>

### F-062-06 · Verification follows the rollback

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-06

- Given the rollback pipeline run completed
- When "/aa-rel-rollback" verifies
- Then the target release's verification checks are run and each result recorded with evidence
- And the identity now running is confirmed to be the target
- And a check that still fails is escalated on the incident, not retried

<a id="ldl:F-062:scenario:F-062-07"></a>

### F-062-07 · The cause becomes a ticket and the record is complete

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/rollback.md#F-062-07

- When "/aa-rel-rollback" finishes
- Then a ticket for the cause is linked from the release ticket and the incident
- And the rollback record states what was reverted to, when, by whom, the trigger, and the verification results

## Relationships

<a id="ldl:F-062:relationship:O-24-F-062-01"></a>

### O-24-F-062-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-01](#ldl:F-062:scenario:F-062-01)

<a id="ldl:F-062:relationship:O-24-F-062-02"></a>

### O-24-F-062-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-02](#ldl:F-062:scenario:F-062-02)

<a id="ldl:F-062:relationship:O-24-F-062-03"></a>

### O-24-F-062-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-03](#ldl:F-062:scenario:F-062-03)

<a id="ldl:F-062:relationship:O-24-F-062-04"></a>

### O-24-F-062-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-04](#ldl:F-062:scenario:F-062-04)

<a id="ldl:F-062:relationship:O-24-F-062-05"></a>

### O-24-F-062-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-05](#ldl:F-062:scenario:F-062-05)

<a id="ldl:F-062:relationship:O-24-F-062-06"></a>

### O-24-F-062-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-06](#ldl:F-062:scenario:F-062-06)

<a id="ldl:F-062:relationship:O-24-F-062-07"></a>

### O-24-F-062-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-062#scenario/F-062-07](#ldl:F-062:scenario:F-062-07)
