<!-- Generated from ldl/requirements/framework/containers-for-e2e.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# End-to-end tests run against containers · F-020

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `50b3b38ec05196d4111bf3115bc5ea39dfa3e41664baf4e817a010a84467509d`

## Feature

<a id="ldl:F-020:feature:F-020"></a>

### F-020

**Output path**  framework/containers-for-e2e.feature

**Tags**  @framework · @agent · @O-12 · @O-07 · @O-11 · @T-07

**Description**  The end-to-end tier starts the system and its dependencies in containers, from definitions<br>committed to the repository, wherever the stack allows. The same definitions serve any<br>machine and the pipeline, so the e2e tier is one command everywhere and its environment is<br>part of the repository.

**Background**

- Given a project bootstrapped with "aa init"
- And a container runtime is available

## Scenarios

<a id="ldl:F-020:scenario:F-020-01"></a>

### F-020-01 · The e2e tier starts its own environment

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-01

**Tags**  @G-30

- Given container definitions for the system and its dependencies exist in the repository
- When "test" is run with the e2e tier
- Then the containers are started from those definitions
- And the end-to-end tests run against them
- And the containers are stopped and removed when the run ends

<a id="ldl:F-020:scenario:F-020-02"></a>

### F-020-02 · Setting up the environment writes the container definitions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-02

**Tags**  @G-30

- Given the stack can run in containers
- When "/aa-dev-setup-environment" fills in the root scripts
- Then container definitions for the system and its dependencies are committed to the repository
- And "test" with the e2e tier uses them
- And the same definitions are what the pipeline uses

<a id="ldl:F-020:scenario:F-020-03"></a>

### F-020-03 · The same command runs the same way in the pipeline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-03

**Tags**  @G-30

- Given the pipeline's e2e stage calls "test" with the e2e tier
- When the stage runs
- Then it starts the same containers from the same definitions as a local run
- And a failure in the stage can be reproduced locally with the same command

<a id="ldl:F-020:scenario:F-020-04"></a>

### F-020-04 · A dependency that cannot be containerised is recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-04

**Tags**  @G-30

- Given a dependency has no container image and no faithful stand-in
- When "/aa-dev-setup-environment" or "/aa-qa-e2e-tests" reaches it in a shared environment
- Then the development environment configuration names the dependency and why
- And the tests that depend on it are marked
- And every other dependency still runs in containers

<a id="ldl:F-020:scenario:F-020-05"></a>

### F-020-05 · No container runtime degrades, never blocks

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-05

- Given no container runtime is available
- When "test" is run with the e2e tier
- Then it runs against whatever it can reach
- And it says that R-25 is unmet and what that means for the results

<a id="ldl:F-020:scenario:F-020-06"></a>

### F-020-06 · Health reports a repository whose e2e environment is undefined

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/containers-for-e2e.md#F-020-06

**Tags**  @R-26

- Given no container definitions for the system exist in the repository
- When "/aa-fw-health" runs
- Then R-26 is reported as unmet
- And the remedy names "/aa-dev-setup-environment"

## Relationships

<a id="ldl:F-020:relationship:O-12-F-020-01"></a>

### O-12-F-020-01

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-01](#ldl:F-020:scenario:F-020-01)

<a id="ldl:F-020:relationship:O-07-F-020-01"></a>

### O-07-F-020-01

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-01](#ldl:F-020:scenario:F-020-01)

<a id="ldl:F-020:relationship:O-11-F-020-01"></a>

### O-11-F-020-01

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-01](#ldl:F-020:scenario:F-020-01)

<a id="ldl:F-020:relationship:O-12-F-020-02"></a>

### O-12-F-020-02

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-02](#ldl:F-020:scenario:F-020-02)

<a id="ldl:F-020:relationship:O-07-F-020-02"></a>

### O-07-F-020-02

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-02](#ldl:F-020:scenario:F-020-02)

<a id="ldl:F-020:relationship:O-11-F-020-02"></a>

### O-11-F-020-02

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-02](#ldl:F-020:scenario:F-020-02)

<a id="ldl:F-020:relationship:O-12-F-020-03"></a>

### O-12-F-020-03

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-03](#ldl:F-020:scenario:F-020-03)

<a id="ldl:F-020:relationship:O-07-F-020-03"></a>

### O-07-F-020-03

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-03](#ldl:F-020:scenario:F-020-03)

<a id="ldl:F-020:relationship:O-11-F-020-03"></a>

### O-11-F-020-03

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-03](#ldl:F-020:scenario:F-020-03)

<a id="ldl:F-020:relationship:O-12-F-020-04"></a>

### O-12-F-020-04

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-04](#ldl:F-020:scenario:F-020-04)

<a id="ldl:F-020:relationship:O-07-F-020-04"></a>

### O-07-F-020-04

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-04](#ldl:F-020:scenario:F-020-04)

<a id="ldl:F-020:relationship:O-11-F-020-04"></a>

### O-11-F-020-04

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-04](#ldl:F-020:scenario:F-020-04)

<a id="ldl:F-020:relationship:O-12-F-020-05"></a>

### O-12-F-020-05

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-05](#ldl:F-020:scenario:F-020-05)

<a id="ldl:F-020:relationship:O-07-F-020-05"></a>

### O-07-F-020-05

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-05](#ldl:F-020:scenario:F-020-05)

<a id="ldl:F-020:relationship:O-11-F-020-05"></a>

### O-11-F-020-05

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-05](#ldl:F-020:scenario:F-020-05)

<a id="ldl:F-020:relationship:O-12-F-020-06"></a>

### O-12-F-020-06

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-020#scenario/F-020-06](#ldl:F-020:scenario:F-020-06)

<a id="ldl:F-020:relationship:O-07-F-020-06"></a>

### O-07-F-020-06

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-020#scenario/F-020-06](#ldl:F-020:scenario:F-020-06)

<a id="ldl:F-020:relationship:O-11-F-020-06"></a>

### O-11-F-020-06

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-020#scenario/F-020-06](#ldl:F-020:scenario:F-020-06)
