<!-- Generated from ldl/requirements/framework/settings-split-by-what-varies.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Environment settings and functional settings live apart · F-038

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `35e2b61f1a746e939145b15d60ee51d8ac389444df5e8592abff75a4832b4c6e`

## Feature

<a id="ldl:F-038:feature:F-038"></a>

### F-038

**Output path**  framework/settings-split-by-what-varies.feature

**Tags**  @framework · @agent · @O-25 · @O-16 · @O-24 · @T-01

**Description**  Configuration is split by what varies. Settings that differ between deployed environments,<br>such as connection strings, endpoints, resource names, and credentials, live in an<br>environment file or the platform's equivalent, one per environment, supplied at deploy time.<br>Settings that are the same everywhere, such as timeouts, limits, and behaviour, live in the<br>application configuration committed once. No key appears in both.

**Background**

- Given a project bootstrapped with "aa init"
- And environments named by the infrastructure code

## Scenarios

<a id="ldl:F-038:scenario:F-038-01"></a>

### F-038-01 · Setting up the environment splits the two kinds

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-01

**Tags**  @G-48

- When "/aa-dev-setup-environment" writes the configuration
- Then an environment template exists per environment with endpoints, connection strings, resource names, and credential placeholders
- And the application configuration holds the timeouts, limits, and behaviour settings once
- And no key appears in both

<a id="ldl:F-038:scenario:F-038-02"></a>

### F-038-02 · A new endpoint goes in the environment file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-02

**Tags**  @G-48

- Given a ticket that adds a call to a new external service
- When "/aa-dev-implement" adds the service URL
- Then the key is added to every environment template with that environment's value or a placeholder
- And it is not added to the application configuration

<a id="ldl:F-038:scenario:F-038-03"></a>

### F-038-03 · A new timeout goes in the application configuration

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-03

**Tags**  @G-48

- Given a ticket that adds a request timeout
- When "/aa-dev-implement" adds the setting
- Then the key is added to the application configuration once
- And it is not added to any environment template

<a id="ldl:F-038:scenario:F-038-04"></a>

### F-038-04 · An agent asked where a setting goes asks which kind it is

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-04

**Tags**  @G-48

- Given a setting whose kind is not obvious from its name
- When "/aa-dev-implement" decides where to put it
- Then it asks whether the value differs between environments
- And it puts the key in exactly one of the two places accordingly

<a id="ldl:F-038:scenario:F-038-05"></a>

### F-038-05 · A functional override for one environment is a recorded decision

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-05

**Tags**  @G-48

- Given a performance environment that needs a longer timeout than every other environment
- When the override is made
- Then a decision record explains why that environment differs
- And the override is a single key in that environment's file citing the record
- And the application configuration still holds the default

<a id="ldl:F-038:scenario:F-038-06"></a>

### F-038-06 · The diff between environments is short

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-06

**Tags**  @G-48

- Given the environment templates for two environments
- When they are compared
- Then the differences are endpoints, connection strings, resource names, and credentials only
- And no functional setting appears in the diff

<a id="ldl:F-038:scenario:F-038-07"></a>

### F-038-07 · Review catches a setting in the wrong place

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-07

**Tags**  @G-48

- Given a merge request that adds a connection string to the application configuration
- When "/aa-dev-review" reviews it
- Then a finding says the key varies by environment and belongs in the environment templates
- And the finding cites O-25

<a id="ldl:F-038:scenario:F-038-08"></a>

### F-038-08 · Environment files are templated, never secret-bearing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-08

- Given an environment file holds a credential
- When it is committed
- Then only the template with a placeholder is committed
- And the development environment configuration says where the value comes from

<a id="ldl:F-038:scenario:F-038-09"></a>

### F-038-09 · Health reports a timeout in every environment file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/settings-split-by-what-varies.md#F-038-09

**Tags**  @R-39

- Given a timeout appears in every environment template with the same value and no decision record
- When "/aa-fw-health" runs
- Then R-39 is reported as unmet with the key named

## Relationships

<a id="ldl:F-038:relationship:O-25-F-038-01"></a>

### O-25-F-038-01

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-01](#ldl:F-038:scenario:F-038-01)

<a id="ldl:F-038:relationship:O-16-F-038-01"></a>

### O-16-F-038-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-01](#ldl:F-038:scenario:F-038-01)

<a id="ldl:F-038:relationship:O-24-F-038-01"></a>

### O-24-F-038-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-01](#ldl:F-038:scenario:F-038-01)

<a id="ldl:F-038:relationship:O-25-F-038-02"></a>

### O-25-F-038-02

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-02](#ldl:F-038:scenario:F-038-02)

<a id="ldl:F-038:relationship:O-16-F-038-02"></a>

### O-16-F-038-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-02](#ldl:F-038:scenario:F-038-02)

<a id="ldl:F-038:relationship:O-24-F-038-02"></a>

### O-24-F-038-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-02](#ldl:F-038:scenario:F-038-02)

<a id="ldl:F-038:relationship:O-25-F-038-03"></a>

### O-25-F-038-03

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-03](#ldl:F-038:scenario:F-038-03)

<a id="ldl:F-038:relationship:O-16-F-038-03"></a>

### O-16-F-038-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-03](#ldl:F-038:scenario:F-038-03)

<a id="ldl:F-038:relationship:O-24-F-038-03"></a>

### O-24-F-038-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-03](#ldl:F-038:scenario:F-038-03)

<a id="ldl:F-038:relationship:O-25-F-038-04"></a>

### O-25-F-038-04

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-04](#ldl:F-038:scenario:F-038-04)

<a id="ldl:F-038:relationship:O-16-F-038-04"></a>

### O-16-F-038-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-04](#ldl:F-038:scenario:F-038-04)

<a id="ldl:F-038:relationship:O-24-F-038-04"></a>

### O-24-F-038-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-04](#ldl:F-038:scenario:F-038-04)

<a id="ldl:F-038:relationship:O-25-F-038-05"></a>

### O-25-F-038-05

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-05](#ldl:F-038:scenario:F-038-05)

<a id="ldl:F-038:relationship:O-16-F-038-05"></a>

### O-16-F-038-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-05](#ldl:F-038:scenario:F-038-05)

<a id="ldl:F-038:relationship:O-24-F-038-05"></a>

### O-24-F-038-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-05](#ldl:F-038:scenario:F-038-05)

<a id="ldl:F-038:relationship:O-25-F-038-06"></a>

### O-25-F-038-06

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-06](#ldl:F-038:scenario:F-038-06)

<a id="ldl:F-038:relationship:O-16-F-038-06"></a>

### O-16-F-038-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-06](#ldl:F-038:scenario:F-038-06)

<a id="ldl:F-038:relationship:O-24-F-038-06"></a>

### O-24-F-038-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-06](#ldl:F-038:scenario:F-038-06)

<a id="ldl:F-038:relationship:O-25-F-038-07"></a>

### O-25-F-038-07

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-07](#ldl:F-038:scenario:F-038-07)

<a id="ldl:F-038:relationship:O-16-F-038-07"></a>

### O-16-F-038-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-07](#ldl:F-038:scenario:F-038-07)

<a id="ldl:F-038:relationship:O-24-F-038-07"></a>

### O-24-F-038-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-07](#ldl:F-038:scenario:F-038-07)

<a id="ldl:F-038:relationship:O-25-F-038-08"></a>

### O-25-F-038-08

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-08](#ldl:F-038:scenario:F-038-08)

<a id="ldl:F-038:relationship:O-16-F-038-08"></a>

### O-16-F-038-08

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-08](#ldl:F-038:scenario:F-038-08)

<a id="ldl:F-038:relationship:O-24-F-038-08"></a>

### O-24-F-038-08

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-08](#ldl:F-038:scenario:F-038-08)

<a id="ldl:F-038:relationship:O-25-F-038-09"></a>

### O-25-F-038-09

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-038#scenario/F-038-09](#ldl:F-038:scenario:F-038-09)

<a id="ldl:F-038:relationship:O-16-F-038-09"></a>

### O-16-F-038-09

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-038#scenario/F-038-09](#ldl:F-038:scenario:F-038-09)

<a id="ldl:F-038:relationship:O-24-F-038-09"></a>

### O-24-F-038-09

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-038#scenario/F-038-09](#ldl:F-038:scenario:F-038-09)
