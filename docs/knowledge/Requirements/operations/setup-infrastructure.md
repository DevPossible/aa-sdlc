<!-- Generated from ldl/requirements/operations/setup-infrastructure.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ops-setup-infrastructure defines the environments as code · F-049

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `a8e44807df8cb334bd1351c0e2b411d324a898b714bd4ba504b3dd1a41d2c573`

## Feature

<a id="ldl:F-049:feature:F-049"></a>

### F-049

**Output path**  operations/setup-infrastructure.feature

**Tags**  @agent · @operations · @O-16 · @O-17 · @O-18 · @O-25

**Description**  Every environment the system runs in is reproducible from code in the repository, with one<br>configuration template per environment and no secret values, the security controls from the<br>threat model implemented or ticketed, and a runbook for every operation that stays manual.

**Background**

- Given a project bootstrapped with "aa init"
- And an architecture with technical constraints and a threat model

## Scenarios

<a id="ldl:F-049:scenario:F-049-01"></a>

### F-049-01 · Every environment is reproducible from the code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-01

- When "/aa-ops-setup-infrastructure" runs
- Then infrastructure code exists in the source folder as its own project on a branch that references the ticket
- And each environment can be created from that code with no manual step beyond the runbook
- And the output of applying it is quoted

<a id="ldl:F-049:scenario:F-049-02"></a>

### F-049-02 · One template per environment, no secret values

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-02

- When "/aa-ops-setup-infrastructure" writes the configuration
- Then one template per environment names every key with a placeholder for each secret
- And the templates hold only the settings that differ between environments
- And no key appears in both a template and the application configuration

<a id="ldl:F-049:scenario:F-049-03"></a>

### F-049-03 · Nothing that costs money is created without asking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-03

- Given applying the code would create a resource that costs money or is hard to delete
- When "/aa-ops-setup-infrastructure" reaches it
- Then it presents what would be created, where, and what it costs
- And it applies the code only after the user consents

<a id="ldl:F-049:scenario:F-049-04"></a>

### F-049-04 · Widening a privilege is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-04

- Given a role or network path must be wider than the narrowest that works
- When "/aa-ops-setup-infrastructure" defines it
- Then a decision record states why, numbered next in the repository's sequence
- And the record is linked from the ticket

<a id="ldl:F-049:scenario:F-049-05"></a>

### F-049-05 · Security controls are implemented or ticketed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-05

- Given the threat model names a control the infrastructure must provide
- When "/aa-ops-setup-infrastructure" runs
- Then the control is implemented in the code or has a linked ticket with the reason it is not yet done
- And no control is dropped silently

<a id="ldl:F-049:scenario:F-049-06"></a>

### F-049-06 · Every manual operation has a runbook

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-06

- Given an operation could not be automated
- When "/aa-ops-setup-infrastructure" documents it
- Then a runbook in the documents folder gives its preconditions, steps, verification, and rollback
- And the runbook says why the operation is manual

<a id="ldl:F-049:scenario:F-049-07"></a>

### F-049-07 · The change is staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-infrastructure.md#F-049-07

- When "/aa-ops-setup-infrastructure" finishes
- Then the infrastructure code, templates, runbooks, and decision records are staged as one change set with a Conventional Commit message
- And no commit is made unless the user asked for it
- And the ticket records what was produced, what was applied, and what remains

## Relationships

<a id="ldl:F-049:relationship:O-16-F-049-01"></a>

### O-16-F-049-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-01](#ldl:F-049:scenario:F-049-01)

<a id="ldl:F-049:relationship:O-17-F-049-01"></a>

### O-17-F-049-01

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-01](#ldl:F-049:scenario:F-049-01)

<a id="ldl:F-049:relationship:O-18-F-049-01"></a>

### O-18-F-049-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-01](#ldl:F-049:scenario:F-049-01)

<a id="ldl:F-049:relationship:O-25-F-049-01"></a>

### O-25-F-049-01

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-01](#ldl:F-049:scenario:F-049-01)

<a id="ldl:F-049:relationship:O-16-F-049-02"></a>

### O-16-F-049-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-02](#ldl:F-049:scenario:F-049-02)

<a id="ldl:F-049:relationship:O-17-F-049-02"></a>

### O-17-F-049-02

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-02](#ldl:F-049:scenario:F-049-02)

<a id="ldl:F-049:relationship:O-18-F-049-02"></a>

### O-18-F-049-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-02](#ldl:F-049:scenario:F-049-02)

<a id="ldl:F-049:relationship:O-25-F-049-02"></a>

### O-25-F-049-02

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-02](#ldl:F-049:scenario:F-049-02)

<a id="ldl:F-049:relationship:O-16-F-049-03"></a>

### O-16-F-049-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-03](#ldl:F-049:scenario:F-049-03)

<a id="ldl:F-049:relationship:O-17-F-049-03"></a>

### O-17-F-049-03

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-03](#ldl:F-049:scenario:F-049-03)

<a id="ldl:F-049:relationship:O-18-F-049-03"></a>

### O-18-F-049-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-03](#ldl:F-049:scenario:F-049-03)

<a id="ldl:F-049:relationship:O-25-F-049-03"></a>

### O-25-F-049-03

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-03](#ldl:F-049:scenario:F-049-03)

<a id="ldl:F-049:relationship:O-16-F-049-04"></a>

### O-16-F-049-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-04](#ldl:F-049:scenario:F-049-04)

<a id="ldl:F-049:relationship:O-17-F-049-04"></a>

### O-17-F-049-04

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-04](#ldl:F-049:scenario:F-049-04)

<a id="ldl:F-049:relationship:O-18-F-049-04"></a>

### O-18-F-049-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-04](#ldl:F-049:scenario:F-049-04)

<a id="ldl:F-049:relationship:O-25-F-049-04"></a>

### O-25-F-049-04

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-04](#ldl:F-049:scenario:F-049-04)

<a id="ldl:F-049:relationship:O-16-F-049-05"></a>

### O-16-F-049-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-05](#ldl:F-049:scenario:F-049-05)

<a id="ldl:F-049:relationship:O-17-F-049-05"></a>

### O-17-F-049-05

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-05](#ldl:F-049:scenario:F-049-05)

<a id="ldl:F-049:relationship:O-18-F-049-05"></a>

### O-18-F-049-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-05](#ldl:F-049:scenario:F-049-05)

<a id="ldl:F-049:relationship:O-25-F-049-05"></a>

### O-25-F-049-05

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-05](#ldl:F-049:scenario:F-049-05)

<a id="ldl:F-049:relationship:O-16-F-049-06"></a>

### O-16-F-049-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-06](#ldl:F-049:scenario:F-049-06)

<a id="ldl:F-049:relationship:O-17-F-049-06"></a>

### O-17-F-049-06

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-06](#ldl:F-049:scenario:F-049-06)

<a id="ldl:F-049:relationship:O-18-F-049-06"></a>

### O-18-F-049-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-06](#ldl:F-049:scenario:F-049-06)

<a id="ldl:F-049:relationship:O-25-F-049-06"></a>

### O-25-F-049-06

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-06](#ldl:F-049:scenario:F-049-06)

<a id="ldl:F-049:relationship:O-16-F-049-07"></a>

### O-16-F-049-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-049#scenario/F-049-07](#ldl:F-049:scenario:F-049-07)

<a id="ldl:F-049:relationship:O-17-F-049-07"></a>

### O-17-F-049-07

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-049#scenario/F-049-07](#ldl:F-049:scenario:F-049-07)

<a id="ldl:F-049:relationship:O-18-F-049-07"></a>

### O-18-F-049-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-049#scenario/F-049-07](#ldl:F-049:scenario:F-049-07)

<a id="ldl:F-049:relationship:O-25-F-049-07"></a>

### O-25-F-049-07

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-049#scenario/F-049-07](#ldl:F-049:scenario:F-049-07)
