<!-- Generated from ldl/requirements/business-analysis/discover.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ba-discover captures what stakeholders need as draft scenarios · F-003

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `125e3dc98eeead596a966423b1a8387675a53504c9910e6128c578ceb278d577`

## Feature

<a id="ldl:F-003:feature:F-003"></a>

### F-003

**Output path**  business-analysis/discover.feature

**Tags**  @agent · @business-analysis · @O-01 · @O-15

**Description**  Capture stakeholder input as Draft scenarios on feature pages in the knowledge base from the<br>first pass, tagged with the epic, with a question log on the epic for everything not yet<br>answered. No feature file is written; the repository gets a scenario by pulling its page once<br>the scenario is Approved.<br>A screenshot or mock-up that arrives as the request is treated as evidence, not as the<br>requirement.

**Background**

- Given a project bootstrapped with "aa init"
- And an anchor epic with an outcome and a transcript of a stakeholder conversation

## Scenarios

<a id="ldl:F-003:scenario:F-003-01"></a>

### F-003-01 · Needs are written as Gherkin from the first pass

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-01

- When "/aa-ba-discover" captures the stated needs
- Then each need is a Draft scenario on a feature page under the project's Requirements section
- And each scenario is tagged with the epic
- And the feature description states the business objectives and the scope boundaries
- And no feature file is written

<a id="ldl:F-003:scenario:F-003-02"></a>

### F-003-02 · A screenshot is a witness, not a specification

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-02

- Given the request arrived as a screenshot
- When "/aa-ba-discover" starts
- Then it writes the goals and scenarios the screenshot implies
- And what the screenshot does not show is logged as questions on the epic
- And the screenshot is not recorded as the requirement

<a id="ldl:F-003:scenario:F-003-03"></a>

### F-003-03 · Silence becomes a question

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-03

- Given the stakeholder said nothing about what happens when the input is invalid
- When "/aa-ba-discover" reviews the draft scenarios
- Then a question about the error case is added to the question log
- And the question has its context and an owner
- And no behaviour is assumed for it

<a id="ldl:F-003:scenario:F-003-04"></a>

### F-003-04 · An out-of-scope need is an explicit non-requirement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-04

- Given the stakeholder asked for something outside the epic's outcome
- When "/aa-ba-discover" captures it
- Then it is recorded as an explicit non-requirement in the feature description
- And it is not silently dropped

<a id="ldl:F-003:scenario:F-003-05"></a>

### F-003-05 · An existing scenario is not written twice

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-05

- Given an existing feature page already states one of the needs
- When "/aa-ba-discover" captures the needs
- Then the existing scenario is linked from the epic
- And no duplicate scenario is written

<a id="ldl:F-003:scenario:F-003-06"></a>

### F-003-06 · A requirement found only in the ticket is a conflict

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-06

- Given the epic description states a requirement that no feature page contains
- When "/aa-ba-discover" checks where the truth lives
- Then it raises the requirement as a conflict on the epic
- And it does not absorb it silently

<a id="ldl:F-003:scenario:F-003-07"></a>

### F-003-07 · The pages are linked and presented, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-07

- When "/aa-ba-discover" finishes
- Then the epic links to each feature page and its scenario ids, and each page links back
- And where the pages are in the documents folder, the new and changed pages are staged with a Conventional Commit message
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-003:scenario:F-003-08"></a>

### F-003-08 · A requirement found only in a feature file is a conflict

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/discover.md#F-003-08

**Tags**  @G-18

- Given a feature file in the repository states a requirement that no feature page generates
- When "/aa-ba-discover" checks where the truth lives
- Then it raises the requirement as a conflict on the epic
- And it does not absorb it into a page silently

## Relationships

<a id="ldl:F-003:relationship:O-01-F-003-01"></a>

### O-01-F-003-01

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-01](#ldl:F-003:scenario:F-003-01)

<a id="ldl:F-003:relationship:O-15-F-003-01"></a>

### O-15-F-003-01

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-01](#ldl:F-003:scenario:F-003-01)

<a id="ldl:F-003:relationship:O-01-F-003-02"></a>

### O-01-F-003-02

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-02](#ldl:F-003:scenario:F-003-02)

<a id="ldl:F-003:relationship:O-15-F-003-02"></a>

### O-15-F-003-02

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-02](#ldl:F-003:scenario:F-003-02)

<a id="ldl:F-003:relationship:O-01-F-003-03"></a>

### O-01-F-003-03

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-03](#ldl:F-003:scenario:F-003-03)

<a id="ldl:F-003:relationship:O-15-F-003-03"></a>

### O-15-F-003-03

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-03](#ldl:F-003:scenario:F-003-03)

<a id="ldl:F-003:relationship:O-01-F-003-04"></a>

### O-01-F-003-04

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-04](#ldl:F-003:scenario:F-003-04)

<a id="ldl:F-003:relationship:O-15-F-003-04"></a>

### O-15-F-003-04

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-04](#ldl:F-003:scenario:F-003-04)

<a id="ldl:F-003:relationship:O-01-F-003-05"></a>

### O-01-F-003-05

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-05](#ldl:F-003:scenario:F-003-05)

<a id="ldl:F-003:relationship:O-15-F-003-05"></a>

### O-15-F-003-05

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-05](#ldl:F-003:scenario:F-003-05)

<a id="ldl:F-003:relationship:O-01-F-003-06"></a>

### O-01-F-003-06

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-06](#ldl:F-003:scenario:F-003-06)

<a id="ldl:F-003:relationship:O-15-F-003-06"></a>

### O-15-F-003-06

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-06](#ldl:F-003:scenario:F-003-06)

<a id="ldl:F-003:relationship:O-01-F-003-07"></a>

### O-01-F-003-07

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-07](#ldl:F-003:scenario:F-003-07)

<a id="ldl:F-003:relationship:O-15-F-003-07"></a>

### O-15-F-003-07

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-07](#ldl:F-003:scenario:F-003-07)

<a id="ldl:F-003:relationship:O-01-F-003-08"></a>

### O-01-F-003-08

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-003#scenario/F-003-08](#ldl:F-003:scenario:F-003-08)

<a id="ldl:F-003:relationship:O-15-F-003-08"></a>

### O-15-F-003-08

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-003#scenario/F-003-08](#ldl:F-003:scenario:F-003-08)
