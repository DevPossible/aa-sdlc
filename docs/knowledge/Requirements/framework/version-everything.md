<!-- Generated from ldl/requirements/framework/version-everything.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Version everything needed to build and operate the software · F-044

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `45f5ae7bdf2ecf9e203240364b6b2abc89ed2f00f7c8b1fc3bbba64b711ae0b6`

## Feature

<a id="ldl:F-044:feature:F-044"></a>

### F-044

**Output path**  framework/version-everything.feature

**Tags**  @framework · @agent · @O-16 · @O-02 · @T-07

**Description**  The repository holds everything required to build, deploy, and run the system: the code,<br>configuration templates with no secret values, migrations, automation, and the documentation<br>that operates it. The test is a fresh clone plus the documented secrets. Secrets are never<br>committed; their templates always are.

**Background**

- Given a project bootstrapped with "aa init"
- And the project is under source control with a remote

## Scenarios

<a id="ldl:F-044:scenario:F-044-01"></a>

### F-044-01 · A fresh clone can build, deploy, and run the system

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-01

**Tags**  @G-37

- Given a fresh clone of the repository
- And the secrets the development environment configuration names
- When initialize, build, test, and pack are run
- And the deployment is run from the repository's pipeline and infrastructure definitions
- Then the system builds, deploys, and runs
- And nothing was fetched from a machine, a wiki page, or a person outside the repository

<a id="ldl:F-044:scenario:F-044-02"></a>

### F-044-02 · A change ships with the migration and the config it needs

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-02

**Tags**  @G-37

- Given a ticket that adds a database column and a new configuration key
- When "/aa-dev-implement" commits the change
- Then the migration is committed with the code that needs it
- And every environment's configuration template gains the new key
- And the development environment configuration says where the key's value comes from

<a id="ldl:F-044:scenario:F-044-03"></a>

### F-044-03 · Infrastructure and alerts are committed as code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-03

**Tags**  @G-37

- When "/aa-ops-setup-infrastructure" and "/aa-ops-observability" run
- Then the infrastructure definitions and alert configuration are in the repository
- And every manual operation has a runbook in the documents folder
- And each runbook is versioned with the scripts it describes

<a id="ldl:F-044:scenario:F-044-04"></a>

### F-044-04 · A secret is templated, never committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-04

**Tags**  @G-38

- Given the system needs a database password
- When "/aa-dev-setup-environment" writes the configuration templates
- Then each template names the password key with a placeholder
- And the development environment configuration says how a fresh clone obtains the value
- And no committed file contains the value

<a id="ldl:F-044:scenario:F-044-05"></a>

### F-044-05 · A committed secret is rotated and replaced

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-05

**Tags**  @G-38

- Given a secret value is found in a committed file
- When "/aa-sec-maintain-security" handles it
- Then the secret is rotated
- And the value is replaced with a placeholder
- And the report names the file and never the value

<a id="ldl:F-044:scenario:F-044-06"></a>

### F-044-06 · The knowledge base still holds why

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-06

- Given a decision about how the system is deployed
- When it is recorded
- Then the decision and its rationale go to the knowledge base
- And the runbook and the automation that carry it out go to the repository
- And each links to the other

<a id="ldl:F-044:scenario:F-044-07"></a>

### F-044-07 · Health reports what a fresh clone could not do

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/version-everything.md#F-044-07

**Tags**  @R-30

- Given an environment has no configuration template in the repository
- And a manual operation has no runbook in the documents folder
- When "/aa-fw-health" runs
- Then R-30 is reported as unmet
- And the report names the missing template and the missing runbook

## Relationships

<a id="ldl:F-044:relationship:O-16-F-044-01"></a>

### O-16-F-044-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-01](#ldl:F-044:scenario:F-044-01)

<a id="ldl:F-044:relationship:O-02-F-044-01"></a>

### O-02-F-044-01

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-01](#ldl:F-044:scenario:F-044-01)

<a id="ldl:F-044:relationship:O-16-F-044-02"></a>

### O-16-F-044-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-02](#ldl:F-044:scenario:F-044-02)

<a id="ldl:F-044:relationship:O-02-F-044-02"></a>

### O-02-F-044-02

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-02](#ldl:F-044:scenario:F-044-02)

<a id="ldl:F-044:relationship:O-16-F-044-03"></a>

### O-16-F-044-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-03](#ldl:F-044:scenario:F-044-03)

<a id="ldl:F-044:relationship:O-02-F-044-03"></a>

### O-02-F-044-03

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-03](#ldl:F-044:scenario:F-044-03)

<a id="ldl:F-044:relationship:O-16-F-044-04"></a>

### O-16-F-044-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-04](#ldl:F-044:scenario:F-044-04)

<a id="ldl:F-044:relationship:O-02-F-044-04"></a>

### O-02-F-044-04

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-04](#ldl:F-044:scenario:F-044-04)

<a id="ldl:F-044:relationship:O-16-F-044-05"></a>

### O-16-F-044-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-05](#ldl:F-044:scenario:F-044-05)

<a id="ldl:F-044:relationship:O-02-F-044-05"></a>

### O-02-F-044-05

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-05](#ldl:F-044:scenario:F-044-05)

<a id="ldl:F-044:relationship:O-16-F-044-06"></a>

### O-16-F-044-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-06](#ldl:F-044:scenario:F-044-06)

<a id="ldl:F-044:relationship:O-02-F-044-06"></a>

### O-02-F-044-06

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-06](#ldl:F-044:scenario:F-044-06)

<a id="ldl:F-044:relationship:O-16-F-044-07"></a>

### O-16-F-044-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-044#scenario/F-044-07](#ldl:F-044:scenario:F-044-07)

<a id="ldl:F-044:relationship:O-02-F-044-07"></a>

### O-02-F-044-07

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-044#scenario/F-044-07](#ldl:F-044:scenario:F-044-07)
