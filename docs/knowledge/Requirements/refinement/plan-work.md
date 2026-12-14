<!-- Generated from ldl/requirements/refinement/plan-work.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-rf-plan-work turns an epic and its feature pages into stories · F-058

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `0ed577b00d7d307eeb6ee1583bd50900d23d336e0a09967263f09b2040cc0acb`

## Feature

<a id="ldl:F-058:feature:F-058"></a>

### F-058

**Output path**  refinement/plan-work.feature

**Tags**  @agent · @refinement

**Description**  Break an epic into stories and tasks in the ticket system, split by scenario rather than by<br>layer, each small enough to finish in one iteration, each linked to the feature page it<br>delivers from and naming exactly the scenario ids it delivers, with dependencies as links and<br>gaps sent back as questions.

**Background**

- Given a project bootstrapped with "aa init"
- And an epic with an outcome, feature pages, an architecture, and a priority

## Scenarios

<a id="ldl:F-058:scenario:F-058-01"></a>

### F-058-01 · Every scenario reaches exactly one story

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-01

- When "/aa-rf-plan-work" creates the stories
- Then every Approved scenario on the epic's feature pages is linked to exactly one story
- And every story is a child of the epic, links to the feature page it delivers from, and names the scenario ids it delivers

<a id="ldl:F-058:scenario:F-058-02"></a>

### F-058-02 · Stories are split by scenario, not by layer

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-02

- Given a scenario needs a change in the user interface and a change in the service behind it
- When "/aa-rf-plan-work" splits the epic
- Then one story delivers that scenario end to end
- And no story is a layer of the system on its own

<a id="ldl:F-058:scenario:F-058-03"></a>

### F-058-03 · A story too large for one iteration is split again

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-03

- Given a story could not be finished in one iteration by one person or agent
- When "/aa-rf-plan-work" reviews the stories
- Then the story is split along scenario lines until each part can

<a id="ldl:F-058:scenario:F-058-04"></a>

### F-058-04 · A gap becomes a question, not a guess

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-04

- Given the feature pages say nothing about what happens when an upload fails
- When "/aa-rf-plan-work" notices
- Then a question is added to the epic for Business Analysis
- And no story invents the missing behaviour

<a id="ldl:F-058:scenario:F-058-05"></a>

### F-058-05 · Dependencies are links, not prose

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-05

- Given one story needs another finished first
- When "/aa-rf-plan-work" records the dependency
- Then it is a link between the two tickets
- And it is not only described in a ticket's text

<a id="ldl:F-058:scenario:F-058-06"></a>

### F-058-06 · The outcome is on every story

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-06

- When "/aa-rf-plan-work" writes a story
- Then the story states which outcome of the epic it serves

<a id="ldl:F-058:scenario:F-058-07"></a>

### F-058-07 · A size is grounded in thinking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-07

- When "/aa-rf-plan-work" sizes a story
- Then the story first records what changes, what is unknown, and what could go wrong
- And a number wanted before that thinking exists is given as a labelled range and not recorded as the size

<a id="ldl:F-058:scenario:F-058-08"></a>

### F-058-08 · A Draft scenario is a question, not a story

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-08

**Tags**  @G-16

- Given a feature page of the epic has a Draft scenario
- When "/aa-rf-plan-work" lists the work
- Then no story delivers the Draft scenario
- And a question on the epic asks Business Analysis to settle it

<a id="ldl:F-058:scenario:F-058-09"></a>

### F-058-09 · Ticket tags reach the feature files only by pulling

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/refinement/plan-work.md#F-058-09

**Tags**  @G-18 · @G-19 · @G-54

- When "/aa-rf-plan-work" has created the stories
- Then each scenario a story delivers carries the story's ticket tag on its feature page
- And the pages are pulled again, so the feature files carry the tags
- And no tag is added to a feature file by hand
