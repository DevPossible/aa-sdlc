<!-- Generated from ldl/requirements/requirements/environment.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Environment requirements · F-064

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `b9344c7a37c908ff70d51818da4c197e075eb6b753d8c748044d1f71fedcb9af`

## Feature

<a id="ldl:F-064:feature:F-064"></a>

### F-064

**Output path**  requirements/environment.feature

**Tags**  @requirements · @health · @environment

**Description**  What the agent must be able to reach. These are probed by /aa-fw-health and can only be<br>established from inside the agent.

## Scenarios

<a id="ldl:F-064:scenario:F-064-01"></a>

### F-064-01 · Source control is reachable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-01

**Tags**  @R-01 · @required

- Given the agent has a CLI, MCP server, or connector for source control
- And it can reach the project's remote
- When "/aa-fw-health" probes R-01
- Then R-01 is reported as met

<a id="ldl:F-064:scenario:F-064-02"></a>

### F-064-02 · Source control is not reachable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-02

**Tags**  @R-01 · @required

- Given the agent has no way to reach source control
- When "/aa-fw-health" probes R-01
- Then R-01 is reported as unmet
- And the report names finish-branch and review as depending on it
- And the remedy is for the user to install or authorise a connector

<a id="ldl:F-064:scenario:F-064-03"></a>

### F-064-03 · A ticket system is reachable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-03

**Tags**  @R-02 · @required

- Given the agent has a CLI, MCP server, or connector for a ticket system
- And it can read a ticket by ID
- When "/aa-fw-health" probes R-02
- Then R-02 is reported as met

<a id="ldl:F-064:scenario:F-064-04"></a>

### F-064-04 · No ticket system is reachable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-04

**Tags**  @R-02 · @required

- Given the agent has no way to reach a ticket system
- When "/aa-fw-health" probes R-02
- Then R-02 is reported as unmet
- And the report says every step will produce local artifacts until one is available
- And the remedy is for the user to install or authorise a connector

<a id="ldl:F-064:scenario:F-064-05"></a>

### F-064-05 · A knowledge base is reachable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-05

**Tags**  @R-03 · @required

- Given the agent has a CLI, MCP server, or connector for a wiki or notes system, and can read a page under the root the project config names
- When "/aa-fw-health" probes R-03
- Then R-03 is reported as met

<a id="ldl:F-064:scenario:F-064-06"></a>

### F-064-06 · No knowledge base is reachable

**Status**  Retired

**Tags**  @R-03 · @required

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-06

- Given the agent has no way to reach a knowledge base
- When "/aa-fw-health" probes R-03
- Then R-03 is reported as unmet
- And the report says decisions will be recorded in the documents folder until one is available

<a id="ldl:F-064:scenario:F-064-07"></a>

### F-064-07 · Code can be executed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-07

**Tags**  @R-04 · @required

- Given the agent has a shell, code runner, or calculator tool
- When "/aa-fw-health" probes R-04
- Then R-04 is reported as met

<a id="ldl:F-064:scenario:F-064-08"></a>

### F-064-08 · Code cannot be executed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-08

**Tags**  @R-04 · @required

- Given the agent has no way to execute code
- When "/aa-fw-health" probes R-04
- Then R-04 is reported as unmet
- And the report names guidance G-02 as depending on it
- And the remedy is for the user to enable a code execution tool

<a id="ldl:F-064:scenario:F-064-09"></a>

### F-064-09 · A container runtime is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-09

**Tags**  @R-25 · @recommended · @O-12

- Given the agent has a container runtime available from the shell
- And it can start and stop a container
- When "/aa-fw-health" probes R-25
- Then R-25 is reported as met

<a id="ldl:F-064:scenario:F-064-10"></a>

### F-064-10 · No container runtime is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-10

**Tags**  @R-25 · @recommended · @O-12

- Given the agent has no container runtime available
- When "/aa-fw-health" probes R-25
- Then R-25 is reported as unmet
- And the report names e2e-tests and setup-environment as depending on it
- And the report says the e2e tier will run against whatever the test script can reach until one is available
- And the remedy is for the user to install a container runtime

<a id="ldl:F-064:scenario:F-064-11"></a>

### F-064-11 · The project's tools are installed on this machine

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-11

**Tags**  @R-45 · @required · @O-11

- Given every tool the project config lists with a check command
- When "/aa-fw-health" runs each check command
- Then each prints a version at or above the one listed
- And R-45 is reported as met

<a id="ldl:F-064:scenario:F-064-12"></a>

### F-064-12 · A tool is missing or too old

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-12

**Tags**  @R-45 · @required · @O-11

- Given the project config lists PowerShell at 7.4 and this machine has 5.1
- When "/aa-fw-health" probes R-45
- Then R-45 is reported as unmet
- And the report names the tool, the version found, and the version required
- And the remedy is the root initialize script, or "aa init", which offers to install it

<a id="ldl:F-064:scenario:F-064-13"></a>

### F-064-13 · The documents folder is the knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-13

**Tags**  @R-03 · @required · @T-12

- Given no knowledge base is in scope
- And the documents folder has a knowledge folder in the feature page format
- And the development environment configuration records that it is the knowledge base
- When "/aa-fw-health" probes R-03
- Then R-03 is reported as met, with the documents folder named as the knowledge base

<a id="ldl:F-064:scenario:F-064-14"></a>

### F-064-14 · No knowledge base and no documents-folder fallback

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/environment.md#F-064-14

**Tags**  @R-03 · @required

- Given the agent has no way to reach a knowledge base and the documents folder has no knowledge folder
- When "/aa-fw-health" probes R-03
- Then R-03 is reported as unmet
- And the remedy is "/aa-fw-init", which offers to install a connector or to set up the documents folder's knowledge folder

## Relationships

<a id="ldl:F-064:relationship:O-12-F-064-09"></a>

### O-12-F-064-09

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-064#scenario/F-064-09](#ldl:F-064:scenario:F-064-09)

<a id="ldl:F-064:relationship:O-12-F-064-10"></a>

### O-12-F-064-10

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-064#scenario/F-064-10](#ldl:F-064:scenario:F-064-10)

<a id="ldl:F-064:relationship:O-11-F-064-11"></a>

### O-11-F-064-11

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-064#scenario/F-064-11](#ldl:F-064:scenario:F-064-11)

<a id="ldl:F-064:relationship:O-11-F-064-12"></a>

### O-11-F-064-12

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-064#scenario/F-064-12](#ldl:F-064:scenario:F-064-12)
