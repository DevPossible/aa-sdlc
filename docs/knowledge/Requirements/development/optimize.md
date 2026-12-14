<!-- Generated from ldl/requirements/development/optimize.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-dev-optimize improves performance against a measured baseline · F-013

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `76361a24c2794ab0b6d6533e57a8c6f06724742b7d0bb6f0a4ace581b4e0c6b6`

## Feature

<a id="ldl:F-013:feature:F-013"></a>

### F-013

**Output path**  development/optimize.feature

**Tags**  @agent · @development · @O-19

**Description**  Reproduce the baseline, profile, change the one thing the profile says, measure again with<br>the same method, and keep the change only if the number improved and the full suite still<br>passes, with every round recorded on the ticket.

**Background**

- Given a project bootstrapped with "aa init"
- And a performance ticket with a target metric and a baseline from performance-test

## Scenarios

<a id="ldl:F-013:scenario:F-013-01"></a>

### F-013-01 · No baseline, no optimisation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-01

- Given the ticket names a target but records no measured baseline or method
- When "/aa-dev-optimize" starts
- Then it asks for a baseline measured with a tool and the method that produced it
- And no code is changed until one exists

<a id="ldl:F-013:scenario:F-013-02"></a>

### F-013-02 · The baseline is reproduced before any change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-02

- When "/aa-dev-optimize" starts
- Then it runs the recorded method at the head with the same data volume and load profile
- And the number and the environment are recorded on the ticket
- And a baseline that does not reproduce is recorded as the first finding

<a id="ldl:F-013:scenario:F-013-03"></a>

### F-013-03 · The profile decides what changes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-03

- When "/aa-dev-optimize" chooses a change
- Then the profile's top findings are on the ticket
- And the change targets what the profile named

<a id="ldl:F-013:scenario:F-013-04"></a>

### F-013-04 · One change per measurement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-04

- When "/aa-dev-optimize" makes a change
- Then exactly one thing changed since the previous measurement
- And the before, after, and computed difference are recorded on the ticket

<a id="ldl:F-013:scenario:F-013-05"></a>

### F-013-05 · A change that did not help is reverted and recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-05

- Given a change whose measurement did not improve
- When "/aa-dev-optimize" measures it
- Then the change is reverted
- And the attempt and its number are on the ticket

<a id="ldl:F-013:scenario:F-013-06"></a>

### F-013-06 · A faster wrong answer is a defect

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-06

- Given a change that improved the metric and broke a test
- When "/aa-dev-optimize" runs the full suite
- Then the change is not kept
- And no test is adjusted, skipped, or retried to keep it

<a id="ldl:F-013:scenario:F-013-07"></a>

### F-013-07 · The change stays inside the ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-07

- Given the agent notices unrelated code it could tidy while profiling
- When "/aa-dev-optimize" continues
- Then the unrelated change is not made on this branch
- And a ticket is raised for it or it is left alone

<a id="ldl:F-013:scenario:F-013-08"></a>

### F-013-08 · The change is staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/optimize.md#F-013-08

- When "/aa-dev-optimize" finishes
- Then the change is on a branch that references the ticket with the full suite passing and its output quoted
- And it is staged with a perf-typed Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task
- And the ticket holds the baseline, each change, the after measurement, and the method

## Relationships

<a id="ldl:F-013:relationship:O-19-F-013-01"></a>

### O-19-F-013-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-01](#ldl:F-013:scenario:F-013-01)

<a id="ldl:F-013:relationship:O-19-F-013-02"></a>

### O-19-F-013-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-02](#ldl:F-013:scenario:F-013-02)

<a id="ldl:F-013:relationship:O-19-F-013-03"></a>

### O-19-F-013-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-03](#ldl:F-013:scenario:F-013-03)

<a id="ldl:F-013:relationship:O-19-F-013-04"></a>

### O-19-F-013-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-04](#ldl:F-013:scenario:F-013-04)

<a id="ldl:F-013:relationship:O-19-F-013-05"></a>

### O-19-F-013-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-05](#ldl:F-013:scenario:F-013-05)

<a id="ldl:F-013:relationship:O-19-F-013-06"></a>

### O-19-F-013-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-06](#ldl:F-013:scenario:F-013-06)

<a id="ldl:F-013:relationship:O-19-F-013-07"></a>

### O-19-F-013-07

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-07](#ldl:F-013:scenario:F-013-07)

<a id="ldl:F-013:relationship:O-19-F-013-08"></a>

### O-19-F-013-08

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-013#scenario/F-013-08](#ldl:F-013:scenario:F-013-08)
