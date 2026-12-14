<!-- Generated from ldl/requirements/product-management/amend-doctrines.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-amend-doctrines changes one doctrine, from evidence, with a record · F-088

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `5ccfaf69b949932e9b4fcc8b06f40281f717d682fc7410ae400fd1fa4d521afc`

## Feature

<a id="ldl:F-088:feature:F-088"></a>

### F-088

**Output path**  product-management/amend-doctrines.feature

**Tags**  @agent · @product-management · @O-28 · @O-18

**Description**  Add, change, or retire one doctrine or non-goal, from evidence, with a decision record that<br>states it before and after and what it invalidates. Ids are permanent: a new doctrine takes<br>the next free id, a changed one keeps its id, and a retired one is marked and kept.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base
- And the product's doctrines page holds doctrines D-01 to D-04

## Scenarios

<a id="ldl:F-088:scenario:F-088-01"></a>

### F-088-01 · A new doctrine takes the next free id

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/amend-doctrines.md#F-088-01

**Tags**  @G-58

- When "/aa-pd-amend-doctrines" adds a doctrine and I confirm it
- Then the new doctrine is D-05
- And a decision record states the evidence, the options considered, and the consequences
- And the page links the record beside the doctrine

<a id="ldl:F-088:scenario:F-088-02"></a>

### F-088-02 · A retired doctrine keeps its id

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/amend-doctrines.md#F-088-02

**Tags**  @G-58

- When "/aa-pd-amend-doctrines" retires D-02 and I confirm it
- Then D-02 is marked retired and still on the page
- And no later doctrine is renumbered
- And the decision record that retired it is linked

<a id="ldl:F-088:scenario:F-088-03"></a>

### F-088-03 · What the amendment invalidates is raised, not changed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/amend-doctrines.md#F-088-03

- Given open tickets and approved scenarios cite D-03
- When "/aa-pd-amend-doctrines" changes D-03 and I confirm it
- Then the decision record lists each item that cited D-03 and whether it still holds
- And each item that no longer holds gets a question on its ticket
- And none of those items is changed by this step

<a id="ldl:F-088:scenario:F-088-04"></a>

### F-088-04 · Convenience is not evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/amend-doctrines.md#F-088-04

**Tags**  @G-57

- Given the only reason given for changing D-01 is that a requirement in hand conflicts with it
- When I run "/aa-pd-amend-doctrines"
- Then it says the change has no evidence beyond the requirement
- And it recommends changing the requirement instead
- And it changes no doctrine unless I still confirm the amendment

<a id="ldl:F-088:scenario:F-088-05"></a>

### F-088-05 · Nothing is written before I confirm

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/amend-doctrines.md#F-088-05

**Tags**  @T-06

- When "/aa-pd-amend-doctrines" proposes an amendment and I decline it
- Then the doctrines page is unchanged
- And no decision record is written

## Relationships

<a id="ldl:F-088:relationship:O-28-F-088-01"></a>

### O-28-F-088-01

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-088#scenario/F-088-01](#ldl:F-088:scenario:F-088-01)

<a id="ldl:F-088:relationship:O-18-F-088-01"></a>

### O-18-F-088-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-088#scenario/F-088-01](#ldl:F-088:scenario:F-088-01)

<a id="ldl:F-088:relationship:O-28-F-088-02"></a>

### O-28-F-088-02

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-088#scenario/F-088-02](#ldl:F-088:scenario:F-088-02)

<a id="ldl:F-088:relationship:O-18-F-088-02"></a>

### O-18-F-088-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-088#scenario/F-088-02](#ldl:F-088:scenario:F-088-02)

<a id="ldl:F-088:relationship:O-28-F-088-03"></a>

### O-28-F-088-03

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-088#scenario/F-088-03](#ldl:F-088:scenario:F-088-03)

<a id="ldl:F-088:relationship:O-18-F-088-03"></a>

### O-18-F-088-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-088#scenario/F-088-03](#ldl:F-088:scenario:F-088-03)

<a id="ldl:F-088:relationship:O-28-F-088-04"></a>

### O-28-F-088-04

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-088#scenario/F-088-04](#ldl:F-088:scenario:F-088-04)

<a id="ldl:F-088:relationship:O-18-F-088-04"></a>

### O-18-F-088-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-088#scenario/F-088-04](#ldl:F-088:scenario:F-088-04)

<a id="ldl:F-088:relationship:O-28-F-088-05"></a>

### O-28-F-088-05

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-088#scenario/F-088-05](#ldl:F-088:scenario:F-088-05)

<a id="ldl:F-088:relationship:O-18-F-088-05"></a>

### O-18-F-088-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-088#scenario/F-088-05](#ldl:F-088:scenario:F-088-05)
