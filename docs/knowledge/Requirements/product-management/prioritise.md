<!-- Generated from ldl/requirements/product-management/prioritise.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-pd-prioritise orders the backlog and records why · F-054

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `bb6ab656fe5e3cdae5eb3baf3d61ff78cc8d2ea34744234c4e7458a5ab605fb0`

## Feature

<a id="ldl:F-054:feature:F-054"></a>

### F-054

**Output path**  product-management/prioritise.feature

**Tags**  @agent · @product-management · @O-18

**Description**  Order epics and stories by contribution to the outcome, then risk, then cost, rank blocked<br>items after what blocks them, and record every move as a comment on the ticket. The ordered<br>backlog lives in the ticket system; the reasoning lives on the tickets.

**Background**

- Given a project bootstrapped with "aa init"
- And a backlog of epics and stories in the ticket system with outcomes defined

## Scenarios

<a id="ldl:F-054:scenario:F-054-01"></a>

### F-054-01 · Every item gets a rank and a reason

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-01

- When "/aa-pd-prioritise" orders the backlog
- Then every item has a rank
- And every item has a one-line reason on its ticket naming the outcome it serves

<a id="ldl:F-054:scenario:F-054-02"></a>

### F-054-02 · Blocked items rank after what blocks them

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-02

- Given a story depends on another story that is not yet done
- When "/aa-pd-prioritise" orders the backlog
- Then the dependent story is ranked after the story it depends on
- And the dependency is a link between the tickets, not prose

<a id="ldl:F-054:scenario:F-054-03"></a>

### F-054-03 · Nothing is reordered silently

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-03

- Given a story moves from fifth to second
- When "/aa-pd-prioritise" applies the new order
- Then a comment on that ticket says what moved and why

<a id="ldl:F-054:scenario:F-054-04"></a>

### F-054-04 · An ungrounded size is not treated as a size

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-04

- Given a story carries a number with no implementation thinking recorded on it
- When "/aa-pd-prioritise" ranks it
- Then it ranks on a range labelled as a guess
- And the ticket notes that the size needs grounding before an iteration is committed on it

<a id="ldl:F-054:scenario:F-054-05"></a>

### F-054-05 · Demoting work in progress is a conversation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-05

- Given an item someone is working on would drop out of the current iteration
- When "/aa-pd-prioritise" reaches it
- Then it stops and asks before changing the rank

<a id="ldl:F-054:scenario:F-054-06"></a>

### F-054-06 · Demoting committed work is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-06

- Given committed work is demoted with the user's agreement
- When "/aa-pd-prioritise" applies the demotion
- Then a decision record is written, numbered next in the repository's sequence, and linked from the ticket
- And the record is staged and presented, not committed

<a id="ldl:F-054:scenario:F-054-07"></a>

### F-054-07 · The top of the backlog is not raw ideas

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/product-management/prioritise.md#F-054-07

- Given a raw idea ranks high on value
- When "/aa-pd-prioritise" checks the top of the backlog
- Then the idea is sent to refinement with a note on its ticket
- And the top of the backlog contains only items that are ready or in refinement

## Relationships

<a id="ldl:F-054:relationship:O-18-F-054-01"></a>

### O-18-F-054-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-01](#ldl:F-054:scenario:F-054-01)

<a id="ldl:F-054:relationship:O-18-F-054-02"></a>

### O-18-F-054-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-02](#ldl:F-054:scenario:F-054-02)

<a id="ldl:F-054:relationship:O-18-F-054-03"></a>

### O-18-F-054-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-03](#ldl:F-054:scenario:F-054-03)

<a id="ldl:F-054:relationship:O-18-F-054-04"></a>

### O-18-F-054-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-04](#ldl:F-054:scenario:F-054-04)

<a id="ldl:F-054:relationship:O-18-F-054-05"></a>

### O-18-F-054-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-05](#ldl:F-054:scenario:F-054-05)

<a id="ldl:F-054:relationship:O-18-F-054-06"></a>

### O-18-F-054-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-06](#ldl:F-054:scenario:F-054-06)

<a id="ldl:F-054:relationship:O-18-F-054-07"></a>

### O-18-F-054-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-054#scenario/F-054-07](#ldl:F-054:scenario:F-054-07)
