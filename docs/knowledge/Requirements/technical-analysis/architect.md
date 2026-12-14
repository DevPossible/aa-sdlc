<!-- Generated from ldl/requirements/technical-analysis/architect.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ta-architect decides the shape of the system with the reasons · F-073

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d11c52f0bb824715db8365d3f1249467b9117405b5dc66d1217bd1dcdb8d5709`

## Feature

<a id="ldl:F-073:feature:F-073"></a>

### F-073

**Output path**  technical-analysis/architect.feature

**Tags**  @agent · @technical-analysis · @O-04 · @O-18 · @O-20

**Description**  Decide the components, boundaries, integrations, data, and technology stack for an epic,<br>each traced to the scenario that requires it or the decision record that justifies it, and<br>record every significant choice as a numbered, dated, immutable decision record.

**Background**

- Given a project bootstrapped with "aa init"
- And an epic with feature files and a technical constraints document

## Scenarios

<a id="ldl:F-073:scenario:F-073-01"></a>

### F-073-01 · Every scenario traces to the components that satisfy it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-01

- When "/aa-ta-architect" writes the system architecture
- Then the architecture lists every scenario and the components that satisfy it
- And it shows every integration boundary and the responsibility of each component

<a id="ldl:F-073:scenario:F-073-02"></a>

### F-073-02 · Nothing enters the architecture without a scenario or a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-02

- Given the feature files describe one consumer of a notification
- When "/aa-ta-architect" designs the notification boundary
- Then no extension point for further consumers is added
- And every component, boundary, and extension point names the scenario or decision record behind it

<a id="ldl:F-073:scenario:F-073-03"></a>

### F-073-03 · Each technology choice has a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-03

- When "/aa-ta-architect" writes the technology stack document
- Then every technology choice cites a decision record
- And each record is numbered next in the repository sequence, dated, and lists the options rejected
- And the constraints imposed on Development and Operations are stated explicitly

<a id="ldl:F-073:scenario:F-073-04"></a>

### F-073-04 · A changed choice supersedes rather than edits

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-04

- Given an accepted decision record chose a storage approach
- When "/aa-ta-architect" reaches a different conclusion
- Then a new decision record is written that supersedes the old one and links back to it
- And the old record is not edited

<a id="ldl:F-073:scenario:F-073-05"></a>

### F-073-05 · An unknown is time-boxed, not designed around

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-05

- Given a scenario depends on behaviour nobody can confirm
- When "/aa-ta-architect" meets it
- Then a time box is stated before investigating
- And an unknown that survives the box becomes a spike ticket and a labelled assumption on the epic

<a id="ldl:F-073:scenario:F-073-06"></a>

### F-073-06 · The architecture is staged and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/architect.md#F-073-06

- When "/aa-ta-architect" finishes
- Then the architecture and its decision records are linked from the epic and the knowledge base page
- And the changed files are staged with a Conventional Commit message naming the epic
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-073:relationship:O-04-F-073-01"></a>

### O-04-F-073-01

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-01](#ldl:F-073:scenario:F-073-01)

<a id="ldl:F-073:relationship:O-18-F-073-01"></a>

### O-18-F-073-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-01](#ldl:F-073:scenario:F-073-01)

<a id="ldl:F-073:relationship:O-20-F-073-01"></a>

### O-20-F-073-01

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-01](#ldl:F-073:scenario:F-073-01)

<a id="ldl:F-073:relationship:O-04-F-073-02"></a>

### O-04-F-073-02

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-02](#ldl:F-073:scenario:F-073-02)

<a id="ldl:F-073:relationship:O-18-F-073-02"></a>

### O-18-F-073-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-02](#ldl:F-073:scenario:F-073-02)

<a id="ldl:F-073:relationship:O-20-F-073-02"></a>

### O-20-F-073-02

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-02](#ldl:F-073:scenario:F-073-02)

<a id="ldl:F-073:relationship:O-04-F-073-03"></a>

### O-04-F-073-03

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-03](#ldl:F-073:scenario:F-073-03)

<a id="ldl:F-073:relationship:O-18-F-073-03"></a>

### O-18-F-073-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-03](#ldl:F-073:scenario:F-073-03)

<a id="ldl:F-073:relationship:O-20-F-073-03"></a>

### O-20-F-073-03

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-03](#ldl:F-073:scenario:F-073-03)

<a id="ldl:F-073:relationship:O-04-F-073-04"></a>

### O-04-F-073-04

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-04](#ldl:F-073:scenario:F-073-04)

<a id="ldl:F-073:relationship:O-18-F-073-04"></a>

### O-18-F-073-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-04](#ldl:F-073:scenario:F-073-04)

<a id="ldl:F-073:relationship:O-20-F-073-04"></a>

### O-20-F-073-04

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-04](#ldl:F-073:scenario:F-073-04)

<a id="ldl:F-073:relationship:O-04-F-073-05"></a>

### O-04-F-073-05

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-05](#ldl:F-073:scenario:F-073-05)

<a id="ldl:F-073:relationship:O-18-F-073-05"></a>

### O-18-F-073-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-05](#ldl:F-073:scenario:F-073-05)

<a id="ldl:F-073:relationship:O-20-F-073-05"></a>

### O-20-F-073-05

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-05](#ldl:F-073:scenario:F-073-05)

<a id="ldl:F-073:relationship:O-04-F-073-06"></a>

### O-04-F-073-06

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-073#scenario/F-073-06](#ldl:F-073:scenario:F-073-06)

<a id="ldl:F-073:relationship:O-18-F-073-06"></a>

### O-18-F-073-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-073#scenario/F-073-06](#ldl:F-073:scenario:F-073-06)

<a id="ldl:F-073:relationship:O-20-F-073-06"></a>

### O-20-F-073-06

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-073#scenario/F-073-06](#ldl:F-073:scenario:F-073-06)
