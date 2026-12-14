<!-- Generated from ldl/requirements/framework/build-once-promote.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Build once; promote the same artifact · F-018

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `2154b6f82bebf45ffa94f25011a0df8ba187d36f2f4cf360347e5a9fa0f755e0`

## Feature

<a id="ldl:F-018:feature:F-018"></a>

### F-018

**Output path**  framework/build-once-promote.feature

**Tags**  @framework · @agent · @O-24 · @O-06 · @O-11 · @T-07

**Description**  A release artifact is built once, from one commit, and given an immutable identity. That<br>same identity is what every successive environment deploys. Nothing is rebuilt for a later<br>environment; environment configuration is supplied at deploy time from committed templates.<br>The release records the identity and validation confirms it is what is running.

**Background**

- Given a project bootstrapped with "aa init"
- And a pipeline written by "/aa-ops-setup-pipeline"

## Scenarios

<a id="ldl:F-018:scenario:F-018-01"></a>

### F-018-01 · The pipeline builds once and promotes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-01

**Tags**  @G-47

- When a commit is merged to the default branch
- Then the pipeline runs the root pack script once
- And the artifact is given an immutable identity tied to the commit
- And each deploy stage deploys that identity
- And no deploy stage runs a build

<a id="ldl:F-018:scenario:F-018-02"></a>

### F-018-02 · Configuration is supplied at deploy time

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-02

**Tags**  @G-47

- Given the artifact has been deployed to a test environment
- When the same artifact is deployed to production
- Then the production configuration comes from the committed template for that environment
- And the artifact's identity is unchanged
- And no environment value is baked into the artifact

<a id="ldl:F-018:scenario:F-018-03"></a>

### F-018-03 · The release records the identity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-03

**Tags**  @G-47

- When "/aa-rel-prepare-release" assembles the release
- Then the release names the artifact identity that was tested
- And "/aa-rel-release" deploys that identity and records it
- And the deployment record names the identity, not a tag that could be rebuilt

<a id="ldl:F-018:scenario:F-018-04"></a>

### F-018-04 · Validation confirms what is running

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-04

**Tags**  @G-47

- When "/aa-ops-validate-production" runs after a release
- Then it reads the identity of the running artifact
- And it confirms the identity matches the one the release named
- And a mismatch is an incident, not a note

<a id="ldl:F-018:scenario:F-018-05"></a>

### F-018-05 · Rollback returns to a previous identity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-05

**Tags**  @G-47

- Given a release that failed verification in production
- When "/aa-rel-rollback" runs
- Then it deploys the previous known-good identity
- And it does not rebuild the previous tag
- And the rollback record names the identity restored

<a id="ldl:F-018:scenario:F-018-06"></a>

### F-018-06 · A pipeline that rebuilds per environment is corrected

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-06

- Given a pipeline with a build stage for each environment
- When "/aa-ops-setup-pipeline" reviews it
- Then it restructures the pipeline to one build stage and promoting deploy stages
- And the deployment strategy documentation explains the change

<a id="ldl:F-018:scenario:F-018-07"></a>

### F-018-07 · A platform that forces a rebuild is a recorded exception

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-07

- Given a deployment platform that can only deploy from a build it performs
- When "/aa-ops-setup-pipeline" configures it
- Then a decision record explains the constraint and how the built output is verified to match
- And the exception is limited to that platform

<a id="ldl:F-018:scenario:F-018-08"></a>

### F-018-08 · Health reports a rebuild in the promotion path

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/build-once-promote.md#F-018-08

**Tags**  @R-38

- Given a deploy stage for a later environment runs a build
- When "/aa-fw-health" runs
- Then R-38 is reported as unmet with the stage named

## Relationships

<a id="ldl:F-018:relationship:O-24-F-018-01"></a>

### O-24-F-018-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-01](#ldl:F-018:scenario:F-018-01)

<a id="ldl:F-018:relationship:O-06-F-018-01"></a>

### O-06-F-018-01

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-01](#ldl:F-018:scenario:F-018-01)

<a id="ldl:F-018:relationship:O-11-F-018-01"></a>

### O-11-F-018-01

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-01](#ldl:F-018:scenario:F-018-01)

<a id="ldl:F-018:relationship:O-24-F-018-02"></a>

### O-24-F-018-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-02](#ldl:F-018:scenario:F-018-02)

<a id="ldl:F-018:relationship:O-06-F-018-02"></a>

### O-06-F-018-02

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-02](#ldl:F-018:scenario:F-018-02)

<a id="ldl:F-018:relationship:O-11-F-018-02"></a>

### O-11-F-018-02

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-02](#ldl:F-018:scenario:F-018-02)

<a id="ldl:F-018:relationship:O-24-F-018-03"></a>

### O-24-F-018-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-03](#ldl:F-018:scenario:F-018-03)

<a id="ldl:F-018:relationship:O-06-F-018-03"></a>

### O-06-F-018-03

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-03](#ldl:F-018:scenario:F-018-03)

<a id="ldl:F-018:relationship:O-11-F-018-03"></a>

### O-11-F-018-03

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-03](#ldl:F-018:scenario:F-018-03)

<a id="ldl:F-018:relationship:O-24-F-018-04"></a>

### O-24-F-018-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-04](#ldl:F-018:scenario:F-018-04)

<a id="ldl:F-018:relationship:O-06-F-018-04"></a>

### O-06-F-018-04

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-04](#ldl:F-018:scenario:F-018-04)

<a id="ldl:F-018:relationship:O-11-F-018-04"></a>

### O-11-F-018-04

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-04](#ldl:F-018:scenario:F-018-04)

<a id="ldl:F-018:relationship:O-24-F-018-05"></a>

### O-24-F-018-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-05](#ldl:F-018:scenario:F-018-05)

<a id="ldl:F-018:relationship:O-06-F-018-05"></a>

### O-06-F-018-05

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-05](#ldl:F-018:scenario:F-018-05)

<a id="ldl:F-018:relationship:O-11-F-018-05"></a>

### O-11-F-018-05

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-05](#ldl:F-018:scenario:F-018-05)

<a id="ldl:F-018:relationship:O-24-F-018-06"></a>

### O-24-F-018-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-06](#ldl:F-018:scenario:F-018-06)

<a id="ldl:F-018:relationship:O-06-F-018-06"></a>

### O-06-F-018-06

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-06](#ldl:F-018:scenario:F-018-06)

<a id="ldl:F-018:relationship:O-11-F-018-06"></a>

### O-11-F-018-06

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-06](#ldl:F-018:scenario:F-018-06)

<a id="ldl:F-018:relationship:O-24-F-018-07"></a>

### O-24-F-018-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-07](#ldl:F-018:scenario:F-018-07)

<a id="ldl:F-018:relationship:O-06-F-018-07"></a>

### O-06-F-018-07

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-07](#ldl:F-018:scenario:F-018-07)

<a id="ldl:F-018:relationship:O-11-F-018-07"></a>

### O-11-F-018-07

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-07](#ldl:F-018:scenario:F-018-07)

<a id="ldl:F-018:relationship:O-24-F-018-08"></a>

### O-24-F-018-08

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-018#scenario/F-018-08](#ldl:F-018:scenario:F-018-08)

<a id="ldl:F-018:relationship:O-06-F-018-08"></a>

### O-06-F-018-08

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-018#scenario/F-018-08](#ldl:F-018:scenario:F-018-08)

<a id="ldl:F-018:relationship:O-11-F-018-08"></a>

### O-11-F-018-08

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-018#scenario/F-018-08](#ldl:F-018:scenario:F-018-08)
