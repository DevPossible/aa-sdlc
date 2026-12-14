<!-- Generated from ldl/requirements/framework/small-commits-made-by-the-user.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Small, cohesive commits under explicit user authorization · F-041

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `5f0db5d85f7e34b36d546a60df5be5c44843c0de533737638c9460b374409b45`

## Feature

<a id="ldl:F-041:feature:F-041"></a>

### F-041

**Output path**  framework/small-commits-made-by-the-user.feature

**Tags**  @framework · @agent · @O-17 · @O-02 · @T-06

**Description**  Every commit is one understandable change, small enough to review in one sitting. Commit<br>only under explicit user authorization, including standing permission for local commits<br>within a named task. Without it, stage task-owned changes and present the diff and message.<br>Local checkpoints do not establish stakeholder acceptance or grant external-action authority.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket being implemented on a branch

## Scenarios

<a id="ldl:F-041:scenario:F-041-01"></a>

### F-041-01 · A step ends staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-01

**Tags**  @G-40

- Given the user asked to implement the ticket and said nothing about committing
- When "/aa-dev-implement" reaches a green build with a cohesive change
- Then the change is staged
- And a commit message is written in the configured format
- And the staged diff summary and the message are presented to the user
- And no commit is made

<a id="ldl:F-041:scenario:F-041-02"></a>

### F-041-02 · The user asks for the commit

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-02

**Tags**  @G-40

- Given a staged change and a presented message
- When the user says to commit it
- Then the commit is made under the user's source control identity
- And it carries no attribution to an agent
- And the next change starts a new staging round

<a id="ldl:F-041:scenario:F-041-03"></a>

### F-041-03 · A request to finish is not a request to commit

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-03

**Tags**  @G-40

- Given uncommitted changes on the branch
- When "/aa-dev-finish-branch" runs without a request to commit
- Then it stages the remaining change and presents it
- And it reports that the branch cannot be finished until the user commits
- And it does not commit on the user's behalf

<a id="ldl:F-041:scenario:F-041-04"></a>

### F-041-04 · A framework authoring command ends staged

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-04

**Tags**  @G-40

- Given I am in the aa-sdlc repository
- When "/aa-internal-new-opinion" finishes its checks
- Then every changed file is staged as one change set
- And the proposed commit message is presented
- And the command does not commit without explicit authorization covering this task

<a id="ldl:F-041:scenario:F-041-05"></a>

### F-041-05 · A change that bundles two concerns is split before staging

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-05

**Tags**  @G-39

- Given the working tree contains a bug fix and an unrelated refactor
- When "/aa-dev-implement" prepares the commit
- Then two staged change sets are presented in turn, each with its own message
- And neither message needs the word "and" to describe its change

<a id="ldl:F-041:scenario:F-041-06"></a>

### F-041-06 · Review flags a commit that needs a tour

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-06

**Tags**  @G-39

- Given a merge request with one commit touching three unrelated areas
- When "/aa-dev-review" reviews it
- Then a finding names the commit and says it should be split
- And the finding cites guidance G-39

<a id="ldl:F-041:scenario:F-041-07"></a>

### F-041-07 · The stance holds for one person or fifteen

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-07

- Given a solo developer running an agent on a personal project
- And no local commit permission was granted
- When the agent reaches a green build
- Then it still stages and presents rather than committing
- And the developer reviews the diff before committing it themselves

<a id="ldl:F-041:scenario:F-041-08"></a>

### F-041-08 · Health reports agent-made commits

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/small-commits-made-by-the-user.md#F-041-08

**Tags**  @R-31

- Given a commit on the default branch was made under an agent identity or with an agent attribution
- When "/aa-fw-health" runs
- Then R-31 is reported as unmet with the commit listed

## Relationships

<a id="ldl:F-041:relationship:O-17-F-041-01"></a>

### O-17-F-041-01

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-01](#ldl:F-041:scenario:F-041-01)

<a id="ldl:F-041:relationship:O-02-F-041-01"></a>

### O-02-F-041-01

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-01](#ldl:F-041:scenario:F-041-01)

<a id="ldl:F-041:relationship:O-17-F-041-02"></a>

### O-17-F-041-02

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-02](#ldl:F-041:scenario:F-041-02)

<a id="ldl:F-041:relationship:O-02-F-041-02"></a>

### O-02-F-041-02

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-02](#ldl:F-041:scenario:F-041-02)

<a id="ldl:F-041:relationship:O-17-F-041-03"></a>

### O-17-F-041-03

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-03](#ldl:F-041:scenario:F-041-03)

<a id="ldl:F-041:relationship:O-02-F-041-03"></a>

### O-02-F-041-03

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-03](#ldl:F-041:scenario:F-041-03)

<a id="ldl:F-041:relationship:O-17-F-041-04"></a>

### O-17-F-041-04

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-04](#ldl:F-041:scenario:F-041-04)

<a id="ldl:F-041:relationship:O-02-F-041-04"></a>

### O-02-F-041-04

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-04](#ldl:F-041:scenario:F-041-04)

<a id="ldl:F-041:relationship:O-17-F-041-05"></a>

### O-17-F-041-05

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-05](#ldl:F-041:scenario:F-041-05)

<a id="ldl:F-041:relationship:O-02-F-041-05"></a>

### O-02-F-041-05

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-05](#ldl:F-041:scenario:F-041-05)

<a id="ldl:F-041:relationship:O-17-F-041-06"></a>

### O-17-F-041-06

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-06](#ldl:F-041:scenario:F-041-06)

<a id="ldl:F-041:relationship:O-02-F-041-06"></a>

### O-02-F-041-06

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-06](#ldl:F-041:scenario:F-041-06)

<a id="ldl:F-041:relationship:O-17-F-041-07"></a>

### O-17-F-041-07

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-07](#ldl:F-041:scenario:F-041-07)

<a id="ldl:F-041:relationship:O-02-F-041-07"></a>

### O-02-F-041-07

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-07](#ldl:F-041:scenario:F-041-07)

<a id="ldl:F-041:relationship:O-17-F-041-08"></a>

### O-17-F-041-08

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-041#scenario/F-041-08](#ldl:F-041:scenario:F-041-08)

<a id="ldl:F-041:relationship:O-02-F-041-08"></a>

### O-02-F-041-08

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-041#scenario/F-041-08](#ldl:F-041:scenario:F-041-08)
