<!-- Generated from ldl/requirements/product-management/check-doctrines.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-check-doctrines reports what conflicts with the doctrines · F-089

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `53b5900e8ce2362178574bb24de462a2b8fd0bfb2c293c776fc80bb3403d8264`

## Feature

<a id="ldl:F-089:feature:F-089"></a>

### F-089

**Output path**  product-management/check-doctrines.feature

**Tags**  @agent · @product-management · @O-28 · @T-03

**Description**  Read the doctrines and report every open ticket, approved scenario, and decision record that<br>conflicts with a doctrine or non-goal, the doctrines nothing cites, and the epics that cite no<br>doctrine, with one recommended command per conflict. It changes nothing.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base

## Scenarios

<a id="ldl:F-089:scenario:F-089-01"></a>

### F-089-01 · A conflict is reported as a specific pair

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/check-doctrines.md#F-089-01

**Tags**  @G-57

- Given an open ticket asks for a behaviour a non-goal excludes
- When I run "/aa-pd-check-doctrines"
- Then the report names the ticket, the non-goal, and the sentence in each that disagrees
- And it recommends one command for the conflict with the ticket id

<a id="ldl:F-089:scenario:F-089-02"></a>

### F-089-02 · What nothing cites is reported

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/check-doctrines.md#F-089-02

- Given no ticket, scenario, or decision record cites D-04
- And an open epic cites no doctrine
- When I run "/aa-pd-check-doctrines"
- Then the report lists D-04 as cited by nothing
- And it lists the epic as citing no doctrine

<a id="ldl:F-089:scenario:F-089-03"></a>

### F-089-03 · It changes nothing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/check-doctrines.md#F-089-03

- When "/aa-pd-check-doctrines" finishes with conflicts found
- Then no ticket, page, or decision record was edited, commented on, or transitioned

<a id="ldl:F-089:scenario:F-089-04"></a>

### F-089-04 · An unread source is not reported clean

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/check-doctrines.md#F-089-04

**Tags**  @T-10

- Given the ticket system is out of reach
- When I run "/aa-pd-check-doctrines"
- Then the report says the tickets could not be read and why
- And it still checks the scenarios and decision records

<a id="ldl:F-089:scenario:F-089-05"></a>

### F-089-05 · No doctrines to check against

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/check-doctrines.md#F-089-05

- Given the product has no doctrines page
- When I run "/aa-pd-check-doctrines"
- Then it reports that alone
- And it recommends "/aa-pd-discover-doctrines" for a project with anything to read, or "/aa-pd-define-doctrines" for a new one

## Relationships

<a id="ldl:F-089:relationship:O-28-F-089-01"></a>

### O-28-F-089-01

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-089#scenario/F-089-01](#ldl:F-089:scenario:F-089-01)

<a id="ldl:F-089:relationship:O-28-F-089-02"></a>

### O-28-F-089-02

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-089#scenario/F-089-02](#ldl:F-089:scenario:F-089-02)

<a id="ldl:F-089:relationship:O-28-F-089-03"></a>

### O-28-F-089-03

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-089#scenario/F-089-03](#ldl:F-089:scenario:F-089-03)

<a id="ldl:F-089:relationship:O-28-F-089-04"></a>

### O-28-F-089-04

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-089#scenario/F-089-04](#ldl:F-089:scenario:F-089-04)

<a id="ldl:F-089:relationship:O-28-F-089-05"></a>

### O-28-F-089-05

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-089#scenario/F-089-05](#ldl:F-089:scenario:F-089-05)
