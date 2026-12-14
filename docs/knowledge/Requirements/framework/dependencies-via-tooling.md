<!-- Generated from ldl/requirements/framework/dependencies-via-tooling.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Dependencies change through the package manager, never by hand · F-024

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `0fa9213db861582756a98ff7ec031592076bbce24440a14ea86013882b9a395b`

## Feature

<a id="ldl:F-024:feature:F-024"></a>

### F-024

**Output path**  framework/dependencies-via-tooling.feature

**Tags**  @framework · @agent · @O-22 · @O-16 · @T-07

**Description**  A dependency is added, updated, or removed only through the ecosystem's package manager, so<br>conflicts are resolved, warnings surfaced, transitive dependencies re-resolved, and the lock<br>file regenerated in one operation. A version in a manifest or lock file is never edited by<br>hand. A tool refusal is a finding on the ticket, never something to bypass.

**Background**

- Given a project bootstrapped with "aa init"
- And an ecosystem with a package manager and a committed lock file

## Scenarios

<a id="ldl:F-024:scenario:F-024-01"></a>

### F-024-01 · A dependency is updated with the tool

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-01

**Tags**  @G-45

- Given a ticket to update a dependency to a newer version
- When "/aa-dev-implement" makes the change
- Then the package manager's update command is run with the version requested
- And the manifest and the lock file both change
- And the transitive dependencies are re-resolved by the tool
- And the two files are staged together as their own commit

<a id="ldl:F-024:scenario:F-024-02"></a>

### F-024-02 · An agent does not edit the version number

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-02

**Tags**  @G-45

- Given the agent could satisfy the ticket by changing one number in the manifest
- When "/aa-dev-implement" considers how to make the change
- Then it does not edit the manifest or the lock file
- And it runs the package manager instead

<a id="ldl:F-024:scenario:F-024-03"></a>

### F-024-03 · A tool refusal becomes a finding, not a workaround

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-03

**Tags**  @G-45

- Given the package manager refuses the update because of a conflict with another dependency
- When "/aa-dev-implement" receives the refusal
- Then the refusal and its output are recorded on the ticket
- And the conflict is resolved through the tool or the ticket is handed back with the question
- And no file is edited to make the refusal go away

<a id="ldl:F-024:scenario:F-024-04"></a>

### F-024-04 · A security patch follows the same rule

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-04

**Tags**  @G-45

- Given "/aa-sec-maintain-security" finds a vulnerable dependency
- When it patches the dependency
- Then the package manager performs the update
- And the warnings it emits are recorded on the patch ticket
- And the manifest and lock file changes are staged together

<a id="ldl:F-024:scenario:F-024-05"></a>

### F-024-05 · Review catches a manifest changed without its lock file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-05

**Tags**  @G-45

- Given a merge request that changes a manifest version and not the lock file
- When "/aa-dev-review" reviews it
- Then a blocking finding says the manifest was edited by hand
- And the finding asks for the change to be redone with the package manager

<a id="ldl:F-024:scenario:F-024-06"></a>

### F-024-06 · The lock file is always committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-06

- Given the package manager has regenerated the lock file
- When the change is staged
- Then the lock file is part of the staged change
- And it is never ignored or deleted to resolve a conflict

<a id="ldl:F-024:scenario:F-024-07"></a>

### F-024-07 · Health reports a manifest that disagrees with its lock file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/dependencies-via-tooling.md#F-024-07

**Tags**  @R-36

- Given a manifest names a version the lock file does not resolve to
- When "/aa-fw-health" runs
- Then R-36 is reported as unmet
- And the remedy is to run the package manager, never to edit the lock file

## Relationships

<a id="ldl:F-024:relationship:O-22-F-024-01"></a>

### O-22-F-024-01

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-01](#ldl:F-024:scenario:F-024-01)

<a id="ldl:F-024:relationship:O-16-F-024-01"></a>

### O-16-F-024-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-01](#ldl:F-024:scenario:F-024-01)

<a id="ldl:F-024:relationship:O-22-F-024-02"></a>

### O-22-F-024-02

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-02](#ldl:F-024:scenario:F-024-02)

<a id="ldl:F-024:relationship:O-16-F-024-02"></a>

### O-16-F-024-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-02](#ldl:F-024:scenario:F-024-02)

<a id="ldl:F-024:relationship:O-22-F-024-03"></a>

### O-22-F-024-03

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-03](#ldl:F-024:scenario:F-024-03)

<a id="ldl:F-024:relationship:O-16-F-024-03"></a>

### O-16-F-024-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-03](#ldl:F-024:scenario:F-024-03)

<a id="ldl:F-024:relationship:O-22-F-024-04"></a>

### O-22-F-024-04

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-04](#ldl:F-024:scenario:F-024-04)

<a id="ldl:F-024:relationship:O-16-F-024-04"></a>

### O-16-F-024-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-04](#ldl:F-024:scenario:F-024-04)

<a id="ldl:F-024:relationship:O-22-F-024-05"></a>

### O-22-F-024-05

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-05](#ldl:F-024:scenario:F-024-05)

<a id="ldl:F-024:relationship:O-16-F-024-05"></a>

### O-16-F-024-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-05](#ldl:F-024:scenario:F-024-05)

<a id="ldl:F-024:relationship:O-22-F-024-06"></a>

### O-22-F-024-06

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-06](#ldl:F-024:scenario:F-024-06)

<a id="ldl:F-024:relationship:O-16-F-024-06"></a>

### O-16-F-024-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-06](#ldl:F-024:scenario:F-024-06)

<a id="ldl:F-024:relationship:O-22-F-024-07"></a>

### O-22-F-024-07

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-024#scenario/F-024-07](#ldl:F-024:scenario:F-024-07)

<a id="ldl:F-024:relationship:O-16-F-024-07"></a>

### O-16-F-024-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-024#scenario/F-024-07](#ldl:F-024:scenario:F-024-07)
