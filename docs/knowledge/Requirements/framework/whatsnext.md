<!-- Generated from ldl/requirements/framework/whatsnext.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-fw-whatsnext names the one thing to do next · F-045

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d4e2c34031725e0a151edbabe8b6a8962daceab9dcc9f97a458a4107eb070742`

## Feature

<a id="ldl:F-045:feature:F-045"></a>

### F-045

**Output path**  framework/whatsnext.feature

**Tags**  @agent · @framework · @T-03 · @T-04 · @T-10

**Description**  The step reviews the working folder, and the ticket system and knowledge base it links to, in a<br>fixed order of layers: foundation, work in flight, recent changes held to the opinions, the<br>knowledge base in step with those changes, then the next ticket. It stops at the first major<br>gap and recommends one thing, usually a command with its arguments. It changes nothing and<br>never blocks; a layer it cannot reach is reported as not checked, never as passed.

## Scenarios

<a id="ldl:F-045:scenario:F-045-01"></a>

### F-045-01 · An empty folder needs a project first

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-01

- Given an empty folder
- When I run "/aa-fw-whatsnext"
- Then it recommends "aa init", then "/aa-fw-init" to link the ticket project and the knowledge base
- And it lists every later layer as not reached

<a id="ldl:F-045:scenario:F-045-02"></a>

### F-045-02 · A foundation gap comes from the health report

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-02

- Given a repository whose health report shows a required requirement unmet
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-fw-init" naming that requirement
- And it does not probe the requirements a second time

<a id="ldl:F-045:scenario:F-045-03"></a>

### F-045-03 · Unfinished work comes before new work

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-03

- Given a repository with active bounded implementation and uncommitted changes on its ticket branch
- When I run "/aa-fw-whatsnext"
- Then it recommends continuing "/aa-dev-implement" with that ticket id
- And it does not recommend a new ticket

<a id="ldl:F-045:scenario:F-045-04"></a>

### F-045-04 · Recent code without tests

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-04

- Given the foundation passes and no work is in flight
- And a recent commit on the default branch changed behavior without mapped proof at justified tiers
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-qa-generate-tests" with the commit's ticket id
- And the evidence names the commit and the files it changed
- And it cites O-08

<a id="ldl:F-045:scenario:F-045-14"></a>

### F-045-14 · A recently changed scenario that no test names

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-14

- Given the foundation passes and no work is in flight
- And a recent commit added or changed a scenario whose id no test names
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-qa-generate-tests" with that scenario id and the commit's ticket id
- And it cites R-40

<a id="ldl:F-045:scenario:F-045-05"></a>

### F-045-05 · A failing build outranks everything after it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-05

- Given the foundation passes and no work is in flight
- And the root test script fails on the default branch
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-dev-fix-bug" naming the failing test
- And it quotes the test output

<a id="ldl:F-045:scenario:F-045-06"></a>

### F-045-06 · A significant decision without a record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-06

- Given the foundation passes and no work is in flight
- And a recent commit added a dependency with no decision record
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-ta-decide"
- And it cites O-18

<a id="ldl:F-045:scenario:F-045-07"></a>

### F-045-07 · The knowledge base is out of step with recent changes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-07

- Given the code layers pass
- And a knowledge base page linked to a recent ticket describes behaviour that ticket changed
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-doc-maintain-docs" naming the page

<a id="ldl:F-045:scenario:F-045-08"></a>

### F-045-08 · Everything is in order, so the next ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-08

- Given every layer before the backlog passes
- And the highest-priority ticket in the current iteration is refined but has no confirmed plan
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-ip-plan-implementation" with that ticket id

<a id="ldl:F-045:scenario:F-045-09"></a>

### F-045-09 · The next ticket's state chooses the command

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-09

- Given every layer before the backlog passes
- And the highest-priority ticket in the current iteration is &lt;state&gt;
- When I run "/aa-fw-whatsnext"
- Then it recommends "&lt;command&gt;" with that ticket id

**Examples**

| state | command |
| --- | --- |
| New | /aa-rf-refine-ticket |
| Refined | /aa-ip-plan-implementation |
| Planned | /aa-dev-implement |
| In progress | /aa-dev-implement |
| In review, awaiting review | /aa-dev-review |
| In review, reviewed but unmerged | /aa-dev-finish-branch |
| In review, with its change merged | /aa-ba-uat |
| Accepted | /aa-rel-prepare-release |

<a id="ldl:F-045:scenario:F-045-10"></a>

### F-045-10 · No iteration and no backlog

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-10

- Given every layer before the backlog passes
- And there is no current iteration
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-pm-plan-iteration"

<a id="ldl:F-045:scenario:F-045-11"></a>

### F-045-11 · A system out of reach is not a pass

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-11

- Given the knowledge base cannot be reached
- When I run "/aa-fw-whatsnext"
- Then it reports the knowledge layer as not checked, with the reason
- And it continues with the layers it can check
- And it never lists the knowledge layer as passed

<a id="ldl:F-045:scenario:F-045-12"></a>

### F-045-12 · Only the first major gap is reported

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-12

- Given the foundation passes
- And there is work in flight and a recent commit without tests
- When I run "/aa-fw-whatsnext"
- Then it reports only the work in flight
- And it lists the recent-changes layer as not reached

<a id="ldl:F-045:scenario:F-045-15"></a>

### F-045-15 · The remaining planned work closes every report

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-15

- Given a current iteration with open tickets in several states
- When I run "/aa-fw-whatsnext"
- Then after the recommendation it reports how many tickets remain open in the iteration, counted by state
- And it reports this whichever layer stopped the review

<a id="ldl:F-045:scenario:F-045-13"></a>

### F-045-13 · It changes nothing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-13

- When I run "/aa-fw-whatsnext" in any folder
- Then no file, ticket, page, commit, or install is created or changed

<a id="ldl:F-045:scenario:F-045-16"></a>

### F-045-16 · A product with no doctrines is a foundation gap

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/whatsnext.md#F-045-16

**Tags**  @O-28 · @R-48

- Given a repository whose health report shows R-48 unmet and no earlier foundation gap
- When I run "/aa-fw-whatsnext"
- Then it recommends "/aa-fw-init" to draft the product's doctrines
- And it reports no later layer

## Relationships

<a id="ldl:F-045:relationship:O-28-F-045-16"></a>

### O-28-F-045-16

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-045#scenario/F-045-16](#ldl:F-045:scenario:F-045-16)
