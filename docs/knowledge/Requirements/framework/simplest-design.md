<!-- Generated from ldl/requirements/framework/simplest-design.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# The simplest design that meets the scenarios · F-039

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `9ff27d9392ce14fdd90eb23bad3ec5388f67c79d5877f66752a55916e7ad8501`

## Feature

<a id="ldl:F-039:feature:F-039"></a>

### F-039

**Output path**  framework/simplest-design.feature

**Tags**  @framework · @agent · @O-20 · @O-01 · @T-07

**Description**  The design of a system, a component, or a change is the simplest one that satisfies the<br>scenarios that exist. Nothing is added for a scenario that does not exist yet. Every<br>component, boundary, and extension point names the scenario that requires it or the decision<br>record that justifies it. When a new scenario arrives, the design changes to meet it.

**Background**

- Given a project bootstrapped with "aa init"
- And an epic with refined scenarios in the features folder

## Scenarios

<a id="ldl:F-039:scenario:F-039-01"></a>

### F-039-01 · The architecture maps every component to a scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-01

**Tags**  @G-43

- When "/aa-ta-architect" produces the system architecture
- Then every component, boundary, and extension point names a scenario that requires it
- And any that a scenario does not require names a decision record that justifies it
- And nothing else is in the architecture

<a id="ldl:F-039:scenario:F-039-02"></a>

### F-039-02 · A speculative extension point is left out

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-02

**Tags**  @G-43

- Given the scenarios describe one payment provider
- When "/aa-ta-architect" considers a provider abstraction
- Then no abstraction is introduced for a second provider that no scenario names
- And the architecture notes that a second provider would be a new scenario and a design change

<a id="ldl:F-039:scenario:F-039-03"></a>

### F-039-03 · The plan is the smallest change that makes the scenarios pass

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-03

**Tags**  @G-43

- When "/aa-ip-plan-implementation" plans a ticket
- Then every step in the plan serves a scenario of the ticket
- And no step adds a configuration option, generalisation, or feature the scenarios do not need

<a id="ldl:F-039:scenario:F-039-04"></a>

### F-039-04 · An agent asked for one thing does not build the general mechanism

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-04

**Tags**  @G-43

- Given a ticket whose scenario asks for a report exported as one format
- When "/aa-dev-implement" builds it
- Then the change exports that one format
- And no export framework, format registry, or plugin interface is introduced
- And a second format, when its scenario arrives, is a change to this code

<a id="ldl:F-039:scenario:F-039-05"></a>

### F-039-05 · Review finds structure that serves no scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-05

**Tags**  @G-43

- Given a merge request that introduces an interface with a single implementation and no scenario needing another
- When "/aa-dev-review" reviews it
- Then a finding names the interface and asks which scenario requires it
- And the finding suggests removing it or recording a decision that justifies it

<a id="ldl:F-039:scenario:F-039-06"></a>

### F-039-06 · Simple does not mean duplicated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-06

**Tags**  @G-43

- Given a change that would copy the same logic a fourth time
- When "/aa-dev-review" reviews it
- Then a finding says the repeated logic should be named once
- And the finding cites the scenarios the shared code serves

<a id="ldl:F-039:scenario:F-039-07"></a>

### F-039-07 · A justified exception is recorded, not smuggled in

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-07

- Given a regulatory constraint requires an audit boundary no current scenario exercises
- When "/aa-ta-architect" includes it
- Then "/aa-ta-decide" writes a decision record naming the constraint
- And the architecture maps the boundary to that record

<a id="ldl:F-039:scenario:F-039-08"></a>

### F-039-08 · Health reports an unmapped component

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/simplest-design.md#F-039-08

**Tags**  @R-34

- Given the architecture names a component that maps to no scenario and no decision record
- When "/aa-fw-health" runs
- Then R-34 is reported as unmet with the component named

## Relationships

<a id="ldl:F-039:relationship:O-20-F-039-01"></a>

### O-20-F-039-01

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-01](#ldl:F-039:scenario:F-039-01)

<a id="ldl:F-039:relationship:O-01-F-039-01"></a>

### O-01-F-039-01

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-01](#ldl:F-039:scenario:F-039-01)

<a id="ldl:F-039:relationship:O-20-F-039-02"></a>

### O-20-F-039-02

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-02](#ldl:F-039:scenario:F-039-02)

<a id="ldl:F-039:relationship:O-01-F-039-02"></a>

### O-01-F-039-02

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-02](#ldl:F-039:scenario:F-039-02)

<a id="ldl:F-039:relationship:O-20-F-039-03"></a>

### O-20-F-039-03

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-03](#ldl:F-039:scenario:F-039-03)

<a id="ldl:F-039:relationship:O-01-F-039-03"></a>

### O-01-F-039-03

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-03](#ldl:F-039:scenario:F-039-03)

<a id="ldl:F-039:relationship:O-20-F-039-04"></a>

### O-20-F-039-04

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-04](#ldl:F-039:scenario:F-039-04)

<a id="ldl:F-039:relationship:O-01-F-039-04"></a>

### O-01-F-039-04

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-04](#ldl:F-039:scenario:F-039-04)

<a id="ldl:F-039:relationship:O-20-F-039-05"></a>

### O-20-F-039-05

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-05](#ldl:F-039:scenario:F-039-05)

<a id="ldl:F-039:relationship:O-01-F-039-05"></a>

### O-01-F-039-05

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-05](#ldl:F-039:scenario:F-039-05)

<a id="ldl:F-039:relationship:O-20-F-039-06"></a>

### O-20-F-039-06

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-06](#ldl:F-039:scenario:F-039-06)

<a id="ldl:F-039:relationship:O-01-F-039-06"></a>

### O-01-F-039-06

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-06](#ldl:F-039:scenario:F-039-06)

<a id="ldl:F-039:relationship:O-20-F-039-07"></a>

### O-20-F-039-07

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-07](#ldl:F-039:scenario:F-039-07)

<a id="ldl:F-039:relationship:O-01-F-039-07"></a>

### O-01-F-039-07

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-07](#ldl:F-039:scenario:F-039-07)

<a id="ldl:F-039:relationship:O-20-F-039-08"></a>

### O-20-F-039-08

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-039#scenario/F-039-08](#ldl:F-039:scenario:F-039-08)

<a id="ldl:F-039:relationship:O-01-F-039-08"></a>

### O-01-F-039-08

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-039#scenario/F-039-08](#ldl:F-039:scenario:F-039-08)
