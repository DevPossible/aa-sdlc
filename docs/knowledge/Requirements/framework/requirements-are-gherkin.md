<!-- Generated from ldl/requirements/framework/requirements-are-gherkin.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# The knowledge base holds the requirements; feature files are pulled from it · F-037

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `234781d9d12be61e57c7fd5c47875180142de2af95ba9074666d31facea7ec1a`

## Feature

<a id="ldl:F-037:feature:F-037"></a>

### F-037

**Output path**  framework/requirements-are-gherkin.feature

**Tags**  @framework · @agent · @T-12 · @T-14 · @O-01

**Description**  Every project using the framework, and the framework itself, keeps its requirements as feature<br>pages in its knowledge base, in structured tables anyone can read and edit. The repository's<br>feature files are pulled from the pages per ticket, carry a provenance header, and are never<br>edited by hand. The ticket system stays the truth for work state; the pages are the truth for<br>what the software must do.

**Background**

- Given a project bootstrapped with "aa init"
- And the project has a features folder

## Scenarios

<a id="ldl:F-037:scenario:F-037-01"></a>

### F-037-01 · A new requirement starts as a scenario

**Status**  Retired

**Tags**  @R-16

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-01

- When a requirement is captured during discover or refine-requirements
- Then it is written as a scenario in a feature file in the features folder
- And it is not considered captured until the feature file contains it

<a id="ldl:F-037:scenario:F-037-02"></a>

### F-037-02 · Every scenario is linked to a ticket

**Status**  Retired

**Tags**  @R-02

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-02

- Given a scenario exists in a feature file
- When the tooling next runs a step that touches requirements
- Then the scenario carries a tag naming its anchor ticket
- And the ticket links back to the feature file and scenario

<a id="ldl:F-037:scenario:F-037-03"></a>

### F-037-03 · Every feature is linked to a knowledge base page

**Status**  Retired

**Tags**  @R-03

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-03

- Given a feature file exists
- When the tooling next runs a step that touches requirements
- Then the feature description names its knowledge base page
- And the page carries the feature's narrative and links back to the feature file

<a id="ldl:F-037:scenario:F-037-04"></a>

### F-037-04 · Changing a scenario propagates outward

**Status**  Retired

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-04

- Given a scenario, its ticket, and its knowledge base page are aligned
- When the scenario is changed in the feature file
- Then the tooling updates the ticket's acceptance criteria to match
- And the tooling updates the knowledge base page to match
- And the anchor ticket records that the requirement changed

<a id="ldl:F-037:scenario:F-037-05"></a>

### F-037-05 · A requirement changed outside the feature file is a conflict, not a change

**Status**  Retired

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-05

- Given a scenario, its ticket, and its knowledge base page are aligned
- When the acceptance criteria are edited in the ticket alone
- Then the tooling reports a conflict between the ticket and the feature file
- And it does not silently rewrite either side
- And the user decides which is correct

<a id="ldl:F-037:scenario:F-037-06"></a>

### F-037-06 · Feature files are the business-facing tests

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-06

**Tags**  @R-11 · @R-17

- Given a project with a tool that can execute feature files
- When generate-tests runs for a ticket
- Then the scenarios for that ticket are the business-facing test cases
- And no separate acceptance criteria document is produced

<a id="ldl:F-037:scenario:F-037-07"></a>

### F-037-07 · The framework dogfoods its own rule

**Status**  Retired

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-07

- Given the aa-sdlc repository
- Then its own requirements are feature files under features/
- And the requirements registry document is an index derived from them

<a id="ldl:F-037:scenario:F-037-08"></a>

### F-037-08 · Features and scenarios carry stable ids

**Status**  Retired

**Tags**  @O-01

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-08

- When a feature or a scenario is written during discover or refine-requirements
- Then the feature carries an id tag unique in the repository
- And each scenario carries an id derived from its feature's id
- And an id is never renumbered or reused, even when a scenario is moved or deleted

<a id="ldl:F-037:scenario:F-037-09"></a>

### F-037-09 · Tests name the scenarios they prove

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-09

**Tags**  @O-01

- When a test is written during implement, generate-tests, or e2e-tests
- Then the test names the ids of the scenarios it proves, in the form its test framework supports
- And a scenario with no test naming its id is reported as not covered

<a id="ldl:F-037:scenario:F-037-10"></a>

### F-037-10 · A new requirement starts on a feature page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-10

**Tags**  @R-03 · @R-16

- When a requirement is captured during discover or refine-requirements
- Then it is written as a Draft scenario on a feature page under the project's Requirements section, in its topic
- And no feature file is written for it until the scenario is Approved and a ticket pulls it

<a id="ldl:F-037:scenario:F-037-11"></a>

### F-037-11 · Every Approved scenario is linked to a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-11

**Tags**  @R-02

- Given an Approved scenario on a feature page
- Then the scenario carries a tag naming the ticket that asked for it
- And the ticket links to the feature page and names the scenario id

<a id="ldl:F-037:scenario:F-037-12"></a>

### F-037-12 · Each ticket begins by pulling its features

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-12

**Tags**  @R-27

- Given a ticket that links to feature pages
- When any anchored step starts on the ticket
- Then it pulls the Approved scenarios of those pages into the features folder
- And each feature file names its page and the page version in its provenance header
- And the ticket records the page versions pulled

<a id="ldl:F-037:scenario:F-037-13"></a>

### F-037-13 · Only Approved scenarios reach the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-13

- Given a feature page with Draft, Approved, and Retired scenarios
- When the page is pulled
- Then the feature file holds the Approved scenarios only
- And a page with no Approved scenario generates no feature file

<a id="ldl:F-037:scenario:F-037-14"></a>

### F-037-14 · A requirement changes on its page, through a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-14

**Tags**  @O-19

- Given an Approved scenario and the feature file pulled from it
- When the requirement must change
- Then the change is made on the feature page, under a ticket that records why
- And the next pull for that ticket brings the change into the repository

<a id="ldl:F-037:scenario:F-037-15"></a>

### F-037-15 · A feature file edited in the repository is caught at review

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-15

**Tags**  @O-17

- Given a feature file that differs from what its page generates, or that no page generates
- When the change is checked before the commit or in the pipeline
- Then the check fails and names the file
- And it says to change the page and pull it instead
- And the check needs no access to the knowledge base, because the provenance header carries a checksum

<a id="ldl:F-037:scenario:F-037-16"></a>

### F-037-16 · A change found while building is proposed back to the page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-16

**Tags**  @O-13

- Given an implementer finds a scenario wrong or missing while building
- When they write the change they need
- Then it is converted to the page format and proposed on the feature page for its owner to approve
- And the repository gets the change only by pulling the page once it is Approved

<a id="ldl:F-037:scenario:F-037-17"></a>

### F-037-17 · Ids are assigned on the page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-17

**Tags**  @O-01 · @G-49

- When a feature or a scenario is added to a page with its id cell empty
- Then it is given the next free id, unique in the project for a feature and within its feature for a scenario
- And an id is never renumbered or reused, even when a scenario is moved or retired

<a id="ldl:F-037:scenario:F-037-18"></a>

### F-037-18 · With no knowledge base, the documents folder holds the pages

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-18

**Tags**  @R-03 · @R-06

- Given a project with no knowledge base in scope
- Then its feature pages are markdown files under the documents folder's knowledge folder, in the same format
- And moving them into a knowledge base later is an upload, not a rewrite

<a id="ldl:F-037:scenario:F-037-19"></a>

### F-037-19 · Only the project's own pages are read

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-19

**Tags**  @T-14

- Given a knowledge base space shared with other projects
- When features are pulled, counted, or checked
- Then only pages under the project's own root are read
- And no other project's page is changed

<a id="ldl:F-037:scenario:F-037-20"></a>

### F-037-20 · The framework dogfoods its own rule

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/requirements-are-gherkin.md#F-037-20

- Given the aa-sdlc repository
- Then its own requirements are feature pages under docs/knowledge/Requirements
- And the feature files under features/ are generated from them and checked by the unit tier

## Relationships

<a id="ldl:F-037:relationship:establish-pages"></a>

### establish-pages

aa-sdlc/framework@1.0.0#decision/ADR19 → establishes → aa-sdlc/framework@1.0.0#policy/O-01

<a id="ldl:F-037:relationship:O-01-F-037-06"></a>

### O-01-F-037-06

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-06](#ldl:F-037:scenario:F-037-06)

<a id="ldl:F-037:relationship:O-01-F-037-09"></a>

### O-01-F-037-09

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-09](#ldl:F-037:scenario:F-037-09)

<a id="ldl:F-037:relationship:O-01-F-037-10"></a>

### O-01-F-037-10

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-10](#ldl:F-037:scenario:F-037-10)

<a id="ldl:F-037:relationship:O-01-F-037-11"></a>

### O-01-F-037-11

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-11](#ldl:F-037:scenario:F-037-11)

<a id="ldl:F-037:relationship:O-01-F-037-12"></a>

### O-01-F-037-12

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-12](#ldl:F-037:scenario:F-037-12)

<a id="ldl:F-037:relationship:O-01-F-037-13"></a>

### O-01-F-037-13

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-13](#ldl:F-037:scenario:F-037-13)

<a id="ldl:F-037:relationship:O-01-F-037-14"></a>

### O-01-F-037-14

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-14](#ldl:F-037:scenario:F-037-14)

<a id="ldl:F-037:relationship:O-19-F-037-14"></a>

### O-19-F-037-14

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-037#scenario/F-037-14](#ldl:F-037:scenario:F-037-14)

<a id="ldl:F-037:relationship:O-01-F-037-15"></a>

### O-01-F-037-15

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-15](#ldl:F-037:scenario:F-037-15)

<a id="ldl:F-037:relationship:O-17-F-037-15"></a>

### O-17-F-037-15

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-037#scenario/F-037-15](#ldl:F-037:scenario:F-037-15)

<a id="ldl:F-037:relationship:O-01-F-037-16"></a>

### O-01-F-037-16

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-16](#ldl:F-037:scenario:F-037-16)

<a id="ldl:F-037:relationship:O-13-F-037-16"></a>

### O-13-F-037-16

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-037#scenario/F-037-16](#ldl:F-037:scenario:F-037-16)

<a id="ldl:F-037:relationship:O-01-F-037-17"></a>

### O-01-F-037-17

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-17](#ldl:F-037:scenario:F-037-17)

<a id="ldl:F-037:relationship:O-01-F-037-18"></a>

### O-01-F-037-18

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-18](#ldl:F-037:scenario:F-037-18)

<a id="ldl:F-037:relationship:O-01-F-037-19"></a>

### O-01-F-037-19

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-19](#ldl:F-037:scenario:F-037-19)

<a id="ldl:F-037:relationship:O-01-F-037-20"></a>

### O-01-F-037-20

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-037#scenario/F-037-20](#ldl:F-037:scenario:F-037-20)
