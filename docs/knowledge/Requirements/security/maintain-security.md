<!-- Generated from ldl/requirements/security/maintain-security.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-sec-maintain-security keeps the released system safe and its evidence current · F-067

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f335f89c1caa8e6d55af6e8e3cb0e552782a8b8618ec04ea4b5f685a19e9e10c`

## Feature

<a id="ldl:F-067:feature:F-067"></a>

### F-067

**Output path**  security/maintain-security.feature

**Tags**  @agent · @security · @O-16 · @O-22

**Description**  Recurring maintenance anchored on a ticket: patch dependencies through the package manager<br>in small tested steps, rotate and remove secrets without ever recording one, review access,<br>and keep the patch log and compliance evidence current.

**Background**

- Given a project bootstrapped with "aa init"
- And a maintenance ticket with dependency and vulnerability reports, a compliance report, and secrets and access inventories

## Scenarios

<a id="ldl:F-067:scenario:F-067-01"></a>

### F-067-01 · Every vulnerability above the threshold has an outcome

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-01

- Given the scanner reports three vulnerabilities above the agreed threshold
- When "/aa-sec-maintain-security" triages them
- Then each is patched, accepted with a written reason and an owner, or ticketed with a date
- And the security patch log in the knowledge base records all three with their tickets

<a id="ldl:F-067:scenario:F-067-02"></a>

### F-067-02 · A clean scan is verified before it is reported

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-02

- Given the scanner reports no findings
- When "/aa-sec-maintain-security" reads the report
- Then it confirms the scanner ran against the current head before reporting clean

<a id="ldl:F-067:scenario:F-067-03"></a>

### F-067-03 · A dependency is patched through the package manager

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-03

- When "/aa-sec-maintain-security" patches a dependency
- Then the change is made with the package manager and the manifest and lock file move together
- And no version is edited by hand
- And the root build and tests are run and their output quoted

<a id="ldl:F-067:scenario:F-067-04"></a>

### F-067-04 · A tool refusal is recorded, not bypassed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-04

- Given the package manager refuses an update because of a conflict
- When "/aa-sec-maintain-security" meets the refusal
- Then the refusal is recorded on the ticket to be resolved
- And the lock file is not edited to make it go away

<a id="ldl:F-067:scenario:F-067-05"></a>

### F-067-05 · A found secret is referenced, never repeated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-05

- Given a secret value is found in a committed configuration file
- When "/aa-sec-maintain-security" reports it
- Then the report names where the secret was and not what it was
- And the secret is rotated, the file holds a placeholder for the key, and the exposure has a ticket

<a id="ldl:F-067:scenario:F-067-06"></a>

### F-067-06 · Every control has evidence or a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-06

- When "/aa-sec-maintain-security" updates the compliance audit evidence
- Then every control has current evidence or an open ticket

<a id="ldl:F-067:scenario:F-067-07"></a>

### F-067-07 · Each patch is staged as its own commit, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/maintain-security.md#F-067-07

- When "/aa-sec-maintain-security" finishes
- Then each dependency change is staged as its own commit with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-067:relationship:O-16-F-067-01"></a>

### O-16-F-067-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-01](#ldl:F-067:scenario:F-067-01)

<a id="ldl:F-067:relationship:O-22-F-067-01"></a>

### O-22-F-067-01

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-01](#ldl:F-067:scenario:F-067-01)

<a id="ldl:F-067:relationship:O-16-F-067-02"></a>

### O-16-F-067-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-02](#ldl:F-067:scenario:F-067-02)

<a id="ldl:F-067:relationship:O-22-F-067-02"></a>

### O-22-F-067-02

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-02](#ldl:F-067:scenario:F-067-02)

<a id="ldl:F-067:relationship:O-16-F-067-03"></a>

### O-16-F-067-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-03](#ldl:F-067:scenario:F-067-03)

<a id="ldl:F-067:relationship:O-22-F-067-03"></a>

### O-22-F-067-03

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-03](#ldl:F-067:scenario:F-067-03)

<a id="ldl:F-067:relationship:O-16-F-067-04"></a>

### O-16-F-067-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-04](#ldl:F-067:scenario:F-067-04)

<a id="ldl:F-067:relationship:O-22-F-067-04"></a>

### O-22-F-067-04

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-04](#ldl:F-067:scenario:F-067-04)

<a id="ldl:F-067:relationship:O-16-F-067-05"></a>

### O-16-F-067-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-05](#ldl:F-067:scenario:F-067-05)

<a id="ldl:F-067:relationship:O-22-F-067-05"></a>

### O-22-F-067-05

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-05](#ldl:F-067:scenario:F-067-05)

<a id="ldl:F-067:relationship:O-16-F-067-06"></a>

### O-16-F-067-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-06](#ldl:F-067:scenario:F-067-06)

<a id="ldl:F-067:relationship:O-22-F-067-06"></a>

### O-22-F-067-06

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-06](#ldl:F-067:scenario:F-067-06)

<a id="ldl:F-067:relationship:O-16-F-067-07"></a>

### O-16-F-067-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-067#scenario/F-067-07](#ldl:F-067:scenario:F-067-07)

<a id="ldl:F-067:relationship:O-22-F-067-07"></a>

### O-22-F-067-07

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-067#scenario/F-067-07](#ldl:F-067:scenario:F-067-07)
