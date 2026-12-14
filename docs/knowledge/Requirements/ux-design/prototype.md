<!-- Generated from ldl/requirements/ux-design/prototype.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ux-prototype makes the requirement visible before it is built · F-081

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `93331a019776f36eb581b6d4e416b063bc68934fc7e6fee8817fbdfca96b6f36`

## Feature

<a id="ldl:F-081:feature:F-081"></a>

### F-081

**Output path**  ux-design/prototype.feature

**Tags**  @agent · @ux-design · @O-15

**Description**  Produce a mockup for every scenario with a user interface, made from the confirmed scenarios<br>and naming the ones it renders, an interactive prototype where the interaction matters, and<br>feed what stakeholders say back through the feature file.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with confirmed scenarios that describe a user interface

## Scenarios

<a id="ldl:F-081:scenario:F-081-01"></a>

### F-081-01 · No mock-up without confirmed scenarios

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-01

- Given a request for a mock-up with no confirmed scenarios behind it
- When "/aa-ux-prototype" starts
- Then it writes or requests the scenarios first
- And no mock-up is produced until they are confirmed

<a id="ldl:F-081:scenario:F-081-02"></a>

### F-081-02 · A screenshot that arrives first is evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-02

- Given the request arrived as a screenshot
- When "/aa-ux-prototype" starts
- Then it writes the goals and scenarios the screenshot implies
- And what the screenshot does not show is logged as questions on the ticket
- And the mock-up is made from the confirmed scenarios, not from the screenshot

<a id="ldl:F-081:scenario:F-081-03"></a>

### F-081-03 · Every scenario with a user interface has a mockup that names it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-03

- When "/aa-ux-prototype" produces the mockups
- Then every scenario with a user interface has at least one mockup showing its When and Then
- And every mockup names the scenarios it renders

<a id="ldl:F-081:scenario:F-081-04"></a>

### F-081-04 · The unhappy path is shown

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-04

- Given a scenario has an error state
- When "/aa-ux-prototype" produces the mockups
- Then the error state has its own mockup
- And it is not left to be invented at implementation time

<a id="ldl:F-081:scenario:F-081-05"></a>

### F-081-05 · Variations are labelled with the question they answer

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-05

- Given two designs answer the same open question
- When "/aa-ux-prototype" presents them
- Then each variation is labelled with the question it answers

<a id="ldl:F-081:scenario:F-081-06"></a>

### F-081-06 · Behaviour without a scenario is a question

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-06

- Given a mockup shows behaviour no scenario states
- When "/aa-ux-prototype" checks the mockups against the scenarios
- Then the behaviour is recorded as a question on the ticket
- And it is not treated as a requirement

<a id="ldl:F-081:scenario:F-081-07"></a>

### F-081-07 · Feedback changes the scenario first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-07

- Given a stakeholder's reaction to the prototype changes what the user needs
- When "/aa-ux-prototype" feeds the change back
- Then the scenario in the feature file is changed first
- And the prototype is changed to match it afterwards

<a id="ldl:F-081:scenario:F-081-08"></a>

### F-081-08 · The prototype covers the primary flow end to end

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-08

- When "/aa-ux-prototype" builds the interactive prototype
- Then a stakeholder can complete the scenario's When without help

<a id="ldl:F-081:scenario:F-081-09"></a>

### F-081-09 · Artifacts are linked, staged, and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/ux-design/prototype.md#F-081-09

- When "/aa-ux-prototype" finishes
- Then every mockup and the prototype are linked from the ticket and the page
- And it asks before sending anything to an audience outside the project
- And files added to the repository are staged with a Conventional Commit message and not committed unless the user asked

## Relationships

<a id="ldl:F-081:relationship:O-15-F-081-01"></a>

### O-15-F-081-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-01](#ldl:F-081:scenario:F-081-01)

<a id="ldl:F-081:relationship:O-15-F-081-02"></a>

### O-15-F-081-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-02](#ldl:F-081:scenario:F-081-02)

<a id="ldl:F-081:relationship:O-15-F-081-03"></a>

### O-15-F-081-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-03](#ldl:F-081:scenario:F-081-03)

<a id="ldl:F-081:relationship:O-15-F-081-04"></a>

### O-15-F-081-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-04](#ldl:F-081:scenario:F-081-04)

<a id="ldl:F-081:relationship:O-15-F-081-05"></a>

### O-15-F-081-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-05](#ldl:F-081:scenario:F-081-05)

<a id="ldl:F-081:relationship:O-15-F-081-06"></a>

### O-15-F-081-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-06](#ldl:F-081:scenario:F-081-06)

<a id="ldl:F-081:relationship:O-15-F-081-07"></a>

### O-15-F-081-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-07](#ldl:F-081:scenario:F-081-07)

<a id="ldl:F-081:relationship:O-15-F-081-08"></a>

### O-15-F-081-08

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-08](#ldl:F-081:scenario:F-081-08)

<a id="ldl:F-081:relationship:O-15-F-081-09"></a>

### O-15-F-081-09

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-081#scenario/F-081-09](#ldl:F-081:scenario:F-081-09)
