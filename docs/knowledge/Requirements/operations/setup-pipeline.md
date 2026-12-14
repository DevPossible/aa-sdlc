<!-- Generated from ldl/requirements/operations/setup-pipeline.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ops-setup-pipeline builds the path from a merged change to production · F-050

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `9c140c6eadcd059cdb2321c173b8b458b58ef33b10b8c08372e8a4cf59d950dd`

## Feature

<a id="ldl:F-050:feature:F-050"></a>

### F-050

**Output path**  operations/setup-pipeline.feature

**Tags**  @agent · @operations · @O-06 · @O-11 · @O-16 · @O-17 · @O-21 · @O-24 · @O-25

**Description**  The pipeline calls the root scripts and holds no logic of its own, runs every test tier and the<br>lint stage, builds one artifact with an immutable identity and deploys that identity to every<br>environment with the environment's settings supplied at deploy time, and documents the<br>deployment strategy and how rollback works for it.

**Background**

- Given a project bootstrapped with "aa init"
- And working root scripts and infrastructure code with one configuration template per environment

## Scenarios

<a id="ldl:F-050:scenario:F-050-01"></a>

### F-050-01 · Every stage is a root script call that ran locally first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-01

- When "/aa-ops-setup-pipeline" runs
- Then each stage calls a script or command in the repository with the same arguments it takes locally
- And each of those calls was run locally and its output quoted before the configuration was written
- And no logic lives in the pipeline configuration

<a id="ldl:F-050:scenario:F-050-02"></a>

### F-050-02 · Every test tier runs and any failure fails the run

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-02

- When "/aa-ops-setup-pipeline" writes the test stages
- Then there is a stage for the unit, integration, and end-to-end tiers
- And a failure in any tier fails the run
- And a stage that is skipped carries a recorded reason

<a id="ldl:F-050:scenario:F-050-03"></a>

### F-050-03 · The lint stage is the root build with the lint switch

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-03

- When "/aa-ops-setup-pipeline" writes the lint stage
- Then the stage runs the root build with the lint switch
- And a finding fails the run rather than being suppressed

<a id="ldl:F-050:scenario:F-050-04"></a>

### F-050-04 · One artifact is built once and promoted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-04

- When "/aa-ops-setup-pipeline" writes the deploy stages
- Then the pack stage runs once per commit and gives the artifact an immutable identity
- And every deploy stage deploys that identity
- And no deploy stage builds

<a id="ldl:F-050:scenario:F-050-05"></a>

### F-050-05 · Environment settings are supplied at deploy time

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-05

- When "/aa-ops-setup-pipeline" writes the deploy stages
- Then each deploy stage supplies the environment's settings from its committed template
- And secrets come from the pipeline's secret store and none is committed

<a id="ldl:F-050:scenario:F-050-06"></a>

### F-050-06 · The branches the pipeline deploys from are protected

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-06

- When "/aa-ops-setup-pipeline" configures branch protection
- Then a deploy cannot start from an unreviewed change
- And no bypass flag is used on the protection
- And any protection the source control tool cannot express is recorded in the strategy document

<a id="ldl:F-050:scenario:F-050-07"></a>

### F-050-07 · The deployment strategy is documented with its rollback

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-07

- When "/aa-ops-setup-pipeline" finishes
- Then a document in the documents folder states the deployment strategy
- And it says how rollback returns to a previous artifact identity rather than a rebuilt tag

<a id="ldl:F-050:scenario:F-050-08"></a>

### F-050-08 · A failing stage is reproduced locally before anything changes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-08

- Given a stage fails on the first pipeline run
- When "/aa-ops-setup-pipeline" handles it
- Then the same script is run locally with the same arguments before anything is changed
- And nothing is suppressed to reach green

<a id="ldl:F-050:scenario:F-050-09"></a>

### F-050-09 · The change is staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/setup-pipeline.md#F-050-09

- When "/aa-ops-setup-pipeline" finishes
- Then the pipeline configuration, the strategy document, and any script changes are staged as one change set with a Conventional Commit message
- And no commit is made unless the user asked for it
- And the ticket records what was produced, the run that proved it, and what remains

## Relationships

<a id="ldl:F-050:relationship:O-06-F-050-01"></a>

### O-06-F-050-01

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-11-F-050-01"></a>

### O-11-F-050-01

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-16-F-050-01"></a>

### O-16-F-050-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-17-F-050-01"></a>

### O-17-F-050-01

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-21-F-050-01"></a>

### O-21-F-050-01

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-24-F-050-01"></a>

### O-24-F-050-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-25-F-050-01"></a>

### O-25-F-050-01

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-01](#ldl:F-050:scenario:F-050-01)

<a id="ldl:F-050:relationship:O-06-F-050-02"></a>

### O-06-F-050-02

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-11-F-050-02"></a>

### O-11-F-050-02

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-16-F-050-02"></a>

### O-16-F-050-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-17-F-050-02"></a>

### O-17-F-050-02

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-21-F-050-02"></a>

### O-21-F-050-02

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-24-F-050-02"></a>

### O-24-F-050-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-25-F-050-02"></a>

### O-25-F-050-02

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-02](#ldl:F-050:scenario:F-050-02)

<a id="ldl:F-050:relationship:O-06-F-050-03"></a>

### O-06-F-050-03

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-11-F-050-03"></a>

### O-11-F-050-03

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-16-F-050-03"></a>

### O-16-F-050-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-17-F-050-03"></a>

### O-17-F-050-03

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-21-F-050-03"></a>

### O-21-F-050-03

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-24-F-050-03"></a>

### O-24-F-050-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-25-F-050-03"></a>

### O-25-F-050-03

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-03](#ldl:F-050:scenario:F-050-03)

<a id="ldl:F-050:relationship:O-06-F-050-04"></a>

### O-06-F-050-04

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-11-F-050-04"></a>

### O-11-F-050-04

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-16-F-050-04"></a>

### O-16-F-050-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-17-F-050-04"></a>

### O-17-F-050-04

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-21-F-050-04"></a>

### O-21-F-050-04

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-24-F-050-04"></a>

### O-24-F-050-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-25-F-050-04"></a>

### O-25-F-050-04

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-04](#ldl:F-050:scenario:F-050-04)

<a id="ldl:F-050:relationship:O-06-F-050-05"></a>

### O-06-F-050-05

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-11-F-050-05"></a>

### O-11-F-050-05

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-16-F-050-05"></a>

### O-16-F-050-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-17-F-050-05"></a>

### O-17-F-050-05

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-21-F-050-05"></a>

### O-21-F-050-05

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-24-F-050-05"></a>

### O-24-F-050-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-25-F-050-05"></a>

### O-25-F-050-05

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-05](#ldl:F-050:scenario:F-050-05)

<a id="ldl:F-050:relationship:O-06-F-050-06"></a>

### O-06-F-050-06

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-11-F-050-06"></a>

### O-11-F-050-06

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-16-F-050-06"></a>

### O-16-F-050-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-17-F-050-06"></a>

### O-17-F-050-06

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-21-F-050-06"></a>

### O-21-F-050-06

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-24-F-050-06"></a>

### O-24-F-050-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-25-F-050-06"></a>

### O-25-F-050-06

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-06](#ldl:F-050:scenario:F-050-06)

<a id="ldl:F-050:relationship:O-06-F-050-07"></a>

### O-06-F-050-07

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-11-F-050-07"></a>

### O-11-F-050-07

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-16-F-050-07"></a>

### O-16-F-050-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-17-F-050-07"></a>

### O-17-F-050-07

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-21-F-050-07"></a>

### O-21-F-050-07

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-24-F-050-07"></a>

### O-24-F-050-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-25-F-050-07"></a>

### O-25-F-050-07

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-07](#ldl:F-050:scenario:F-050-07)

<a id="ldl:F-050:relationship:O-06-F-050-08"></a>

### O-06-F-050-08

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-11-F-050-08"></a>

### O-11-F-050-08

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-16-F-050-08"></a>

### O-16-F-050-08

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-17-F-050-08"></a>

### O-17-F-050-08

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-21-F-050-08"></a>

### O-21-F-050-08

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-24-F-050-08"></a>

### O-24-F-050-08

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-25-F-050-08"></a>

### O-25-F-050-08

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-08](#ldl:F-050:scenario:F-050-08)

<a id="ldl:F-050:relationship:O-06-F-050-09"></a>

### O-06-F-050-09

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-11-F-050-09"></a>

### O-11-F-050-09

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-16-F-050-09"></a>

### O-16-F-050-09

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-17-F-050-09"></a>

### O-17-F-050-09

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-21-F-050-09"></a>

### O-21-F-050-09

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-24-F-050-09"></a>

### O-24-F-050-09

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)

<a id="ldl:F-050:relationship:O-25-F-050-09"></a>

### O-25-F-050-09

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-050#scenario/F-050-09](#ldl:F-050:scenario:F-050-09)
