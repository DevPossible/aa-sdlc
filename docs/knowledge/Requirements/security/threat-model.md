<!-- Generated from ldl/requirements/security/threat-model.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-sec-threat-model turns threats into decisions and testable requirements · F-069

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `1cbf88da1b35fc83c2ffb607e26115c9499eaaac64ab59347aad60ad86dd86e1`

## Feature

<a id="ldl:F-069:feature:F-069"></a>

### F-069

**Output path**  security/threat-model.feature

**Tags**  @agent · @security · @O-18

**Description**  Work through the architecture from an attacker's view, following the data across every<br>trust boundary, rate each threat and decide to mitigate, accept, or transfer it with a<br>reason, and turn every mitigation into a scenario in the features folder and a ticket.

**Background**

- Given a project bootstrapped with "aa init"
- And an epic with a system architecture, a technology stack document, and feature files

## Scenarios

<a id="ldl:F-069:scenario:F-069-01"></a>

### F-069-01 · Every boundary and flow is considered

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-01

- When "/aa-sec-threat-model" writes the threat model
- Then the model lists the assets, every trust boundary they cross, and every data flow in the architecture
- And every threat is recorded against the boundary it applies to

<a id="ldl:F-069:scenario:F-069-02"></a>

### F-069-02 · Every threat has a rating and a decision

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-02

- When "/aa-sec-threat-model" rates the threats
- Then every threat has a rating from impact and likelihood
- And every threat has one decision of mitigate, accept, or transfer, with a reason
- And an accepted risk names its owner

<a id="ldl:F-069:scenario:F-069-03"></a>

### F-069-03 · A security posture decision is a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-03

- Given a threat is accepted rather than mitigated
- When "/aa-sec-threat-model" records the acceptance
- Then a decision record is written, numbered next in the sequence and dated
- And the record is linked from the epic

<a id="ldl:F-069:scenario:F-069-04"></a>

### F-069-04 · Every mitigation is a scenario a test can verify

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-04

- Given a threat is to be mitigated by limiting payload size
- When "/aa-sec-threat-model" writes the security requirement
- Then a scenario exists in the features folder with a hostile action and an observable outcome
- And the scenario is tagged with its ticket and the feature names its knowledge base page
- And no requirement reads only as an instruction such as "validate input"

<a id="ldl:F-069:scenario:F-069-05"></a>

### F-069-05 · Every mitigation is a ticket someone can build

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-05

- When "/aa-sec-threat-model" raises the security requirements
- Then each mitigation has a ticket in the configured ticket project as a child of the epic
- And each ticket links to its scenario

<a id="ldl:F-069:scenario:F-069-06"></a>

### F-069-06 · The new scenarios are staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-06

- When "/aa-sec-threat-model" finishes
- Then the threat model is in the knowledge base and linked from the epic
- And the new feature files are staged with a Conventional Commit message naming the epic
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-069:scenario:F-069-07"></a>

### F-069-07 · The threats are enumerated by a separate mind where one is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/threat-model.md#F-069-07

- Given the harness has explicit authorization to run the aa-sec subagent
- When "/aa-sec-threat-model" runs
- Then it hands following the data, enumerating the threats, and rating them to the aa-sec subagent
- And where no separate reviewer is authorized or available it does that work itself

## Relationships

<a id="ldl:F-069:relationship:O-18-F-069-01"></a>

### O-18-F-069-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-01](#ldl:F-069:scenario:F-069-01)

<a id="ldl:F-069:relationship:O-18-F-069-02"></a>

### O-18-F-069-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-02](#ldl:F-069:scenario:F-069-02)

<a id="ldl:F-069:relationship:O-18-F-069-03"></a>

### O-18-F-069-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-03](#ldl:F-069:scenario:F-069-03)

<a id="ldl:F-069:relationship:O-18-F-069-04"></a>

### O-18-F-069-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-04](#ldl:F-069:scenario:F-069-04)

<a id="ldl:F-069:relationship:O-18-F-069-05"></a>

### O-18-F-069-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-05](#ldl:F-069:scenario:F-069-05)

<a id="ldl:F-069:relationship:O-18-F-069-06"></a>

### O-18-F-069-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-06](#ldl:F-069:scenario:F-069-06)

<a id="ldl:F-069:relationship:O-18-F-069-07"></a>

### O-18-F-069-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-069#scenario/F-069-07](#ldl:F-069:scenario:F-069-07)
