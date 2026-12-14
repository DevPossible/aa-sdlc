<!-- Generated from ldl/requirements/implementation-planning/plan-implementation.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ip-plan-implementation writes down how before anyone builds · F-047

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `1084b7e2e71ed6e463c23a73e61a0f82c398110eb744393d37825a268a78db31`

## Feature

<a id="ldl:F-047:feature:F-047"></a>

### F-047

**Output path**  implementation-planning/plan-implementation.feature

**Tags**  @agent · @implementation-planning · @O-10 · @O-13 · @O-20

**Description**  Before building a ticket, write down which files and components change, in what order, what<br>tests prove each step, what could go wrong, and what is still unknown. The plan lives on the<br>ticket and is confirmed before build starts.

**Background**

- Given a project bootstrapped with "aa init"
- And a refined ticket with linked scenarios and the thinking behind its size

## Scenarios

<a id="ldl:F-047:scenario:F-047-01"></a>

### F-047-01 · The plan is written from the real code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-01

- When "/aa-ip-plan-implementation" runs
- Then it reads the files it plans to change, not only the architecture
- And the plan lists the changes in build order, each with the test that proves it
- And the plan names the tiers the change touches and the risks and unknowns

<a id="ldl:F-047:scenario:F-047-02"></a>

### F-047-02 · The repository is checked against the refined revision first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-02

- Given a linked scenario changed since the ticket was refined
- When "/aa-ip-plan-implementation" starts
- Then it says what changed and whether the scenarios still hold before planning

<a id="ldl:F-047:scenario:F-047-03"></a>

### F-047-03 · Nothing speculative enters the plan

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-03

- Given the scenarios describe one export format
- When "/aa-ip-plan-implementation" plans
- Then no step introduces a format registry or a second format
- And every step serves a scenario of the ticket

<a id="ldl:F-047:scenario:F-047-04"></a>

### F-047-04 · The plan checks the size

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-04

- Given the plan reveals more work than the sizing reasoning saw
- When "/aa-ip-plan-implementation" finishes the plan
- Then the size on the ticket is revised with the reason

<a id="ldl:F-047:scenario:F-047-05"></a>

### F-047-05 · An over-specified plan is shortened before splitting

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-05

- Given the plan runs to more steps than the change it describes
- When "/aa-ip-plan-implementation" reviews it
- Then the plan is shortened to the scenarios, boundaries, risks, proof and next runnable join
- And the ticket is split only if scope, risk or dependencies prevent coherent implementation and review

<a id="ldl:F-047:scenario:F-047-06"></a>

### F-047-06 · Build waits for confirmation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/implementation-planning/plan-implementation.md#F-047-06

- When "/aa-ip-plan-implementation" presents the plan
- Then the plan is on the ticket with the revision it was written against
- And implementation does not start until the user or the ticket owner confirms it

## Relationships

<a id="ldl:F-047:relationship:O-10-F-047-01"></a>

### O-10-F-047-01

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-01](#ldl:F-047:scenario:F-047-01)

<a id="ldl:F-047:relationship:O-13-F-047-01"></a>

### O-13-F-047-01

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-01](#ldl:F-047:scenario:F-047-01)

<a id="ldl:F-047:relationship:O-20-F-047-01"></a>

### O-20-F-047-01

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-01](#ldl:F-047:scenario:F-047-01)

<a id="ldl:F-047:relationship:O-10-F-047-02"></a>

### O-10-F-047-02

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-02](#ldl:F-047:scenario:F-047-02)

<a id="ldl:F-047:relationship:O-13-F-047-02"></a>

### O-13-F-047-02

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-02](#ldl:F-047:scenario:F-047-02)

<a id="ldl:F-047:relationship:O-20-F-047-02"></a>

### O-20-F-047-02

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-02](#ldl:F-047:scenario:F-047-02)

<a id="ldl:F-047:relationship:O-10-F-047-03"></a>

### O-10-F-047-03

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-03](#ldl:F-047:scenario:F-047-03)

<a id="ldl:F-047:relationship:O-13-F-047-03"></a>

### O-13-F-047-03

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-03](#ldl:F-047:scenario:F-047-03)

<a id="ldl:F-047:relationship:O-20-F-047-03"></a>

### O-20-F-047-03

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-03](#ldl:F-047:scenario:F-047-03)

<a id="ldl:F-047:relationship:O-10-F-047-04"></a>

### O-10-F-047-04

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-04](#ldl:F-047:scenario:F-047-04)

<a id="ldl:F-047:relationship:O-13-F-047-04"></a>

### O-13-F-047-04

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-04](#ldl:F-047:scenario:F-047-04)

<a id="ldl:F-047:relationship:O-20-F-047-04"></a>

### O-20-F-047-04

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-04](#ldl:F-047:scenario:F-047-04)

<a id="ldl:F-047:relationship:O-10-F-047-05"></a>

### O-10-F-047-05

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-05](#ldl:F-047:scenario:F-047-05)

<a id="ldl:F-047:relationship:O-13-F-047-05"></a>

### O-13-F-047-05

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-05](#ldl:F-047:scenario:F-047-05)

<a id="ldl:F-047:relationship:O-20-F-047-05"></a>

### O-20-F-047-05

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-05](#ldl:F-047:scenario:F-047-05)

<a id="ldl:F-047:relationship:O-10-F-047-06"></a>

### O-10-F-047-06

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-047#scenario/F-047-06](#ldl:F-047:scenario:F-047-06)

<a id="ldl:F-047:relationship:O-13-F-047-06"></a>

### O-13-F-047-06

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-047#scenario/F-047-06](#ldl:F-047:scenario:F-047-06)

<a id="ldl:F-047:relationship:O-20-F-047-06"></a>

### O-20-F-047-06

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-047#scenario/F-047-06](#ldl:F-047:scenario:F-047-06)
