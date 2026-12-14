<!-- Generated from ldl/requirements/framework/pipeline-runs-locally.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Every pipeline step runs locally, exactly · F-036

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `4101d487104b77aac162f32d85f8118c8db6908a814b609b79a92361e6bcbc75`

## Feature

<a id="ldl:F-036:feature:F-036"></a>

### F-036

**Output path**  framework/pipeline-runs-locally.feature

**Tags**  @framework · @agent · @O-11 · @O-06 · @T-07 · @T-13

**Description**  Every step the delivery pipeline performs can be reproduced exactly on any machine, from the<br>command line or a local tool, with the same script, the same arguments, and the same inputs.<br>The pipeline calls scripts that live in the repository and holds no logic of its own. A step<br>that exists only in the pipeline is a defect.

**Background**

- Given a project bootstrapped with "aa init"
- And root scripts for initialize, build, test, and pack

## Scenarios

<a id="ldl:F-036:scenario:F-036-01"></a>

### F-036-01 · The pipeline calls the root scripts

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/pipeline-runs-locally.md#F-036-01

**Tags**  @G-29

- When "/aa-ops-setup-pipeline" writes the pipeline configuration
- Then every stage calls a root script or a command committed to the repository
- And each call uses the same arguments a person would use locally
- And no stage contains logic beyond the call

<a id="ldl:F-036:scenario:F-036-02"></a>

### F-036-02 · A pipeline failure is reproduced locally before it is fixed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/pipeline-runs-locally.md#F-036-02

**Tags**  @G-29

- Given a pipeline stage has failed
- When "/aa-dev-fix-bug" or "/aa-dev-finish-branch" addresses the failure
- Then the same script is run locally with the same arguments
- And the local run shows the same failure
- And the fix is proven by the local run before anything is pushed

<a id="ldl:F-036:scenario:F-036-03"></a>

### F-036-03 · Logic found only in the pipeline is moved out

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/pipeline-runs-locally.md#F-036-03

**Tags**  @G-29

- Given a stage in the pipeline configuration contains logic that exists nowhere else
- When "/aa-ops-setup-pipeline" or "/aa-dev-setup-environment" reviews the pipeline
- Then the logic is moved into a script in the repository
- And the stage is changed to call that script
- And the script is run locally and its output quoted

<a id="ldl:F-036:scenario:F-036-04"></a>

### F-036-04 · A step that truly cannot run locally is recorded, with a stand-in

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/pipeline-runs-locally.md#F-036-04

- Given a stage depends on a signing key held only by the pipeline
- When "/aa-ops-setup-pipeline" writes the configuration
- Then the stage is recorded as pipeline-only with the reason
- And a local stand-in exercises everything up to the point of difference
- And the deployment strategy documentation names the stand-in

<a id="ldl:F-036:scenario:F-036-05"></a>

### F-036-05 · Health reports steps that exist only in the pipeline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/pipeline-runs-locally.md#F-036-05

**Tags**  @R-24

- Given a stage in the pipeline configuration holds logic of its own
- When "/aa-fw-health" runs
- Then R-24 is reported as unmet with the stage named

## Relationships

<a id="ldl:F-036:relationship:O-11-F-036-01"></a>

### O-11-F-036-01

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-036#scenario/F-036-01](#ldl:F-036:scenario:F-036-01)

<a id="ldl:F-036:relationship:O-06-F-036-01"></a>

### O-06-F-036-01

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-036#scenario/F-036-01](#ldl:F-036:scenario:F-036-01)

<a id="ldl:F-036:relationship:O-11-F-036-02"></a>

### O-11-F-036-02

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-036#scenario/F-036-02](#ldl:F-036:scenario:F-036-02)

<a id="ldl:F-036:relationship:O-06-F-036-02"></a>

### O-06-F-036-02

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-036#scenario/F-036-02](#ldl:F-036:scenario:F-036-02)

<a id="ldl:F-036:relationship:O-11-F-036-03"></a>

### O-11-F-036-03

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-036#scenario/F-036-03](#ldl:F-036:scenario:F-036-03)

<a id="ldl:F-036:relationship:O-06-F-036-03"></a>

### O-06-F-036-03

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-036#scenario/F-036-03](#ldl:F-036:scenario:F-036-03)

<a id="ldl:F-036:relationship:O-11-F-036-04"></a>

### O-11-F-036-04

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-036#scenario/F-036-04](#ldl:F-036:scenario:F-036-04)

<a id="ldl:F-036:relationship:O-06-F-036-04"></a>

### O-06-F-036-04

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-036#scenario/F-036-04](#ldl:F-036:scenario:F-036-04)

<a id="ldl:F-036:relationship:O-11-F-036-05"></a>

### O-11-F-036-05

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-036#scenario/F-036-05](#ldl:F-036:scenario:F-036-05)

<a id="ldl:F-036:relationship:O-06-F-036-05"></a>

### O-06-F-036-05

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-036#scenario/F-036-05](#ldl:F-036:scenario:F-036-05)
