<!-- Generated from ldl/requirements/framework/new-discipline.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-internal-new-discipline adds a discipline that can be reviewed on day one · F-029

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f88713a288c387cc5bbcdbf50c0047c7d3ed5d50bb312abe23b0e76d080e4296`

## Feature

<a id="ldl:F-029:feature:F-029"></a>

### F-029

**Output path**  framework/new-discipline.feature

**Tags**  @framework · @agent · @fw · @T-13

**Description**  A discipline with no steps, no code, or no boundaries cannot be reviewed or installed. The<br>command creates all of it together.

**Background**

- Given I am in the aa-sdlc repository

## Scenarios

<a id="ldl:F-029:scenario:F-029-01"></a>

### F-029-01 · Add a discipline with one step

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-discipline.md#F-029-01

- When I run "/aa-internal-new-discipline" with a name, a code, an SDLC position, bounded responsibilities, and one step
- Then workflow/disciplines/&lt;id&gt;.yaml exists with purpose, owns, does\_not\_own, hands\_off\_to, steps, and tenets
- And the step exists with its command, skill scaffold, and scenarios
- And a skills subfolder for the discipline exists with a README

<a id="ldl:F-029:scenario:F-029-02"></a>

### F-029-02 · The code must be unused

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-discipline.md#F-029-02

- Given the proposed code is already used by another discipline
- When I run "/aa-internal-new-discipline"
- Then it refuses the code and lists the codes in use

<a id="ldl:F-029:scenario:F-029-03"></a>

### F-029-03 · Neighbouring boundaries are updated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-discipline.md#F-029-03

- Given the new discipline takes ownership of work another discipline listed under owns
- When I run "/aa-internal-new-discipline"
- Then the other discipline's owns, does\_not\_own, or hands\_off\_to is updated in the same change

<a id="ldl:F-029:scenario:F-029-04"></a>

### F-029-04 · A role from one organisation's chart is redirected

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-discipline.md#F-029-04

- Given the proposal describes a role that exists only in large organisations
- When I run "/aa-internal-new-discipline"
- Then it explains that a discipline is a kind of work, not a headcount
- And it redirects to "/aa-fw-extend" for a process pack

<a id="ldl:F-029:scenario:F-029-05"></a>

### F-029-05 · Documents and review are updated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-discipline.md#F-029-05

- When "/aa-internal-new-discipline" finishes
- Then the design's disciplines table, the vocabulary's discipline list, and the review plan include it
- And the discipline review regenerates and the unit tier passes
