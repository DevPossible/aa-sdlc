<!-- Generated from ldl/requirements/product-management/iterate.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-pd-iterate turns feedback into decisions and a roadmap update · F-053

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `a3c368cac1fccb7796294bdcd666c74d43fdd6af9654b2a0901fd3ef59927aa2`

## Feature

<a id="ldl:F-053:feature:F-053"></a>

### F-053

**Output path**  product-management/iterate.feature

**Tags**  @agent · @product-management · @O-18

**Description**  Group what users, support, and production are saying into themes with computed counts,<br>decide for each theme whether to enhance, fix, stop, or wait, write the analysis in the<br>knowledge base, and update the roadmap with a ticket for every decision to build.

**Background**

- Given a project bootstrapped with "aa init"
- And user feedback, support tickets, a post-mortem, and production metrics for a released feature

## Scenarios

<a id="ldl:F-053:scenario:F-053-01"></a>

### F-053-01 · Feedback is grouped by theme with computed counts

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-01

- When "/aa-pd-iterate" analyses the feedback
- Then every item is placed in a theme by what the user was trying to do
- And each theme carries a count and its sources computed with a tool, not estimated

<a id="ldl:F-053:scenario:F-053-02"></a>

### F-053-02 · Signal outranks volume and says so

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-02

- Given one report concerns a critical workflow and twenty concern a cosmetic one
- When "/aa-pd-iterate" ranks the themes
- Then the critical theme may rank first
- And the analysis says explicitly that it was ranked that way and why

<a id="ldl:F-053:scenario:F-053-03"></a>

### F-053-03 · Every theme has a decision with a reason

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-03

- When "/aa-pd-iterate" writes the analysis
- Then each theme has one decision: enhance, fix, stop, or wait
- And each decision names the outcome or metric it serves

<a id="ldl:F-053:scenario:F-053-04"></a>

### F-053-04 · The analysis lives in the knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-04

- When "/aa-pd-iterate" finishes the analysis
- Then the product feedback analysis is a page in the knowledge base linked from the roadmap epic
- And it can be read by someone who was not in the session

<a id="ldl:F-053:scenario:F-053-05"></a>

### F-053-05 · Decisions become tickets

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-05

- Given a theme is decided as enhance and another as stop
- When "/aa-pd-iterate" updates the roadmap
- Then the enhance decision has a new ticket
- And the stop decision has a closed ticket with the reason on it

<a id="ldl:F-053:scenario:F-053-06"></a>

### F-053-06 · The loop is closed on the source ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-06

- Given feedback came from a support ticket
- When "/aa-pd-iterate" records the decision for its theme
- Then a comment on that support ticket states the decision and links to the analysis

<a id="ldl:F-053:scenario:F-053-07"></a>

### F-053-07 · A change of roadmap direction is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/iterate.md#F-053-07

- Given a stop decision changes the roadmap
- When "/aa-pd-iterate" records it
- Then a decision record is written, numbered next in the repository's sequence, and linked from the epic
- And the record is staged and presented, not committed

## Relationships

<a id="ldl:F-053:relationship:O-18-F-053-01"></a>

### O-18-F-053-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-01](#ldl:F-053:scenario:F-053-01)

<a id="ldl:F-053:relationship:O-18-F-053-02"></a>

### O-18-F-053-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-02](#ldl:F-053:scenario:F-053-02)

<a id="ldl:F-053:relationship:O-18-F-053-03"></a>

### O-18-F-053-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-03](#ldl:F-053:scenario:F-053-03)

<a id="ldl:F-053:relationship:O-18-F-053-04"></a>

### O-18-F-053-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-04](#ldl:F-053:scenario:F-053-04)

<a id="ldl:F-053:relationship:O-18-F-053-05"></a>

### O-18-F-053-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-05](#ldl:F-053:scenario:F-053-05)

<a id="ldl:F-053:relationship:O-18-F-053-06"></a>

### O-18-F-053-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-06](#ldl:F-053:scenario:F-053-06)

<a id="ldl:F-053:relationship:O-18-F-053-07"></a>

### O-18-F-053-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-053#scenario/F-053-07](#ldl:F-053:scenario:F-053-07)
