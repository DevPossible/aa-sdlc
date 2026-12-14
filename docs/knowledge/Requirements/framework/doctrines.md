<!-- Generated from ldl/requirements/framework/doctrines.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Every product has doctrines, and every requirement is checked against them · F-087

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `434c8d6425573c31a906cbb6f702df8e163bba630a4c9c134d7208c98ff0fd5f`

## Feature

<a id="ldl:F-087:feature:F-087"></a>

### F-087

**Output path**  framework/doctrines.feature

**Tags**  @framework · @agent · @O-28 · @O-18 · @T-03 · @T-07

**Description**  Every product has one set of doctrines on a page in the Overview section of its knowledge base:<br>a one-sentence mission, who the product is for, a small number of doctrines each with a<br>permanent D-nn id, and its non-goals. Outcomes, scenarios, architecture, decision records, the<br>order of the backlog, and merge requests are checked against them and cite the doctrine they<br>serve or are bounded by. A conflict is never absorbed silently: the work changes, or the<br>doctrines are amended from evidence with a decision record. No step blocks when there are none.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base

## Scenarios

<a id="ldl:F-087:scenario:F-087-01"></a>

### F-087-01 · An outcome cites the doctrine it serves

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/doctrines.md#F-087-01

**Tags**  @G-57

- Given the product's doctrines page holds a mission, doctrines D-01 to D-04, and non-goals
- When "/aa-pd-define-outcome" writes the anchor epic
- Then the epic names the doctrines its outcome serves by their ids
- And the epic says it conflicts with no doctrine or non-goal

<a id="ldl:F-087:scenario:F-087-02"></a>

### F-087-02 · A scenario that conflicts with a non-goal is raised, not absorbed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/doctrines.md#F-087-02

**Tags**  @G-57

- Given the product's doctrines list a non-goal
- And a stakeholder asks for a behaviour the non-goal excludes
- When "/aa-ba-refine-requirements" refines the scenario for it
- Then it names the non-goal and the conflict on the ticket
- And it does not mark the scenario Approved until the user decides to change the scenario or to propose an amendment

<a id="ldl:F-087:scenario:F-087-03"></a>

### F-087-03 · A conflicting decision is checked the same way

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/doctrines.md#F-087-03

**Tags**  @G-57

- Given the product's doctrines include a doctrine that a proposed technical option contradicts
- When "/aa-ta-decide" records the decision
- Then the decision record names the doctrine among the reasons for the option chosen or rejected
- And a choice that contradicts the doctrine is recorded only with an amendment the user agreed to

<a id="ldl:F-087:scenario:F-087-04"></a>

### F-087-04 · The doctrines are amended deliberately, with a record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/doctrines.md#F-087-04

**Tags**  @G-58 · @O-18

- Given feedback from production shows a doctrine no longer describes what the product is for
- When "/aa-pd-iterate" proposes an amendment
- And "/aa-pd-amend-doctrines" makes it once the user agrees
- Then a decision record states what changed in the doctrines and why
- And a new doctrine takes the next free D-nn id
- And a doctrine it replaces is marked retired and keeps its id

<a id="ldl:F-087:scenario:F-087-05"></a>

### F-087-05 · No doctrines does not block a step

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/doctrines.md#F-087-05

**Tags**  @T-03 · @G-57

- Given the product has no doctrines page
- When "/aa-ba-discover" runs for a ticket
- Then it produces its draft scenarios and question log
- And it says the doctrine check was made against nothing

## Relationships

<a id="ldl:F-087:relationship:O-28-F-087-01"></a>

### O-28-F-087-01

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-087#scenario/F-087-01](#ldl:F-087:scenario:F-087-01)

<a id="ldl:F-087:relationship:O-18-F-087-01"></a>

### O-18-F-087-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-087#scenario/F-087-01](#ldl:F-087:scenario:F-087-01)

<a id="ldl:F-087:relationship:O-28-F-087-02"></a>

### O-28-F-087-02

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-087#scenario/F-087-02](#ldl:F-087:scenario:F-087-02)

<a id="ldl:F-087:relationship:O-18-F-087-02"></a>

### O-18-F-087-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-087#scenario/F-087-02](#ldl:F-087:scenario:F-087-02)

<a id="ldl:F-087:relationship:O-28-F-087-03"></a>

### O-28-F-087-03

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-087#scenario/F-087-03](#ldl:F-087:scenario:F-087-03)

<a id="ldl:F-087:relationship:O-18-F-087-03"></a>

### O-18-F-087-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-087#scenario/F-087-03](#ldl:F-087:scenario:F-087-03)

<a id="ldl:F-087:relationship:O-28-F-087-04"></a>

### O-28-F-087-04

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-087#scenario/F-087-04](#ldl:F-087:scenario:F-087-04)

<a id="ldl:F-087:relationship:O-18-F-087-04"></a>

### O-18-F-087-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-087#scenario/F-087-04](#ldl:F-087:scenario:F-087-04)

<a id="ldl:F-087:relationship:O-28-F-087-05"></a>

### O-28-F-087-05

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-087#scenario/F-087-05](#ldl:F-087:scenario:F-087-05)

<a id="ldl:F-087:relationship:O-18-F-087-05"></a>

### O-18-F-087-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-087#scenario/F-087-05](#ldl:F-087:scenario:F-087-05)
