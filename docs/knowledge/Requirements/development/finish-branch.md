<!-- Generated from ldl/requirements/development/finish-branch.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-dev-finish-branch takes a branch from green to merged · F-010

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `119659482c930c99bf09f9fad7231aa7bbd74230dcd387d259d2f797775cd97e`

## Feature

<a id="ldl:F-010:feature:F-010"></a>

### F-010

**Output path**  development/finish-branch.feature

**Tags**  @agent · @development · @O-14 · @O-17 · @O-21 · @O-29

**Description**  Format changed files, bring the branch up to date, run the configured verification gate, open or update the<br>merge request linked to the ticket, and transition the ticket. The user's commits stay the<br>user's; gates are never bypassed.

**Background**

- Given a project bootstrapped with "aa init"
- And a branch for a ticket whose tests pass

## Scenarios

<a id="ldl:F-010:scenario:F-010-01"></a>

### F-010-01 · The whole suite runs, not just the tier worked in

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-01

- Given testing.fullSuite.mode is absent or per-branch
- When "/aa-dev-finish-branch" runs
- Then the branch is brought up to date with the target branch
- And the root build with the lint switch and every test tier are run
- And their output is quoted in the report

<a id="ldl:F-010:scenario:F-010-02"></a>

### F-010-02 · Only changed files are formatted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-02

- When "/aa-dev-finish-branch" formats
- Then the files the branch changed are formatted
- And no other file is touched

<a id="ldl:F-010:scenario:F-010-03"></a>

### F-010-03 · Uncommitted changes wait for the user

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-03

- Given the working tree has uncommitted changes
- And no commit authorization covers the task
- When "/aa-dev-finish-branch" runs
- Then the changes are staged and presented with a message
- And the report says the branch waits on the user's commit
- And no commit is made

<a id="ldl:F-010:scenario:F-010-04"></a>

### F-010-04 · A non-conforming commit is named, not rewritten

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-04

- Given a commit on the branch has no type or no ticket footer
- When "/aa-dev-finish-branch" checks the history
- Then it names the commit and says how to reword or split it
- And it does not rewrite history unasked

<a id="ldl:F-010:scenario:F-010-05"></a>

### F-010-05 · The merge request links both ways

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-05

- When "/aa-dev-finish-branch" opens the merge request
- Then its title and description reference the ticket and summarise the change and its tests
- And the ticket links to the request and the request to the ticket

<a id="ldl:F-010:scenario:F-010-06"></a>

### F-010-06 · Gates are respected

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-06

- Given a hook or protected-branch rule blocks the merge
- When "/aa-dev-finish-branch" reaches it
- Then it does not use a bypass flag
- And it fixes the cause or tells the user, and stops at the open request

<a id="ldl:F-010:scenario:F-010-07"></a>

### F-010-07 · A feature file not pulled from its page blocks the merge

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/finish-branch.md#F-010-07

**Tags**  @G-56 · @R-46

- Given the branch has a feature file with no provenance header, a checksum that does not match, or no page that generates it
- When "/aa-dev-finish-branch" runs the feature-file check
- Then it quotes the check's output and reports the feature file as blocking the merge
- And it says to change the page and pull it, never to edit the file

## Relationships

<a id="ldl:F-010:relationship:O-14-F-010-01"></a>

### O-14-F-010-01

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-01](#ldl:F-010:scenario:F-010-01)

<a id="ldl:F-010:relationship:O-17-F-010-01"></a>

### O-17-F-010-01

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-01](#ldl:F-010:scenario:F-010-01)

<a id="ldl:F-010:relationship:O-21-F-010-01"></a>

### O-21-F-010-01

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-01](#ldl:F-010:scenario:F-010-01)

<a id="ldl:F-010:relationship:O-29-F-010-01"></a>

### O-29-F-010-01

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-01](#ldl:F-010:scenario:F-010-01)

<a id="ldl:F-010:relationship:O-14-F-010-02"></a>

### O-14-F-010-02

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-02](#ldl:F-010:scenario:F-010-02)

<a id="ldl:F-010:relationship:O-17-F-010-02"></a>

### O-17-F-010-02

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-02](#ldl:F-010:scenario:F-010-02)

<a id="ldl:F-010:relationship:O-21-F-010-02"></a>

### O-21-F-010-02

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-02](#ldl:F-010:scenario:F-010-02)

<a id="ldl:F-010:relationship:O-29-F-010-02"></a>

### O-29-F-010-02

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-02](#ldl:F-010:scenario:F-010-02)

<a id="ldl:F-010:relationship:O-14-F-010-03"></a>

### O-14-F-010-03

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-03](#ldl:F-010:scenario:F-010-03)

<a id="ldl:F-010:relationship:O-17-F-010-03"></a>

### O-17-F-010-03

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-03](#ldl:F-010:scenario:F-010-03)

<a id="ldl:F-010:relationship:O-21-F-010-03"></a>

### O-21-F-010-03

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-03](#ldl:F-010:scenario:F-010-03)

<a id="ldl:F-010:relationship:O-29-F-010-03"></a>

### O-29-F-010-03

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-03](#ldl:F-010:scenario:F-010-03)

<a id="ldl:F-010:relationship:O-14-F-010-04"></a>

### O-14-F-010-04

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-04](#ldl:F-010:scenario:F-010-04)

<a id="ldl:F-010:relationship:O-17-F-010-04"></a>

### O-17-F-010-04

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-04](#ldl:F-010:scenario:F-010-04)

<a id="ldl:F-010:relationship:O-21-F-010-04"></a>

### O-21-F-010-04

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-04](#ldl:F-010:scenario:F-010-04)

<a id="ldl:F-010:relationship:O-29-F-010-04"></a>

### O-29-F-010-04

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-04](#ldl:F-010:scenario:F-010-04)

<a id="ldl:F-010:relationship:O-14-F-010-05"></a>

### O-14-F-010-05

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-05](#ldl:F-010:scenario:F-010-05)

<a id="ldl:F-010:relationship:O-17-F-010-05"></a>

### O-17-F-010-05

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-05](#ldl:F-010:scenario:F-010-05)

<a id="ldl:F-010:relationship:O-21-F-010-05"></a>

### O-21-F-010-05

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-05](#ldl:F-010:scenario:F-010-05)

<a id="ldl:F-010:relationship:O-29-F-010-05"></a>

### O-29-F-010-05

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-05](#ldl:F-010:scenario:F-010-05)

<a id="ldl:F-010:relationship:O-14-F-010-06"></a>

### O-14-F-010-06

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-06](#ldl:F-010:scenario:F-010-06)

<a id="ldl:F-010:relationship:O-17-F-010-06"></a>

### O-17-F-010-06

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-06](#ldl:F-010:scenario:F-010-06)

<a id="ldl:F-010:relationship:O-21-F-010-06"></a>

### O-21-F-010-06

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-06](#ldl:F-010:scenario:F-010-06)

<a id="ldl:F-010:relationship:O-29-F-010-06"></a>

### O-29-F-010-06

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-06](#ldl:F-010:scenario:F-010-06)

<a id="ldl:F-010:relationship:O-14-F-010-07"></a>

### O-14-F-010-07

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-010#scenario/F-010-07](#ldl:F-010:scenario:F-010-07)

<a id="ldl:F-010:relationship:O-17-F-010-07"></a>

### O-17-F-010-07

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-010#scenario/F-010-07](#ldl:F-010:scenario:F-010-07)

<a id="ldl:F-010:relationship:O-21-F-010-07"></a>

### O-21-F-010-07

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-010#scenario/F-010-07](#ldl:F-010:scenario:F-010-07)

<a id="ldl:F-010:relationship:O-29-F-010-07"></a>

### O-29-F-010-07

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-010#scenario/F-010-07](#ldl:F-010:scenario:F-010-07)
