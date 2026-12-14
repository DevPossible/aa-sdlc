<!-- Generated from ldl/requirements/product-management/define-doctrines.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-define-doctrines writes the product's first set of doctrines · F-090

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `934b10caa3118b04e50ccf616497c0167fe547d11c012974d4b0bbc3d7ca1a13`

## Feature

<a id="ldl:F-090:feature:F-090"></a>

### F-090

**Output path**  product-management/define-doctrines.feature

**Tags**  @agent · @product-management · @O-28 · @O-18

**Description**  Write the product's first set of doctrines with the user, from a discovered proposal or from<br>the user's answers: a one-sentence mission, who it is for, doctrines numbered from D-01, and<br>the non-goals, on a page in the Overview section, holding only what the user confirmed, with a<br>decision record for the adoption.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base

## Scenarios

<a id="ldl:F-090:scenario:F-090-01"></a>

### F-090-01 · Adopt a discovered proposal

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-01

**Tags**  @G-58

- Given a proposal from "/aa-pd-discover-doctrines"
- When I run "/aa-pd-define-doctrines"
- Then it walks me through each proposal to accept, edit, or drop
- And the doctrines page holds only what I confirmed
- And the doctrines are numbered from D-01, each with why it holds

<a id="ldl:F-090:scenario:F-090-02"></a>

### F-090-02 · Ask where there is nothing to read

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-02

- Given a blank repository and an empty ticket project
- When I run "/aa-pd-define-doctrines"
- Then it asks one question at a time for the mission, who the product is for, what it must always do, and what it must never become
- And it writes the page once I confirm the whole set

<a id="ldl:F-090:scenario:F-090-03"></a>

### F-090-03 · The page lives in the Overview section

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-03

**Tags**  @G-53

- When "/aa-pd-define-doctrines" writes the doctrines
- Then the page is in the Overview section under the project's knowledge root
- And it records the date the set was adopted

<a id="ldl:F-090:scenario:F-090-04"></a>

### F-090-04 · The adoption is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-04

**Tags**  @G-41 · @O-18

- When "/aa-pd-define-doctrines" writes the doctrines
- Then a decision record numbered next in the sequence records the adoption and the candidates I rejected
- And the page and the anchor ticket link to it

<a id="ldl:F-090:scenario:F-090-05"></a>

### F-090-05 · An existing set is never overwritten

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-05

- Given the product already has a doctrines page
- When I run "/aa-pd-define-doctrines"
- Then it changes nothing
- And it recommends "/aa-pd-amend-doctrines"

<a id="ldl:F-090:scenario:F-090-06"></a>

### F-090-06 · No knowledge base in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/define-doctrines.md#F-090-06

- Given no knowledge base is in scope
- When "/aa-pd-define-doctrines" writes the doctrines
- Then the page is written in the documents folder's knowledge folder in the same format

## Relationships

<a id="ldl:F-090:relationship:O-28-F-090-01"></a>

### O-28-F-090-01

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-01](#ldl:F-090:scenario:F-090-01)

<a id="ldl:F-090:relationship:O-18-F-090-01"></a>

### O-18-F-090-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-01](#ldl:F-090:scenario:F-090-01)

<a id="ldl:F-090:relationship:O-28-F-090-02"></a>

### O-28-F-090-02

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-02](#ldl:F-090:scenario:F-090-02)

<a id="ldl:F-090:relationship:O-18-F-090-02"></a>

### O-18-F-090-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-02](#ldl:F-090:scenario:F-090-02)

<a id="ldl:F-090:relationship:O-28-F-090-03"></a>

### O-28-F-090-03

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-03](#ldl:F-090:scenario:F-090-03)

<a id="ldl:F-090:relationship:O-18-F-090-03"></a>

### O-18-F-090-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-03](#ldl:F-090:scenario:F-090-03)

<a id="ldl:F-090:relationship:O-28-F-090-04"></a>

### O-28-F-090-04

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-04](#ldl:F-090:scenario:F-090-04)

<a id="ldl:F-090:relationship:O-18-F-090-04"></a>

### O-18-F-090-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-04](#ldl:F-090:scenario:F-090-04)

<a id="ldl:F-090:relationship:O-28-F-090-05"></a>

### O-28-F-090-05

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-05](#ldl:F-090:scenario:F-090-05)

<a id="ldl:F-090:relationship:O-18-F-090-05"></a>

### O-18-F-090-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-05](#ldl:F-090:scenario:F-090-05)

<a id="ldl:F-090:relationship:O-28-F-090-06"></a>

### O-28-F-090-06

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-090#scenario/F-090-06](#ldl:F-090:scenario:F-090-06)

<a id="ldl:F-090:relationship:O-18-F-090-06"></a>

### O-18-F-090-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-090#scenario/F-090-06](#ldl:F-090:scenario:F-090-06)
