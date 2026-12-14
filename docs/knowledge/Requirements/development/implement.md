<!-- Generated from ldl/requirements/development/implement.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-dev-implement builds a ticket with the tests that prove it · F-012

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `4e9bd5f20c3c39af007757f2631618a6eef95b3d46cbbdad45a861a8e7385754`

## Feature

<a id="ldl:F-012:feature:F-012"></a>

### F-012

**Output path**  development/implement.feature

**Tags**  @agent · @development · @O-08 · @O-13 · @O-17 · @O-19

**Description**  Build what the anchor ticket asks for, following the confirmed plan, on a branch that<br>references the ticket, with tests at justified tiers. One approved brief covers the loop;<br>coherent checkpoints honor explicit task commit permission without stopping at every green.

**Background**

- Given a project bootstrapped with "aa init"
- And a ready ticket with linked scenarios and a confirmed implementation plan

## Scenarios

<a id="ldl:F-012:scenario:F-012-01"></a>

### F-012-01 · The repository is checked before any code is written

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-01

- Given the ticket records the revision it was planned against
- When "/aa-dev-implement" starts
- Then it compares that revision with the head for the linked feature files and the planned files
- And it records the result on the ticket before writing code

<a id="ldl:F-012:scenario:F-012-02"></a>

### F-012-02 · A changed scenario sends the ticket back

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-02

- Given a linked scenario materially conflicts with the approved brief since the recorded revision
- When "/aa-dev-implement" starts
- Then it writes a question on the ticket naming the change
- And it does not write code until the question is answered

<a id="ldl:F-012:scenario:F-012-03"></a>

### F-012-03 · Tests come first and prove every scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-03

- When "/aa-dev-implement" builds a plan step
- Then meaningful failing behavior is established and tests and implementation evolve together
- And the named real collaborator is exercised after the first focused behavior before broad private test expansion
- And every delivered scenario has passing tests at justified tiers and all promised cases remain required
- And the affected build and relevant tiers were run with their actual output linked

<a id="ldl:F-012:scenario:F-012-04"></a>

### F-012-04 · Coherent checkpoints respect existing authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-04

- When "/aa-dev-implement" reaches a coherent checkpoint
- Then the changed files are formatted and the lint switch passes
- And the change is staged with a Conventional Commit message naming the ticket
- And only task-owned changes are committed under existing explicit permission, or presented without committing
- And a focused green check alone does not stop implementation for another approval

<a id="ldl:F-012:scenario:F-012-05"></a>

### F-012-05 · The change stays inside the ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-05

- Given the agent notices unrelated code it could improve
- When "/aa-dev-implement" continues
- Then the unrelated change is not made on this branch
- And a ticket is raised for it or it is left alone

<a id="ldl:F-012:scenario:F-012-06"></a>

### F-012-06 · A plan that meets reality and loses is updated first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/implement.md#F-012-06

- Given a plan step cannot be done as written
- When "/aa-dev-implement" discovers this
- Then it updates the plan on the ticket with the reason before continuing
- And it does not improvise silently

## Relationships

<a id="ldl:F-012:relationship:O-08-F-012-01"></a>

### O-08-F-012-01

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-01](#ldl:F-012:scenario:F-012-01)

<a id="ldl:F-012:relationship:O-13-F-012-01"></a>

### O-13-F-012-01

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-01](#ldl:F-012:scenario:F-012-01)

<a id="ldl:F-012:relationship:O-17-F-012-01"></a>

### O-17-F-012-01

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-01](#ldl:F-012:scenario:F-012-01)

<a id="ldl:F-012:relationship:O-19-F-012-01"></a>

### O-19-F-012-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-01](#ldl:F-012:scenario:F-012-01)

<a id="ldl:F-012:relationship:O-08-F-012-02"></a>

### O-08-F-012-02

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-02](#ldl:F-012:scenario:F-012-02)

<a id="ldl:F-012:relationship:O-13-F-012-02"></a>

### O-13-F-012-02

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-02](#ldl:F-012:scenario:F-012-02)

<a id="ldl:F-012:relationship:O-17-F-012-02"></a>

### O-17-F-012-02

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-02](#ldl:F-012:scenario:F-012-02)

<a id="ldl:F-012:relationship:O-19-F-012-02"></a>

### O-19-F-012-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-02](#ldl:F-012:scenario:F-012-02)

<a id="ldl:F-012:relationship:O-08-F-012-03"></a>

### O-08-F-012-03

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-03](#ldl:F-012:scenario:F-012-03)

<a id="ldl:F-012:relationship:O-13-F-012-03"></a>

### O-13-F-012-03

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-03](#ldl:F-012:scenario:F-012-03)

<a id="ldl:F-012:relationship:O-17-F-012-03"></a>

### O-17-F-012-03

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-03](#ldl:F-012:scenario:F-012-03)

<a id="ldl:F-012:relationship:O-19-F-012-03"></a>

### O-19-F-012-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-03](#ldl:F-012:scenario:F-012-03)

<a id="ldl:F-012:relationship:O-08-F-012-04"></a>

### O-08-F-012-04

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-04](#ldl:F-012:scenario:F-012-04)

<a id="ldl:F-012:relationship:O-13-F-012-04"></a>

### O-13-F-012-04

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-04](#ldl:F-012:scenario:F-012-04)

<a id="ldl:F-012:relationship:O-17-F-012-04"></a>

### O-17-F-012-04

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-04](#ldl:F-012:scenario:F-012-04)

<a id="ldl:F-012:relationship:O-19-F-012-04"></a>

### O-19-F-012-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-04](#ldl:F-012:scenario:F-012-04)

<a id="ldl:F-012:relationship:O-08-F-012-05"></a>

### O-08-F-012-05

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-05](#ldl:F-012:scenario:F-012-05)

<a id="ldl:F-012:relationship:O-13-F-012-05"></a>

### O-13-F-012-05

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-05](#ldl:F-012:scenario:F-012-05)

<a id="ldl:F-012:relationship:O-17-F-012-05"></a>

### O-17-F-012-05

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-05](#ldl:F-012:scenario:F-012-05)

<a id="ldl:F-012:relationship:O-19-F-012-05"></a>

### O-19-F-012-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-05](#ldl:F-012:scenario:F-012-05)

<a id="ldl:F-012:relationship:O-08-F-012-06"></a>

### O-08-F-012-06

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-012#scenario/F-012-06](#ldl:F-012:scenario:F-012-06)

<a id="ldl:F-012:relationship:O-13-F-012-06"></a>

### O-13-F-012-06

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-012#scenario/F-012-06](#ldl:F-012:scenario:F-012-06)

<a id="ldl:F-012:relationship:O-17-F-012-06"></a>

### O-17-F-012-06

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-012#scenario/F-012-06](#ldl:F-012:scenario:F-012-06)

<a id="ldl:F-012:relationship:O-19-F-012-06"></a>

### O-19-F-012-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-012#scenario/F-012-06](#ldl:F-012:scenario:F-012-06)
