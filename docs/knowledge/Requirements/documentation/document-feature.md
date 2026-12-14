<!-- Generated from ldl/requirements/documentation/document-feature.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-doc-document-feature documents a ticket from its scenarios · F-016

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `b1ef2d040004393e788ad9ff23c07dd4a20b4b9f5eea9ae43ace3993ce425e53`

## Feature

<a id="ldl:F-016:feature:F-016"></a>

### F-016

**Output path**  documentation/document-feature.feature

**Tags**  @agent · @documentation · @O-16

**Description**  Write or update the user-facing and developer-facing documentation for a ticket, written<br>from its scenarios and verified against the running software, in the places the project<br>keeps each kind, linked from the ticket and the feature's knowledge base page.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket whose change has merged, with scenarios and configured documentation locations

## Scenarios

<a id="ldl:F-016:scenario:F-016-01"></a>

### F-016-01 · Documentation is written where the project keeps it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-01

- When "/aa-doc-document-feature" starts
- Then it reads the documentation locations from the project config or the knowledge base
- And developer documentation goes in the documents folder
- And user documentation goes in the knowledge base or the configured user documentation location
- And no new location is invented

<a id="ldl:F-016:scenario:F-016-02"></a>

### F-016-02 · The feature is run before it is described

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-02

- When "/aa-doc-document-feature" writes the user documentation
- Then it has walked each scenario against the running software
- And a user can do what each scenario describes by following the documentation

<a id="ldl:F-016:scenario:F-016-03"></a>

### F-016-03 · The software and a scenario disagree

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-03

- Given the running software does not do what a scenario says
- When "/aa-doc-document-feature" finds this
- Then a question naming the difference is on the ticket
- And the documentation describes what the scenario says, not what the software does

<a id="ldl:F-016:scenario:F-016-04"></a>

### F-016-04 · Scenarios are linked or embedded, never restated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-04

- When "/aa-doc-document-feature" refers to a scenario
- Then the documentation links to or embeds the scenario
- And no prose copy of the scenario exists

<a id="ldl:F-016:scenario:F-016-05"></a>

### F-016-05 · The unhappy path is documented

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-05

- Given a scenario describes what happens when the feature goes wrong
- When "/aa-doc-document-feature" writes the user documentation
- Then the documentation says what the user sees and what to do next

<a id="ldl:F-016:scenario:F-016-06"></a>

### F-016-06 · A developer can find the feature and its tests

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-06

- When "/aa-doc-document-feature" writes the developer documentation
- Then it names where the feature lives, its configuration keys and environment templates, and any migration
- And it names how the feature is tested at each tier and how to run those tests from the root test script

<a id="ldl:F-016:scenario:F-016-07"></a>

### F-016-07 · The change is staged, linked, and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/document-feature.md#F-016-07

- When "/aa-doc-document-feature" finishes
- Then the documentation links to the ticket and the feature's knowledge base page and both link back
- And the changes are staged as one change set with a docs-typed Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-016:relationship:O-16-F-016-01"></a>

### O-16-F-016-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-01](#ldl:F-016:scenario:F-016-01)

<a id="ldl:F-016:relationship:O-16-F-016-02"></a>

### O-16-F-016-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-02](#ldl:F-016:scenario:F-016-02)

<a id="ldl:F-016:relationship:O-16-F-016-03"></a>

### O-16-F-016-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-03](#ldl:F-016:scenario:F-016-03)

<a id="ldl:F-016:relationship:O-16-F-016-04"></a>

### O-16-F-016-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-04](#ldl:F-016:scenario:F-016-04)

<a id="ldl:F-016:relationship:O-16-F-016-05"></a>

### O-16-F-016-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-05](#ldl:F-016:scenario:F-016-05)

<a id="ldl:F-016:relationship:O-16-F-016-06"></a>

### O-16-F-016-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-06](#ldl:F-016:scenario:F-016-06)

<a id="ldl:F-016:relationship:O-16-F-016-07"></a>

### O-16-F-016-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-016#scenario/F-016-07](#ldl:F-016:scenario:F-016-07)
