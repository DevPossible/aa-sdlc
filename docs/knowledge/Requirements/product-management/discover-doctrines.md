<!-- Generated from ldl/requirements/product-management/discover-doctrines.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-discover-doctrines proposes doctrines from what the project already shows · F-091

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `e5df82485be9f898c13878a4de22c23b2b3dd22f97cddcde10bbac0a64fcead7`

## Feature

<a id="ldl:F-091:feature:F-091"></a>

### F-091

**Output path**  product-management/discover-doctrines.feature

**Tags**  @agent · @product-management · @O-28

**Description**  Read an existing product's code, documents, decision records, knowledge base pages, and<br>tickets, and propose a mission, who it is for, candidate doctrines, and non-goals, each with<br>the evidence it was drawn from. It proposes; it writes no doctrine and assigns no id.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base
- And the product has no doctrines page

## Scenarios

<a id="ldl:F-091:scenario:F-091-01"></a>

### F-091-01 · Every proposal names its evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-01

**Tags**  @G-58

- Given a repository with a README, decision records, and code, and a ticket project with epics
- When I run "/aa-pd-discover-doctrines"
- Then it proposes a mission, who the product is for, candidate doctrines, and non-goals
- And each proposal names the file, decision record, page, or ticket it was drawn from
- And each proposal is marked stated or inferred

<a id="ldl:F-091:scenario:F-091-02"></a>

### F-091-02 · Non-goals come from what was deliberately left out

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-02

- Given a decision record that rejected an option and tickets closed as out of scope
- When I run "/aa-pd-discover-doctrines"
- Then the proposed non-goals cite that decision record and those tickets

<a id="ldl:F-091:scenario:F-091-03"></a>

### F-091-03 · Contradictions are listed, not resolved

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-03

**Tags**  @G-16

- Given the README states an aim that the code contradicts
- When I run "/aa-pd-discover-doctrines"
- Then the proposal lists the contradiction with the evidence on both sides
- And neither side is proposed as a doctrine

<a id="ldl:F-091:scenario:F-091-04"></a>

### F-091-04 · It writes no doctrine

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-04

- When "/aa-pd-discover-doctrines" finishes
- Then no doctrines page was created or changed
- And no D-nn id was assigned
- And it recommends "/aa-pd-define-doctrines" to adopt the proposal

<a id="ldl:F-091:scenario:F-091-05"></a>

### F-091-05 · With an anchor ticket the proposal is written on it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-05

**Tags**  @G-12

- Given a ticket for writing the product's doctrines
- When I run "/aa-pd-discover-doctrines" with the ticket id
- Then the proposal is written on the ticket

<a id="ldl:F-091:scenario:F-091-06"></a>

### F-091-06 · A blank project has nothing to discover

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/discover-doctrines.md#F-091-06

- Given a blank repository and an empty ticket project
- When I run "/aa-pd-discover-doctrines"
- Then it says there was nothing to read
- And it recommends "/aa-pd-define-doctrines", which asks

## Relationships

<a id="ldl:F-091:relationship:O-28-F-091-01"></a>

### O-28-F-091-01

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-01](#ldl:F-091:scenario:F-091-01)

<a id="ldl:F-091:relationship:O-28-F-091-02"></a>

### O-28-F-091-02

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-02](#ldl:F-091:scenario:F-091-02)

<a id="ldl:F-091:relationship:O-28-F-091-03"></a>

### O-28-F-091-03

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-03](#ldl:F-091:scenario:F-091-03)

<a id="ldl:F-091:relationship:O-28-F-091-04"></a>

### O-28-F-091-04

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-04](#ldl:F-091:scenario:F-091-04)

<a id="ldl:F-091:relationship:O-28-F-091-05"></a>

### O-28-F-091-05

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-05](#ldl:F-091:scenario:F-091-05)

<a id="ldl:F-091:relationship:O-28-F-091-06"></a>

### O-28-F-091-06

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-091#scenario/F-091-06](#ldl:F-091:scenario:F-091-06)
