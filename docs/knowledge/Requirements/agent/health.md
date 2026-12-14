<!-- Generated from ldl/requirements/agent/health.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-fw-health reports every declared requirement · F-001

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `4d3e6d87c901db877f6084d85805725b9aabcf61d790b3a5dbd619d96116ac90`

## Feature

<a id="ldl:F-001:feature:F-001"></a>

### F-001

**Output path**  agent/health.feature

**Tags**  @agent · @T-10 · @T-11

**Description**  The single place the framework's expectations are enumerated and checked. Agent-only, because<br>the probes that matter most can only be performed by the agent. It reports and never blocks.

**Background**

- Given the skills and commands are installed in the agent

## Scenarios

<a id="ldl:F-001:scenario:F-001-01"></a>

### F-001-01 · Aggregate requirements from what is installed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-01

- When I run "/aa-fw-health"
- Then it collects the requirements declared by every installed skill, plugin, and process
- And it does not depend on the requirements registry document

<a id="ldl:F-001:scenario:F-001-02"></a>

### F-001-02 · Probe and report each requirement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-02

- When I run "/aa-fw-health"
- Then each requirement is reported as met, unmet, or not applicable
- And each unmet requirement lists what depends on it and its remedy

<a id="ldl:F-001:scenario:F-001-03"></a>

### F-001-03 · Report the install

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-03

- When I run "/aa-fw-health"
- Then it reports the scope, version, and target
- And it lists the skills and commands present
- And it says whether a newer package version exists

<a id="ldl:F-001:scenario:F-001-04"></a>

### F-001-04 · Report the current project when one is in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-04

- Given I am in a repository initialised with "aa init"
- When I run "/aa-fw-health"
- Then it reports whether the project is under source control with a remote
- And it reports whether the project config, documents folder, and features folder exist
- And it reports which requirements the project's tooling satisfies

<a id="ldl:F-001:scenario:F-001-05"></a>

### F-001-05 · Report what only the agent can know

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-05

- When I run "/aa-fw-health"
- Then it reports whether it can reach a ticket system, a knowledge base, and source control
- And it names how it reaches each one: a CLI, an MCP server, or a connector
- And it reports which technologies in the project's stack have a skill in its scope

<a id="ldl:F-001:scenario:F-001-06"></a>

### F-001-06 · Report which practices are guidance-only here

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-06

- Given the target does not support hooks
- When I run "/aa-fw-health"
- Then it lists the guidance that would be enforced on a target with hooks
- And it says that here it is guided only

<a id="ldl:F-001:scenario:F-001-07"></a>

### F-001-07 · Never block or change anything

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-07

- Given a required requirement is unmet
- When I run "/aa-fw-health"
- Then it still completes and reports
- And it changes no file, ticket, or page

<a id="ldl:F-001:scenario:F-001-08"></a>

### F-001-08 · Run outside a project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-08

- Given I am not in a repository
- When I run "/aa-fw-health"
- Then it reports the install and the environment
- And project requirements are reported as not applicable

<a id="ldl:F-001:scenario:F-001-09"></a>

### F-001-09 · Probes come from the requirement feature files

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-09

**Tags**  @O-01 · @T-12

- Given the package carries the requirement feature files under requirements/
- When "/aa-fw-health" resolves a declared id
- Then the scenario tag gives the level and the feature file gives the kind
- And the Given steps of the met scenario are what it performs as the probe
- And the remedy lines of the unmet scenarios are what it reports as the remedy
- And an id with no scenario is reported as undefined, never guessed

<a id="ldl:F-001:scenario:F-001-10"></a>

### F-001-10 · A recorded exception is not applicable, not unmet

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-10

- Given the development environment configuration records that a requirement does not apply and why
- When "/aa-fw-health" probes that requirement
- Then it is reported as not applicable with that reason
- And it does not appear under required and unmet

<a id="ldl:F-001:scenario:F-001-11"></a>

### F-001-11 · Every row says how it was probed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-11

- When "/aa-fw-health" reports
- Then each requirement row names the command run, the ticket read, or the file opened
- And a requirement whose probe could not complete is unmet with the reason, never skipped

<a id="ldl:F-001:scenario:F-001-12"></a>

### F-001-12 · The ticket project's configuration is probed, not only its names

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-12

**Tags**  @O-26 · @R-43

- Given the project config maps the ticket kinds and states
- When "/aa-fw-health" probes the ticket system
- Then it reads the project's workflow, its moves, its parent links, and its board
- And a mapping whose names all exist but whose workflow cannot carry the life cycle is unmet

<a id="ldl:F-001:scenario:F-001-13"></a>

### F-001-13 · The project's tools are probed on this machine

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/health.md#F-001-13

**Tags**  @R-44 · @R-45

- Given the project config lists tools with check commands
- When "/aa-fw-health" probes R-44 and R-45
- Then it reports each prescribed category with the tool chosen for it, or the gap
- And it runs each check command and reports the version found against the version required

## Relationships

<a id="ldl:F-001:relationship:O-01-F-001-09"></a>

### O-01-F-001-09

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-001#scenario/F-001-09](#ldl:F-001:scenario:F-001-09)

<a id="ldl:F-001:relationship:O-26-F-001-12"></a>

### O-26-F-001-12

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-001#scenario/F-001-12](#ldl:F-001:scenario:F-001-12)
