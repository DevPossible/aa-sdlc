<!-- Generated from ldl/requirements/operations/validate-production.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ops-validate-production confirms from evidence that the release did what it claimed · F-051

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `019ff7b944dc6c8828cc8864094bc4334c3a99c02fc4b5ceead0ad43598346e1`

## Feature

<a id="ldl:F-051:feature:F-051"></a>

### F-051

**Output path**  operations/validate-production.feature

**Tags**  @agent · @operations · @O-24

**Description**  After a release, the running artifact identity is checked against the one the release named,<br>every verification check is run read-only and recorded with its evidence, and key metrics<br>are computed before and after over a stated window with every regression ticketed.

**Background**

- Given a project bootstrapped with "aa init"
- And a release deployed to production with verification checks, notes, and a performance baseline

## Scenarios

<a id="ldl:F-051:scenario:F-051-01"></a>

### F-051-01 · The running identity matches the release

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-01

- When "/aa-ops-validate-production" runs
- Then the identity of the artifact running in production is read from the platform or the deployment record
- And it is compared with the identity the release named
- And the result is recorded on the release ticket

<a id="ldl:F-051:scenario:F-051-02"></a>

### F-051-02 · A mismatched identity stops the validation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-02

- Given the running artifact identity differs from the one the release named
- When "/aa-ops-validate-production" compares them
- Then it records the mismatch on the release ticket
- And it raises an incident rather than continuing the checks

<a id="ldl:F-051:scenario:F-051-03"></a>

### F-051-03 · Every check has a result with evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-03

- When "/aa-ops-validate-production" runs the verification checks
- Then every check on the release has a result
- And each result carries its evidence and the time it was taken
- And a failed check is recorded as an incident or a rollback, never fixed in production

<a id="ldl:F-051:scenario:F-051-04"></a>

### F-051-04 · Metrics are computed, not glanced at

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-04

- When "/aa-ops-validate-production" compares metrics to the baseline
- Then each key metric is computed before and after over a stated window with a tool
- And the window, the query, and the numbers appear in the production metrics report in the knowledge base

<a id="ldl:F-051:scenario:F-051-05"></a>

### F-051-05 · A regression is ticketed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-05

- Given a metric moved the wrong way beyond what the baseline allows
- When "/aa-ops-validate-production" finds it
- Then a ticket with the numbers and the window is linked from the release ticket
- And the report says whether the regression warrants rollback

<a id="ldl:F-051:scenario:F-051-06"></a>

### F-051-06 · Validation changes nothing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/validate-production.md#F-051-06

- When "/aa-ops-validate-production" runs
- Then no setting, data, or deployment in production is changed
- And no file in the repository is changed
- And the release ticket ends with the results, the report link, and what remains

## Relationships

<a id="ldl:F-051:relationship:O-24-F-051-01"></a>

### O-24-F-051-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-01](#ldl:F-051:scenario:F-051-01)

<a id="ldl:F-051:relationship:O-24-F-051-02"></a>

### O-24-F-051-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-02](#ldl:F-051:scenario:F-051-02)

<a id="ldl:F-051:relationship:O-24-F-051-03"></a>

### O-24-F-051-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-03](#ldl:F-051:scenario:F-051-03)

<a id="ldl:F-051:relationship:O-24-F-051-04"></a>

### O-24-F-051-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-04](#ldl:F-051:scenario:F-051-04)

<a id="ldl:F-051:relationship:O-24-F-051-05"></a>

### O-24-F-051-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-05](#ldl:F-051:scenario:F-051-05)

<a id="ldl:F-051:relationship:O-24-F-051-06"></a>

### O-24-F-051-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-051#scenario/F-051-06](#ldl:F-051:scenario:F-051-06)
