<!-- Generated from ldl/requirements/framework/ticket-life-cycle.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Tickets follow one hierarchy and one life cycle · F-085

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `2db79cef5e34641b16c7b0b2b6cadca24425218a9e6607f848755faa57acf234`

## Feature

<a id="ldl:F-085:feature:F-085"></a>

### F-085

**Output path**  framework/ticket-life-cycle.feature

**Tags**  @framework · @agent · @O-26 · @T-01

**Description**  Every ticket is an epic, a story, a task, a bug, or a spike, and moves through New, Refined,<br>Planned, In progress, In review, Accepted, and Done. A ticket moves only in the step that<br>produces the evidence for the new state, and the project config maps each kind and state to the<br>ticket system's own names.

**Background**

- Given a project bootstrapped with "aa init"
- And the project config maps the ticket kinds and states to the ticket system

## Scenarios

<a id="ldl:F-085:scenario:F-085-01"></a>

### F-085-01 · A step moves the ticket and writes the evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/ticket-life-cycle.md#F-085-01

- Given a New story
- When "/aa-rf-refine-ticket" completes on it
- Then the story is in the state the config maps Refined to
- And the ticket records the scenarios linked and the repository revision checked against

<a id="ldl:F-085:scenario:F-085-02"></a>

### F-085-02 · No step, no move

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/ticket-life-cycle.md#F-085-02

- Given a Refined story with no confirmed plan
- When work is started on it without "/aa-ip-plan-implementation"
- Then the step says the ticket is not Planned and names the step that plans it
- And it does not move the ticket to Planned itself

<a id="ldl:F-085:scenario:F-085-03"></a>

### F-085-03 · States follow their producing evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/ticket-life-cycle.md#F-085-03

- When "&lt;step&gt;" completes on a ticket
- Then the ticket is in the state the config maps &lt;state&gt; to

**Examples**

| step | state |
| --- | --- |
| /aa-rf-refine-ticket | Refined |
| /aa-ip-plan-implementation | Planned |
| /aa-dev-implement | In review |
| /aa-dev-finish-branch | In review |
| /aa-ba-uat | Accepted |
| /aa-rel-release | Done |

<a id="ldl:F-085:scenario:F-085-04"></a>

### F-085-04 · Tickets are created as one of the five kinds

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/ticket-life-cycle.md#F-085-04

- When "/aa-rf-plan-work" breaks an epic into work
- Then each piece is created as a story, in the ticket system's name for a story
- And each story is linked to the epic as its parent

<a id="ldl:F-085:scenario:F-085-05"></a>

### F-085-05 · The ticket system keeps its own words

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/ticket-life-cycle.md#F-085-05

- Given the ticket system calls the Refined state "Ready for dev"
- When a step moves a ticket to Refined
- Then the ticket moves to "Ready for dev"

## Relationships

<a id="ldl:F-085:relationship:O-26-F-085-01"></a>

### O-26-F-085-01

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-085#scenario/F-085-01](#ldl:F-085:scenario:F-085-01)

<a id="ldl:F-085:relationship:O-26-F-085-02"></a>

### O-26-F-085-02

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-085#scenario/F-085-02](#ldl:F-085:scenario:F-085-02)

<a id="ldl:F-085:relationship:O-26-F-085-03"></a>

### O-26-F-085-03

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-085#scenario/F-085-03](#ldl:F-085:scenario:F-085-03)

<a id="ldl:F-085:relationship:O-26-F-085-04"></a>

### O-26-F-085-04

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-085#scenario/F-085-04](#ldl:F-085:scenario:F-085-04)

<a id="ldl:F-085:relationship:O-26-F-085-05"></a>

### O-26-F-085-05

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-085#scenario/F-085-05](#ldl:F-085:scenario:F-085-05)
