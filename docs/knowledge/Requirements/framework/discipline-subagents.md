<!-- Generated from ldl/requirements/framework/discipline-subagents.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Each delivery discipline has a generated subagent, and every step works without one · F-086

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `5dc07d0bafc73ef41421b9f25fa0f16961218a30778db31d3e2ed9bf26c63317`

## Feature

<a id="ldl:F-086:feature:F-086"></a>

### F-086

**Output path**  framework/discipline-subagents.feature

**Tags**  @framework · @agent · @T-11 · @O-08

**Description**  Where a harness supports subagents, each delivery discipline is installed as one, so a step can<br>hand its independent part (a review, tests beyond Development's, a security pass) to a separate<br>context. The agents are generated from the workflow data and the guidance sets, never written by<br>hand, and a harness with no subagents loses only the separate context, never a step.

## Scenarios

<a id="ldl:F-086:scenario:F-086-01"></a>

### F-086-01 · The agents are generated from the workflow data

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/discipline-subagents.md#F-086-01

- When the framework is built
- Then there is one agent per delivery discipline, named aa- and the discipline code
- And each agent's purpose, what it owns, what it does not own, and the guidance sets it reads come from the workflow data
- And the unit tier fails when an agent differs from what its data generates

<a id="ldl:F-086:scenario:F-086-02"></a>

### F-086-02 · A plugin's skills run under the agent of the discipline they attach to

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/discipline-subagents.md#F-086-02

- Given a plugin skill attaches to the e2e-tests step
- When the Testing agent is handed work
- Then it uses that plugin skill for the part it attaches to
- And the plugin brings no agent of its own

<a id="ldl:F-086:scenario:F-086-03"></a>

### F-086-03 · The part a step hands off is named in the step

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/discipline-subagents.md#F-086-03

- When a step that hands work to a subagent runs on a harness that has the agent
- Then it gives the agent the part the step names, with the ticket, the scenarios, and the change
- And it records what the agent returns as the step's own finding, saying it came from the agent

<a id="ldl:F-086:scenario:F-086-04"></a>

### F-086-04 · Without subagents the step does the same work itself

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/discipline-subagents.md#F-086-04

- When the same step runs on a harness with no subagents
- Then it does the handed-off part in its own context
- And it produces the same artifact

## Relationships

<a id="ldl:F-086:relationship:O-08-F-086-01"></a>

### O-08-F-086-01

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-086#scenario/F-086-01](#ldl:F-086:scenario:F-086-01)

<a id="ldl:F-086:relationship:O-08-F-086-02"></a>

### O-08-F-086-02

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-086#scenario/F-086-02](#ldl:F-086:scenario:F-086-02)

<a id="ldl:F-086:relationship:O-08-F-086-03"></a>

### O-08-F-086-03

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-086#scenario/F-086-03](#ldl:F-086:scenario:F-086-03)

<a id="ldl:F-086:relationship:O-08-F-086-04"></a>

### O-08-F-086-04

aa-sdlc/framework@1.0.0#policy/O-08 → governs → [F-086#scenario/F-086-04](#ldl:F-086:scenario:F-086-04)
