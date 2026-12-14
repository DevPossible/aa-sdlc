<!-- Generated from ldl/requirements/framework/one-person-or-fifteen.requirements.ton by scripts/Sync-Ldl.ps1 -->

# One person or fifteen, the same framework · F-034

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `bc29a0f5aa55e7fe70bc002279091aa90318684c6ffd61cdd5eacc1b93c89e2c`

## Feature

<a id="ldl:F-034:feature:F-034"></a>

### F-034

**Output path**  framework/one-person-or-fifteen.feature

**Tags**  @framework · @agent · @T-13

**Description**  A discipline is a kind of work, not a headcount. A solo developer and a fifteen-person team<br>run the same steps, produce the same artifacts, and follow the same guidance. They differ<br>only in who performs which discipline, and the framework never asks.

## Scenarios

<a id="ldl:F-034:scenario:F-034-01"></a>

### F-034-01 · A solo developer runs every discipline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-01

- Given a project with one person and their agent
- When they work a ticket from discover through release
- Then every step they run is the same step a team would run
- And every artifact lands in the same place with the same name
- And no step asks them to hand anything to someone else

<a id="ldl:F-034:scenario:F-034-02"></a>

### F-034-02 · A team assigns disciplines to roles

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-02

- Given a project with fifteen people in distinct roles
- When the team maps disciplines to people in the knowledge base
- Then each person runs the steps of the disciplines they own
- And the artifacts, locations, and names are identical to the solo case
- And the framework does not record or require the mapping

<a id="ldl:F-034:scenario:F-034-03"></a>

### F-034-03 · Any step can be run by someone who has never seen the project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-03

- Given a step and its anchor ticket
- When a person or agent with no prior context runs the step
- Then the ticket, the feature files, and the knowledge base give them what they need
- And the step does not depend on memory of an earlier session

<a id="ldl:F-034:scenario:F-034-04"></a>

### F-034-04 · Health reports coverage, not headcount

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-04

- When "/aa-fw-health" reports on a project
- Then it reports which disciplines have steps, skills, and requirements in scope
- And it never reports how many people work on the project
- And it never marks a discipline unmet because no one is assigned to it

<a id="ldl:F-034:scenario:F-034-05"></a>

### F-034-05 · Guidance never assumes a large organisation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-05

- Given a piece of core guidance
- When it is reviewed against this tenet
- Then it does not require a role that exists only in a large organisation
- And it does not require a hand-off between two people
- And anything that does is moved to a process pack

<a id="ldl:F-034:scenario:F-034-06"></a>

### F-034-06 · The website shows both paths

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-person-or-fifteen.md#F-034-06

- When a visitor reads the framework's landing page
- Then they see the solo developer path and the team path side by side
- And both lead to the same install, the same steps, and the same artifacts
