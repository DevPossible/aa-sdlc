<!-- Generated from ldl/requirements/framework/checkpoint-full-suite.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Checkpoint full-suite policy · F-094

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `7ba4ac3f2556759bcf0d74225726cefc8a29e8c85f4185d998d4f03e9454868a`

## Feature

<a id="ldl:F-094:feature:F-094"></a>

### F-094

**Output path**  framework/checkpoint-full-suite.feature

**Tags**  @framework · @agent · @O-29 · @G-04 · @G-59 · @AP-413

**Description**  The default is a full suite at every branch finish. A project may explicitly choose scoped<br>merge gates with full-suite checkpoints on its integration branch. A checkpoint changes when<br>the full run is owed; it does not change what full means or replace release and exposure gates.

## Scenarios

<a id="ldl:F-094:scenario:F-094-01"></a>

### F-094-01 · Default branch finish keeps the full suite

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-01

- Given testing.fullSuite is absent, its mode is absent, or its mode is per-branch
- When "/aa-dev-finish-branch" verifies the branch as it will be merged
- Then full build, lint, provenance and every test tier are required

<a id="ldl:F-094:scenario:F-094-02"></a>

### F-094-02 · Checkpoint branch finish proves the scoped merge gate

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-02

- Given testing.fullSuite selects checkpoint with an integration branch, perMerge gates and checkpointBefore events
- When "/aa-dev-finish-branch" verifies a merge into that integration branch
- Then it runs build, lint, smoke and the changed components' suites on the candidate as it will be merged
- And it also runs the suites pinning every changed public API, schema or shared kernel
- And the feature-file provenance check still passes before the merge
- And the ticket or linked durable record names the scoped results, integration branch and full run owed at the next checkpoint

<a id="ldl:F-094:scenario:F-094-03"></a>

### F-094-03 · Each configured event requires a full integration-branch checkpoint

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-03

- Given checkpointBefore lists release, exposure and demonstration
- When any listed event is about to occur
- Then full build, lint, provenance and every test tier must pass on the integration-branch candidate for that event
- And changed relevant inputs invalidate earlier proof under G-59
- And the event waits for the full checkpoint and its evidence

<a id="ldl:F-094:scenario:F-094-04"></a>

### F-094-04 · A backstop bounds the time and merges between full runs

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-04

- Given checkpoint mode has a backstop with merges 10 and days 3
- When either bound since the last successful full checkpoint is reached
- Then a full integration-branch checkpoint is due before another merge
- And if no successful full checkpoint is recorded, one is due before the next merge
- And a failed or partial run does not reset either bound

<a id="ldl:F-094:scenario:F-094-05"></a>

### F-094-05 · A failed checkpoint is fixed forward

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-05

**Tags**  @O-23

- Given a full integration-branch checkpoint fails
- When work continues
- Then the failure and affected claims remain recorded and the event remains unproven
- And the cause is fixed forward on the integration branch and the affected proof is rerun
- And a flaky test gets a defect ticket and distinguishing experiment, never retry-to-green

<a id="ldl:F-094:scenario:F-094-06"></a>

### F-094-06 · Scoped success is never called a full run

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-06

- Given only the scoped merge gate passed under checkpoint mode
- When the evidence is reported
- Then it names the candidate, what actually ran, actual results and the outstanding full checkpoint
- And it never labels the partial run full or claims release or installed exposure acceptance

<a id="ldl:F-094:scenario:F-094-07"></a>

### F-094-07 · Configuration cannot weaken the mandatory merge gate

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-07

- Given a checkpoint config omits build, lint, smoke or changed-components from perMerge
- When it is validated against the config schema
- Then validation fails and names the invalid configuration
- And unknown modes, empty event lists and nonpositive backstop bounds also fail

<a id="ldl:F-094:scenario:F-094-08"></a>

### F-094-08 · Policy survives config loading writing and scope merging

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-08

- Given an enterprise config selects checkpoint and a project config selects per-branch
- When the CLI loads, merges and writes the config
- Then the later scope replaces the entire testing.fullSuite policy
- And unrelated config writes preserve every configured policy field
- And an absent policy leaves the per-branch default in force

<a id="ldl:F-094:scenario:F-094-09"></a>

### F-094-09 · Release and exposure retain their existing gates

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-09

- Given a project opts into checkpoint mode
- When it prepares a release or exposes an installed artifact
- Then existing full-suite, artifact identity, independent acceptance and authorization gates still apply
- And omitting release or exposure from checkpointBefore does not waive those gates

<a id="ldl:F-094:scenario:F-094-10"></a>

### F-094-10 · A merge outside the integration branch retains the default gate

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/checkpoint-full-suite.md#F-094-10

- Given checkpoint mode names develop as the integration branch
- When "/aa-dev-finish-branch" verifies a merge targeting a different branch
- Then full build, lint, provenance and every test tier remain required
- And a missing or malformed checkpoint policy cannot justify deferred proof

## Relationships

<a id="ldl:F-094:relationship:establish-checkpoints"></a>

### establish-checkpoints

aa-sdlc/framework@1.0.0#decision/ADR22 → establishes → aa-sdlc/framework@1.0.0#policy/O-29

<a id="ldl:F-094:relationship:govern-F-094-01"></a>

### govern-F-094-01

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-01](#ldl:F-094:scenario:F-094-01)

<a id="ldl:F-094:relationship:govern-F-094-02"></a>

### govern-F-094-02

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-02](#ldl:F-094:scenario:F-094-02)

<a id="ldl:F-094:relationship:govern-F-094-03"></a>

### govern-F-094-03

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-03](#ldl:F-094:scenario:F-094-03)

<a id="ldl:F-094:relationship:govern-F-094-04"></a>

### govern-F-094-04

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-04](#ldl:F-094:scenario:F-094-04)

<a id="ldl:F-094:relationship:govern-F-094-05"></a>

### govern-F-094-05

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-05](#ldl:F-094:scenario:F-094-05)

<a id="ldl:F-094:relationship:govern-F-094-06"></a>

### govern-F-094-06

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-06](#ldl:F-094:scenario:F-094-06)

<a id="ldl:F-094:relationship:govern-F-094-07"></a>

### govern-F-094-07

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-07](#ldl:F-094:scenario:F-094-07)

<a id="ldl:F-094:relationship:govern-F-094-08"></a>

### govern-F-094-08

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-08](#ldl:F-094:scenario:F-094-08)

<a id="ldl:F-094:relationship:govern-F-094-09"></a>

### govern-F-094-09

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-09](#ldl:F-094:scenario:F-094-09)

<a id="ldl:F-094:relationship:govern-F-094-10"></a>

### govern-F-094-10

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-094#scenario/F-094-10](#ldl:F-094:scenario:F-094-10)
