<!-- Generated from ldl/requirements/implementation-planning/breakdown-tasks.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ip-breakdown-tasks splits a confirmed plan into buildable tasks · F-046

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `ef0ea5e7657bb5608a0c25b99ef2a9e5dcf7cad3b0c4807a632824062a49a8f4`

## Feature

<a id="ldl:F-046:feature:F-046"></a>

### F-046

**Output path**  implementation-planning/breakdown-tasks.feature

**Tags**  @agent · @implementation-planning

**Description**  When a confirmed implementation plan is too large to build as one change, split it into<br>tasks on the ticket, each mapped to plan steps, independently buildable and testable, with<br>its test named and its order and dependencies explicit.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with a confirmed implementation plan that is too large for one change

## Scenarios

<a id="ldl:F-046:scenario:F-046-01"></a>

### F-046-01 · The repository is checked against the plan's revision first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-01

- Given a file the plan names changed since the recorded revision
- When "/aa-ip-breakdown-tasks" starts
- Then it records on the ticket what changed
- And the plan goes back to plan-implementation before any task is cut

<a id="ldl:F-046:scenario:F-046-02"></a>

### F-046-02 · An unconfirmed plan is not split

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-02

- Given the plan on the ticket has not been confirmed
- When "/aa-ip-breakdown-tasks" starts
- Then no tasks are created
- And the ticket says the plan must be confirmed first

<a id="ldl:F-046:scenario:F-046-03"></a>

### F-046-03 · Every task maps to plan steps and names its test

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-03

- When "/aa-ip-breakdown-tasks" cuts the tasks
- Then each task names the plan steps it covers and the test that proves it
- And each task is sized so that its first commit is an hour away, not a day

<a id="ldl:F-046:scenario:F-046-04"></a>

### F-046-04 · Order and dependencies are explicit

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-04

- When "/aa-ip-breakdown-tasks" orders the tasks
- Then the tasks follow the plan's build order so that stopping after any task leaves the system working
- And every dependency between tasks is recorded as a link or an ordered checklist entry

<a id="ldl:F-046:scenario:F-046-05"></a>

### F-046-05 · The tasks add up to the whole plan

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-05

- Given a plan step is covered by no task
- When "/aa-ip-breakdown-tasks" checks the sum
- Then a task is added for it or the plan is changed on the ticket
- And nothing is left implicit

<a id="ldl:F-046:scenario:F-046-06"></a>

### F-046-06 · Done means the test passes and the change is committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/breakdown-tasks.md#F-046-06

- When "/aa-ip-breakdown-tasks" creates a task
- Then the task states that it is done when its test passes and its change is committed
- And the tasks are children or a checklist of the anchor ticket, each linked back to it
