<!-- Generated from ldl/requirements/documentation/maintain-docs.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-doc-maintain-docs audits feature files and documentation against the feature pages · F-017

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `3eb139e3bde55f474280153618fe02ffed73306ec4ad1be92d1c8770afc4c0a3`

## Feature

<a id="ldl:F-017:feature:F-017"></a>

### F-017

**Output path**  documentation/maintain-docs.feature

**Tags**  @agent · @documentation · @O-16 · @T-12

**Description**  Walk from the feature pages outward: check that every feature file in the repository was<br>pulled from its page, unedited, and is current with it, then check the rest of the<br>documentation against the pages, the code, and the running software. Fix what has drifted,<br>delete what describes something that no longer exists, surface contradictions as conflicts,<br>and report what was checked, fixed, and ticketed.

**Background**

- Given a project bootstrapped with "aa init"
- And a maintenance ticket and a previous documentation health report naming the revision and page versions it audited

## Scenarios

<a id="ldl:F-017:scenario:F-017-01"></a>

### F-017-01 · The scope is the changes since the last audit

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-01

- When "/aa-doc-maintain-docs" starts
- Then it computes the range of changes merged since the revision the last report audited
- And it lists the feature pages, feature files, code, and documents changed in that range
- And it records the head revision and the page versions this audit is made against

<a id="ldl:F-017:scenario:F-017-02"></a>

### F-017-02 · A page behind its feature file is fixed from the feature file

**Status**  Retired

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-02

- Given a feature file changed and its knowledge base page did not
- When "/aa-doc-maintain-docs" compares them
- Then the page is updated to match the feature file
- And the fix is listed in the health report

<a id="ldl:F-017:scenario:F-017-03"></a>

### F-017-03 · A document that states what no scenario states is a conflict

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-03

- Given a knowledge base page or a document describes behaviour no scenario on the feature pages states
- When "/aa-doc-maintain-docs" compares them
- Then a question naming the document and the behaviour is on the ticket
- And neither the feature page nor the document is changed to hide the difference

<a id="ldl:F-017:scenario:F-017-04"></a>

### F-017-04 · Documentation for something that no longer exists is deleted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-04

- Given a document in the documents folder describes a component that is no longer in the code
- When "/aa-doc-maintain-docs" checks the documents folder
- Then the document is deleted
- And the deletion is listed in the health report

<a id="ldl:F-017:scenario:F-017-05"></a>

### F-017-05 · What needs an owner becomes a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-05

- Given a finding that needs a decision this run cannot make
- When "/aa-doc-maintain-docs" sorts its findings
- Then a ticket in the configured project carries the finding
- And the anchor ticket and the health report link to it

<a id="ldl:F-017:scenario:F-017-06"></a>

### F-017-06 · The health report lives in the knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-06

- When "/aa-doc-maintain-docs" finishes
- Then a health report in the knowledge base lists the revision range and page versions, what was checked, fixed, deleted, ticketed, and not checked
- And the report is linked from the ticket

<a id="ldl:F-017:scenario:F-017-07"></a>

### F-017-07 · Fixes are staged on a branch and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-07

- When "/aa-doc-maintain-docs" finishes
- Then the documentation changes are on a branch that references the ticket
- And they are staged as one change set with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-017:scenario:F-017-08"></a>

### F-017-08 · A feature file behind its page is pulled again

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-08

**Tags**  @R-46

- Given a feature page changed and the feature file pulled from it did not
- When "/aa-doc-maintain-docs" checks the feature files against their pages
- Then the feature file is brought up to date by pulling the page
- And the page is not changed to match the feature file
- And the fix is listed in the health report

<a id="ldl:F-017:scenario:F-017-09"></a>

### F-017-09 · A feature file edited by hand is restored from its page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-09

**Tags**  @G-18 · @R-46

- Given a feature file with no provenance header or a checksum that no longer matches
- When "/aa-doc-maintain-docs" runs the feature-file check
- Then the check's output is quoted in the health report
- And the feature file is restored by pulling its page
- And a change the edit meant is proposed on the page for its owner to approve

<a id="ldl:F-017:scenario:F-017-10"></a>

### F-017-10 · A feature file no page generates is a conflict

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/documentation/maintain-docs.md#F-017-10

**Tags**  @T-12 · @R-46

- Given a feature file that no feature page generates
- When "/aa-doc-maintain-docs" runs the feature-file check
- Then a question naming the feature file is on the ticket
- And the feature file is neither absorbed into a page nor deleted without its owner's word

## Relationships

<a id="ldl:F-017:relationship:O-16-F-017-01"></a>

### O-16-F-017-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-01](#ldl:F-017:scenario:F-017-01)

<a id="ldl:F-017:relationship:O-16-F-017-03"></a>

### O-16-F-017-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-03](#ldl:F-017:scenario:F-017-03)

<a id="ldl:F-017:relationship:O-16-F-017-04"></a>

### O-16-F-017-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-04](#ldl:F-017:scenario:F-017-04)

<a id="ldl:F-017:relationship:O-16-F-017-05"></a>

### O-16-F-017-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-05](#ldl:F-017:scenario:F-017-05)

<a id="ldl:F-017:relationship:O-16-F-017-06"></a>

### O-16-F-017-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-06](#ldl:F-017:scenario:F-017-06)

<a id="ldl:F-017:relationship:O-16-F-017-07"></a>

### O-16-F-017-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-07](#ldl:F-017:scenario:F-017-07)

<a id="ldl:F-017:relationship:O-16-F-017-08"></a>

### O-16-F-017-08

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-08](#ldl:F-017:scenario:F-017-08)

<a id="ldl:F-017:relationship:O-16-F-017-09"></a>

### O-16-F-017-09

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-09](#ldl:F-017:scenario:F-017-09)

<a id="ldl:F-017:relationship:O-16-F-017-10"></a>

### O-16-F-017-10

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-017#scenario/F-017-10](#ldl:F-017:scenario:F-017-10)
