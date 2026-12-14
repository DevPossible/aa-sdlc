<!-- Generated from ldl/requirements/release-management/release.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-rel-release deploys a prepared release to production and proves it · F-061

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `338091e243579f9140c684af2920e8678269b3b1f5980da80999ef62dd0ba124`

## Feature

<a id="ldl:F-061:feature:F-061"></a>

### F-061

**Output path**  release-management/release.feature

**Tags**  @agent · @release-management · @O-24

**Description**  The deployment goes through the pipeline with the artifact identity the release names, never<br>rebuilt and never by hand; the user is asked before the irreversible step every time; the<br>release is done when the checks pass in production, and a failure rolls back by default.

**Background**

- Given a project bootstrapped with "aa init"
- And a prepared release with a go decision, an artifact identity, verification checks, and a deployment runbook

## Scenarios

<a id="ldl:F-061:scenario:F-061-01"></a>

### F-061-01 · No go decision, no deployment

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-01

- Given the release ticket records no go decision
- When "/aa-rel-release" runs
- Then it stops before any deployment
- And it says on the release ticket what is missing

<a id="ldl:F-061:scenario:F-061-02"></a>

### F-061-02 · The user is asked before every production deployment

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-02

- When "/aa-rel-release" is ready to deploy
- Then it presents the identity, the target, the pipeline run, the strategy, and what rollback would return to
- And it deploys only when the user grants this deployment
- And a permission granted for an earlier release does not carry over

<a id="ldl:F-061:scenario:F-061-03"></a>

### F-061-03 · The same identity is deployed, through the pipeline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-03

- Given the user grants the deployment
- When "/aa-rel-release" deploys
- Then the pipeline deploys the identity the release names
- And nothing is rebuilt for production
- And no deployment step is performed by hand

<a id="ldl:F-061:scenario:F-061-04"></a>

### F-061-04 · A blocking gate is never bypassed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-04

- Given a pipeline gate or check blocks the run
- When "/aa-rel-release" reaches it
- Then no bypass flag is used
- And it fixes the cause or tells the user

<a id="ldl:F-061:scenario:F-061-05"></a>

### F-061-05 · Verification happens before anything is announced

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-05

- Given the pipeline run is green
- When "/aa-rel-release" verifies
- Then every verification check on the release has a result with evidence
- And the identity running in production is confirmed to be the one deployed
- And the release is reported done only when the checks pass

<a id="ldl:F-061:scenario:F-061-06"></a>

### F-061-06 · A failed check rolls back by default

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-06

- Given a verification check fails in production
- When "/aa-rel-release" handles it
- Then it returns to the previous known-good identity through the pipeline, or raises an incident where the runbook says rollback is unsafe
- And which was done and why is recorded on the release ticket

<a id="ldl:F-061:scenario:F-061-07"></a>

### F-061-07 · The deployment is recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/release.md#F-061-07

- When "/aa-rel-release" finishes
- Then the release ticket and the knowledge base record what was deployed by identity, when, by whom, and with which pipeline run
- And the verification report on the release ticket has every check's result

## Relationships

<a id="ldl:F-061:relationship:O-24-F-061-01"></a>

### O-24-F-061-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-01](#ldl:F-061:scenario:F-061-01)

<a id="ldl:F-061:relationship:O-24-F-061-02"></a>

### O-24-F-061-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-02](#ldl:F-061:scenario:F-061-02)

<a id="ldl:F-061:relationship:O-24-F-061-03"></a>

### O-24-F-061-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-03](#ldl:F-061:scenario:F-061-03)

<a id="ldl:F-061:relationship:O-24-F-061-04"></a>

### O-24-F-061-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-04](#ldl:F-061:scenario:F-061-04)

<a id="ldl:F-061:relationship:O-24-F-061-05"></a>

### O-24-F-061-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-05](#ldl:F-061:scenario:F-061-05)

<a id="ldl:F-061:relationship:O-24-F-061-06"></a>

### O-24-F-061-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-06](#ldl:F-061:scenario:F-061-06)

<a id="ldl:F-061:relationship:O-24-F-061-07"></a>

### O-24-F-061-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-061#scenario/F-061-07](#ldl:F-061:scenario:F-061-07)
