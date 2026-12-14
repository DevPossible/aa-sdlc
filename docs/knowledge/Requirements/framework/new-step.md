<!-- Generated from ldl/requirements/framework/new-step.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-internal-new-step adds a step with all of its plumbing · F-032

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `624099ed5ca07767fa7daf0102ccdcfa0de2c59890ef5e21649e0fd0ed3abecb`

## Feature

<a id="ldl:F-032:feature:F-032"></a>

### F-032

**Output path**  framework/new-step.feature

**Tags**  @framework · @agent · @fw

**Description**  A step is a definition, a command, a skill, scenarios, guidance, and requirements, listed by<br>its discipline and any process. The command creates all of it or none of it.

**Background**

- Given I am in the aa-sdlc repository

## Scenarios

<a id="ldl:F-032:scenario:F-032-01"></a>

### F-032-01 · Add a step to an existing discipline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-01

- When I run "/aa-internal-new-step" with a discipline, a name, artifacts, and guidance
- Then workflow/steps/&lt;step&gt;.yaml exists with a command equal to /aa-&lt;code&gt;-&lt;step&gt;
- And the discipline's steps list includes it
- And a SKILL.md scaffold exists under the discipline's skills folder with matching frontmatter
- And a feature page exists under docs/knowledge/Requirements/&lt;discipline&gt;/
- And its feature file is pulled from it into features/&lt;discipline&gt;/, not written by hand

<a id="ldl:F-032:scenario:F-032-02"></a>

### F-032-02 · The id must be unique across disciplines

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-02

- Given a step with the same id exists in another discipline
- When I run "/aa-internal-new-step"
- Then it refuses the id and names the existing step

<a id="ldl:F-032:scenario:F-032-03"></a>

### F-032-03 · Guidance is promoted only when shared

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-03

- Given a guidance item on the new step is identical to one on an existing step
- When I run "/aa-internal-new-step"
- Then the item gets a G-nn id in docs/guidance.md and both steps cite it
- And guidance unique to the new step stays inline

<a id="ldl:F-032:scenario:F-032-04"></a>

### F-032-04 · Tool names are refused in core guidance

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-04

- Given a guidance item names a product
- When I run "/aa-internal-new-step"
- Then it reports the tenet T-01 violation
- And it suggests declaring a requirement category, or moving the step to a plugin

<a id="ldl:F-032:scenario:F-032-05"></a>

### F-032-05 · An anchored step reads first and updates last

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-05

- Given the step's anchor is required
- When "/aa-internal-new-step" writes the skill scaffold
- Then the skill body begins with reading the anchor ticket and ends with updating it

<a id="ldl:F-032:scenario:F-032-06"></a>

### F-032-06 · The validator gates the addition

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-06

- Given the new step would fail "scripts/Test-WorkflowStructure.ps1"
- When I run "/aa-internal-new-step"
- Then the step is not added
- And each validator problem is reported with its file

<a id="ldl:F-032:scenario:F-032-07"></a>

### F-032-07 · A step for authoring the framework is internal

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-step.md#F-032-07

- Given the step is only meant to be run in the aa-sdlc repository
- When I run "/aa-internal-new-step"
- Then workflow/steps/&lt;step&gt;.yaml is marked internal with a command equal to /aa-internal-&lt;step&gt;
- And the website lists the step on neither the home page nor the methodology page
