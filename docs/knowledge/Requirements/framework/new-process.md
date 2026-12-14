<!-- Generated from ldl/requirements/framework/new-process.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-internal-new-process adds a described, never enforced, process · F-031

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f5a43acf0008f5156a1fe9012036f731012bbde59e9d5594bd2a8ce056581125`

## Feature

<a id="ldl:F-031:feature:F-031"></a>

### F-031

**Output path**  framework/new-process.feature

**Tags**  @framework · @agent · @fw · @T-03

**Description**  A process is an ordering of steps toward a goal. Every step in it still runs alone.

**Background**

- Given I am in the aa-sdlc repository

## Scenarios

<a id="ldl:F-031:scenario:F-031-01"></a>

### F-031-01 · Add a process from existing steps

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-process.md#F-031-01

- When I run "/aa-internal-new-process" with a goal and an ordered list of existing steps
- Then workflow/processes/&lt;id&gt;.yaml exists with the steps in order, process guidance, and an exit condition
- And a feature page under docs/knowledge/Requirements/framework/ shows the process run end to end and any step run alone
- And its feature file is pulled from it into features/, not written by hand

<a id="ldl:F-031:scenario:F-031-02"></a>

### F-031-02 · Missing steps are created first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-process.md#F-031-02

- Given the ordered list names a step that does not exist
- When I run "/aa-internal-new-process"
- Then the step is created as "/aa-internal-new-step" would create it
- And the process is written only after every step exists

<a id="ldl:F-031:scenario:F-031-03"></a>

### F-031-03 · Gating steps are refused

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-process.md#F-031-03

- Given the proposal includes a step whose only purpose is to check that an earlier step ran
- When I run "/aa-internal-new-process"
- Then it removes or refuses the gating step and cites tenet T-03

<a id="ldl:F-031:scenario:F-031-04"></a>

### F-031-04 · The exit condition is checkable

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-process.md#F-031-04

- When "/aa-internal-new-process" writes the exit condition
- Then the condition names artifacts or states a person or "/aa-fw-health" could verify
