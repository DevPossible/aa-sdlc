<!-- Generated from ldl/requirements/requirements/coverage.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Coverage requirements · F-063

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `8bd794753d2972ca6224c9061923198f39e158d0be4dba8b07956afeeacdcebb`

## Feature

<a id="ldl:F-063:feature:F-063"></a>

### F-063

**Output path**  requirements/coverage.feature

**Tags**  @requirements · @health · @coverage · @T-02

**Description**  What skills are in scope, and what the target can do. Coverage is where the core admits what<br>it does not know and points at the plugin or skill that does.

## Scenarios

<a id="ldl:F-063:scenario:F-063-01"></a>

### F-063-01 · Every major technology has a skill in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-01

**Tags**  @R-13 · @recommended

- Given the project's stack is detected from its files
- And for each technology an installed tech-stack plugin, a project skill, or a skill already in the agent's scope covers it
- When "/aa-fw-health" probes R-13
- Then R-13 is reported as met
- And the report lists each technology and the skill that covers it

<a id="ldl:F-063:scenario:F-063-02"></a>

### F-063-02 · A technology has no skill in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-02

**Tags**  @R-13 · @recommended

- Given the project's stack is detected from its files
- And a technology has no skill in scope
- When "/aa-fw-health" probes R-13
- Then R-13 is reported as unmet
- And the report names the technology
- And the remedy lists the tech-stack plugins that would cover it, for the user to choose

<a id="ldl:F-063:scenario:F-063-03"></a>

### F-063-03 · Stack detection names categories, not brands

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-03

**Tags**  @R-13

- When "/aa-fw-health" detects the project's stack
- Then it reports language, framework, build system, database, and infrastructure categories
- And any brand name comes from the project's own files, not from the framework

<a id="ldl:F-063:scenario:F-063-04"></a>

### F-063-04 · The target supports commands

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-04

**Tags**  @R-14 · @informational

- Given the target has a command or slash-command concept
- When "/aa-fw-health" probes R-14
- Then R-14 is reported as met

<a id="ldl:F-063:scenario:F-063-05"></a>

### F-063-05 · The target does not support commands

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-05

**Tags**  @R-14 · @informational

- Given the target has no command concept
- When "/aa-fw-health" probes R-14
- Then R-14 is reported as not applicable
- And the report says the meta skill routes by intent instead

<a id="ldl:F-063:scenario:F-063-06"></a>

### F-063-06 · The target supports hooks

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-06

**Tags**  @R-15 · @informational · @T-09

- Given the target has a hook concept
- When "/aa-fw-health" probes R-15
- Then R-15 is reported as met
- And the report lists the guidance that is enforced here

<a id="ldl:F-063:scenario:F-063-07"></a>

### F-063-07 · The target does not support hooks

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/coverage.md#F-063-07

**Tags**  @R-15 · @informational · @T-09

- Given the target has no hook concept
- When "/aa-fw-health" probes R-15
- Then R-15 is reported as not applicable
- And the report lists the guidance that is guided only here
