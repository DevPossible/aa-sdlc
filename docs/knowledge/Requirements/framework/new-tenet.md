<!-- Generated from ldl/requirements/framework/new-tenet.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-internal-new-tenet adds a tenet and makes existing content agree with it · F-033

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `8adacf9bd8fb9ca7c03f6928af9ab99324d5a747352f5000d71ef72f771fd241`

## Feature

<a id="ldl:F-033:feature:F-033"></a>

### F-033

**Output path**  framework/new-tenet.feature

**Tags**  @framework · @agent · @fw

**Description**  Tenets are few and govern everything. Adding one means showing it in action and checking<br>that nothing already written contradicts it.

**Background**

- Given I am in the aa-sdlc repository

## Scenarios

<a id="ldl:F-033:scenario:F-033-01"></a>

### F-033-01 · Add a well-formed tenet

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-tenet.md#F-033-01

- When I run "/aa-internal-new-tenet" with a principle and its reasoning
- Then docs/tenets.md gains an entry with the next T-nn id
- And the grouping sentence and every tenet range in the docs are updated
- And a feature page under docs/knowledge/Requirements/framework/ shows the principle applied in at least three situations
- And its feature file is pulled from it into features/, not written by hand

<a id="ldl:F-033:scenario:F-033-02"></a>

### F-033-02 · Redirect what is not a tenet

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-tenet.md#F-033-02

- Given the statement is about how to perform a step, or chooses between alternatives
- When I run "/aa-internal-new-tenet"
- Then it says whether the statement is guidance or an opinion
- And it redirects to the right place instead of adding a tenet

<a id="ldl:F-033:scenario:F-033-03"></a>

### F-033-03 · Existing content is checked for conflicts

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-tenet.md#F-033-03

- Given an existing opinion or guidance item contradicts the new tenet
- When I run "/aa-internal-new-tenet"
- Then the contradiction is named
- And it is resolved in the same change, or the tenet is not added

<a id="ldl:F-033:scenario:F-033-04"></a>

### F-033-04 · Governed disciplines and steps cite it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-tenet.md#F-033-04

- When "/aa-internal-new-tenet" finishes
- Then every discipline or step the tenet governs lists it under tenets
- And the unit tier passes and the discipline review regenerates
