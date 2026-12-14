<!-- Generated from ldl/requirements/framework/conventional-commits.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Commit messages are Conventional Commits · F-021

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `836c5976158f3a91613c2007885d467e5aa09600729767fe93ceba60b89a56c1`

## Feature

<a id="ldl:F-021:feature:F-021"></a>

### F-021

**Output path**  framework/conventional-commits.feature

**Tags**  @framework · @agent · @O-14 · @O-02 · @T-07

**Description**  Every commit in a source code repository has a type from the project's list, an optional<br>scope, an imperative subject, a body that says why, and a footer with the ticket reference<br>and any breaking change. The history becomes data: release notes and the version bump are<br>derived from it.

**Background**

- Given a project bootstrapped with "aa init"
- And the project config names the commit pattern and the allowed types

## Scenarios

<a id="ldl:F-021:scenario:F-021-01"></a>

### F-021-01 · A commit made by a step conforms

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-01

**Tags**  @G-33

- Given a ticket being implemented on a branch
- When "/aa-dev-implement" commits a change
- Then the subject starts with a type from the configured list
- And the subject is imperative and has no trailing period
- And the footer references the anchor ticket
- And the body says why the change was made

<a id="ldl:F-021:scenario:F-021-02"></a>

### F-021-02 · A change that cannot name one type is split

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-02

**Tags**  @G-33 · @G-39

- Given a working tree that contains a fix and an unrelated refactor
- When "/aa-dev-implement" commits
- Then two commits are made, one typed fix and one typed refactor
- And neither message describes the other's change

<a id="ldl:F-021:scenario:F-021-03"></a>

### F-021-03 · A breaking change is declared where it happens

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-03

**Tags**  @G-33

- Given a change that removes a public behaviour a consumer relies on
- When "/aa-dev-implement" commits it
- Then the subject carries the breaking marker
- And the footer has a breaking-change entry that says what breaks and what to do

<a id="ldl:F-021:scenario:F-021-04"></a>

### F-021-04 · Review flags a message that does not conform

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-04

**Tags**  @G-33

- Given a merge request with a commit whose message has no type
- When "/aa-dev-review" reviews it
- Then a non-blocking finding names the commit and the configured pattern
- And the review says the release notes will not pick the change up as written

<a id="ldl:F-021:scenario:F-021-05"></a>

### F-021-05 · The release is derived from the history

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-05

**Tags**  @G-34

- Given commits since the last release tag typed feat, fix, and one with a breaking marker
- When "/aa-rel-prepare-release" runs
- Then the proposed version bump is major because of the breaking change
- And the release notes group the commits by type and ticket
- And the notes are then edited for the reader, not left as raw subjects

<a id="ldl:F-021:scenario:F-021-06"></a>

### F-021-06 · A commit that does not parse is a finding, not a workaround

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-06

**Tags**  @G-34

- Given a commit since the last release tag that does not match the configured pattern
- When "/aa-rel-prepare-release" runs
- Then the commit is listed as a finding on the release ticket
- And the release is not marked ready until the finding is resolved or accepted with a reason

<a id="ldl:F-021:scenario:F-021-07"></a>

### F-021-07 · Enforced locally where the target allows

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-07

- Given the target supports hooks
- When "aa setup" installs the framework
- Then a commit-message hook checks each message against the configured pattern before the commit is made
- And a failure is reported to the user with the pattern, never bypassed

<a id="ldl:F-021:scenario:F-021-08"></a>

### F-021-08 · Health reports a history the tooling cannot read

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventional-commits.md#F-021-08

**Tags**  @R-28

- Given recent commits on the default branch do not match the configured pattern
- When "/aa-fw-health" runs
- Then R-28 is reported as unmet with the commits listed

## Relationships

<a id="ldl:F-021:relationship:O-14-F-021-01"></a>

### O-14-F-021-01

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-01](#ldl:F-021:scenario:F-021-01)

<a id="ldl:F-021:relationship:O-02-F-021-01"></a>

### O-02-F-021-01

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-01](#ldl:F-021:scenario:F-021-01)

<a id="ldl:F-021:relationship:O-14-F-021-02"></a>

### O-14-F-021-02

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-02](#ldl:F-021:scenario:F-021-02)

<a id="ldl:F-021:relationship:O-02-F-021-02"></a>

### O-02-F-021-02

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-02](#ldl:F-021:scenario:F-021-02)

<a id="ldl:F-021:relationship:O-14-F-021-03"></a>

### O-14-F-021-03

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-03](#ldl:F-021:scenario:F-021-03)

<a id="ldl:F-021:relationship:O-02-F-021-03"></a>

### O-02-F-021-03

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-03](#ldl:F-021:scenario:F-021-03)

<a id="ldl:F-021:relationship:O-14-F-021-04"></a>

### O-14-F-021-04

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-04](#ldl:F-021:scenario:F-021-04)

<a id="ldl:F-021:relationship:O-02-F-021-04"></a>

### O-02-F-021-04

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-04](#ldl:F-021:scenario:F-021-04)

<a id="ldl:F-021:relationship:O-14-F-021-05"></a>

### O-14-F-021-05

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-05](#ldl:F-021:scenario:F-021-05)

<a id="ldl:F-021:relationship:O-02-F-021-05"></a>

### O-02-F-021-05

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-05](#ldl:F-021:scenario:F-021-05)

<a id="ldl:F-021:relationship:O-14-F-021-06"></a>

### O-14-F-021-06

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-06](#ldl:F-021:scenario:F-021-06)

<a id="ldl:F-021:relationship:O-02-F-021-06"></a>

### O-02-F-021-06

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-06](#ldl:F-021:scenario:F-021-06)

<a id="ldl:F-021:relationship:O-14-F-021-07"></a>

### O-14-F-021-07

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-07](#ldl:F-021:scenario:F-021-07)

<a id="ldl:F-021:relationship:O-02-F-021-07"></a>

### O-02-F-021-07

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-07](#ldl:F-021:scenario:F-021-07)

<a id="ldl:F-021:relationship:O-14-F-021-08"></a>

### O-14-F-021-08

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-021#scenario/F-021-08](#ldl:F-021:scenario:F-021-08)

<a id="ldl:F-021:relationship:O-02-F-021-08"></a>

### O-02-F-021-08

aa-sdlc/framework@1.0.0#policy/O-02 → governs → [F-021#scenario/F-021-08](#ldl:F-021:scenario:F-021-08)
