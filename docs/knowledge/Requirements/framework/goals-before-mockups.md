<!-- Generated from ldl/requirements/framework/goals-before-mockups.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# A requirement starts with written goals; the mock-up comes after · F-028

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `0990c14f35a141e4b2769a9e72898be8c655e21db243e897fd6fa13e27c08cf0`

## Feature

<a id="ldl:F-028:feature:F-028"></a>

### F-028

**Output path**  framework/goals-before-mockups.feature

**Tags**  @framework · @agent · @O-15 · @O-01 · @T-12

**Description**  No requirement begins as a screenshot or a mock-up. It begins as written goals, the outcome<br>and then the scenarios, refined until they are unambiguous and testable. The mock-up is<br>generated from the scenarios and names the ones it renders. A picture that arrives first is<br>evidence for discovery, not a requirement.

**Background**

- Given a project bootstrapped with "aa init"
- And an anchor epic with a measurable outcome

## Scenarios

<a id="ldl:F-028:scenario:F-028-01"></a>

### F-028-01 · The normal order, goals then scenarios then mock-up

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-01

**Tags**  @G-35

- When "/aa-ba-discover" and "/aa-ba-refine-requirements" produce confirmed scenarios
- And "/aa-ux-prototype" runs for the ticket
- Then every mock-up is produced from the confirmed scenarios
- And every mock-up names the scenarios it renders
- And no scenario cites a mock-up as its source

<a id="ldl:F-028:scenario:F-028-02"></a>

### F-028-02 · A screenshot arrives as the whole requirement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-02

**Tags**  @G-35

- Given a stakeholder provides a screenshot and the words "build this"
- When "/aa-ba-discover" runs
- Then the screenshot is treated as evidence of what the stakeholder wants
- And the goals and scenarios it implies are written as draft scenarios
- And what the screenshot does not show is recorded as questions on the ticket
- And no scenario is written that cites the screenshot as its source

<a id="ldl:F-028:scenario:F-028-03"></a>

### F-028-03 · The mock-up is regenerated once the goals are confirmed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-03

**Tags**  @G-35

- Given draft scenarios written from a screenshot have been refined and confirmed
- When "/aa-ux-prototype" runs
- Then a new mock-up is produced from the confirmed scenarios
- And it names the scenarios it renders
- And where it differs from the original screenshot, the difference is explained on the ticket

<a id="ldl:F-028:scenario:F-028-04"></a>

### F-028-04 · A mock-up shows behaviour no scenario states

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-04

**Tags**  @G-36

- Given a mock-up shows a control whose behaviour no scenario describes
- When "/aa-ux-prototype" or "/aa-ux-review-ux" notices it
- Then a question is added to the ticket
- And the scenario is changed first if the behaviour is wanted
- And the mock-up is changed after the scenario

<a id="ldl:F-028:scenario:F-028-05"></a>

### F-028-05 · The unhappy path is in the goals before it is in the picture

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-05

**Tags**  @G-36

- Given confirmed scenarios include an error case
- When "/aa-ux-prototype" runs
- Then the mock-up shows the error state the scenario describes
- And it is not left to be invented at implementation time

<a id="ldl:F-028:scenario:F-028-06"></a>

### F-028-06 · The step still runs when handed a picture

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-06

- Given the only input available is a screenshot
- When "/aa-ba-discover" runs
- Then it does not refuse
- And it says it is treating the picture as evidence and why

<a id="ldl:F-028:scenario:F-028-07"></a>

### F-028-07 · Health reports mock-ups with no scenarios behind them

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/goals-before-mockups.md#F-028-07

**Tags**  @R-29

- Given mock-ups linked from tickets name no scenarios
- When "/aa-fw-health" runs
- Then R-29 is reported as unmet with the mock-ups listed

## Relationships

<a id="ldl:F-028:relationship:O-15-F-028-01"></a>

### O-15-F-028-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-01](#ldl:F-028:scenario:F-028-01)

<a id="ldl:F-028:relationship:O-01-F-028-01"></a>

### O-01-F-028-01

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-01](#ldl:F-028:scenario:F-028-01)

<a id="ldl:F-028:relationship:O-15-F-028-02"></a>

### O-15-F-028-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-02](#ldl:F-028:scenario:F-028-02)

<a id="ldl:F-028:relationship:O-01-F-028-02"></a>

### O-01-F-028-02

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-02](#ldl:F-028:scenario:F-028-02)

<a id="ldl:F-028:relationship:O-15-F-028-03"></a>

### O-15-F-028-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-03](#ldl:F-028:scenario:F-028-03)

<a id="ldl:F-028:relationship:O-01-F-028-03"></a>

### O-01-F-028-03

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-03](#ldl:F-028:scenario:F-028-03)

<a id="ldl:F-028:relationship:O-15-F-028-04"></a>

### O-15-F-028-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-04](#ldl:F-028:scenario:F-028-04)

<a id="ldl:F-028:relationship:O-01-F-028-04"></a>

### O-01-F-028-04

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-04](#ldl:F-028:scenario:F-028-04)

<a id="ldl:F-028:relationship:O-15-F-028-05"></a>

### O-15-F-028-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-05](#ldl:F-028:scenario:F-028-05)

<a id="ldl:F-028:relationship:O-01-F-028-05"></a>

### O-01-F-028-05

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-05](#ldl:F-028:scenario:F-028-05)

<a id="ldl:F-028:relationship:O-15-F-028-06"></a>

### O-15-F-028-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-06](#ldl:F-028:scenario:F-028-06)

<a id="ldl:F-028:relationship:O-01-F-028-06"></a>

### O-01-F-028-06

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-06](#ldl:F-028:scenario:F-028-06)

<a id="ldl:F-028:relationship:O-15-F-028-07"></a>

### O-15-F-028-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-028#scenario/F-028-07](#ldl:F-028:scenario:F-028-07)

<a id="ldl:F-028:relationship:O-01-F-028-07"></a>

### O-01-F-028-07

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-028#scenario/F-028-07](#ldl:F-028:scenario:F-028-07)
