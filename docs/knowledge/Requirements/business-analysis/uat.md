<!-- Generated from ldl/requirements/business-analysis/uat.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ba-uat confirms with stakeholders that what was built is what they meant · F-005

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `4b676c5f01e05447bc48e548fa852507e45696f22c2f598ef303284a0c8a9a2f`

## Feature

<a id="ldl:F-005:feature:F-005"></a>

### F-005

**Output path**  business-analysis/uat.feature

**Tags**  @agent · @business-analysis · @T-07 · @T-12

**Description**  Walk stakeholders through the scenarios as written against the deployed software, record<br>acceptance by name and date for each scenario, and turn every gap into a ticket or a scenario<br>change, never a note that fades.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket whose scenarios are built and deployed to an environment the stakeholder can use

## Scenarios

<a id="ldl:F-005:scenario:F-005-01"></a>

### F-005-01 · The scenarios are checked against the build before the walkthrough

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-01

- Given the ticket records the revision and the page versions it was built against
- When "/aa-ba-uat" starts
- Then it pulls the linked feature pages and compares them with the revision and page versions the ticket records
- And a scenario that changed since is noted on the ticket before the walkthrough

<a id="ldl:F-005:scenario:F-005-02"></a>

### F-005-02 · The walkthrough covers every scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-02

- When "/aa-ba-uat" writes the walkthrough order on the ticket
- Then every scenario for the ticket appears in it with the Given it needs set up
- And the scenarios themselves are the test cases, not a rewrite of them

<a id="ldl:F-005:scenario:F-005-03"></a>

### F-005-03 · The scenario is walked as written

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-03

- Given the stakeholder asks to see something the scenario does not state
- When "/aa-ba-uat" walks the scenario
- Then the Given, When, Then are walked as written
- And the request is recorded as a question on the ticket for the feature page, not as a demo step

<a id="ldl:F-005:scenario:F-005-04"></a>

### F-005-04 · Acceptance is recorded by name

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-04

- When "/aa-ba-uat" records a scenario as accepted
- Then the result names who accepted it and on what date
- And "UAT passed" on its own is not recorded as a result

<a id="ldl:F-005:scenario:F-005-05"></a>

### F-005-05 · A scenario not met becomes a ticket for Development

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-05

- Given the software does not do what a scenario says
- When "/aa-ba-uat" records the result
- Then the scenario is marked not accepted with the gap described
- And a new ticket linked to this one is raised for Development

<a id="ldl:F-005:scenario:F-005-06"></a>

### F-005-06 · A met scenario that is not what was meant is a requirement change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-06

- Given the software does what a scenario says but the stakeholder meant something else
- When "/aa-ba-uat" records the result
- Then the gap is raised as a question on the ticket and written as a Draft scenario on its feature page first
- And it is not recorded as a failure of the build

<a id="ldl:F-005:scenario:F-005-07"></a>

### F-005-07 · The results report is on the ticket and linked from the page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/business-analysis/uat.md#F-005-07

- When "/aa-ba-uat" finishes
- Then the UAT results report is on the anchor ticket
- And the knowledge base page links to it and it links back
- And any feature page it changed in the documents folder is staged and presented, not committed
