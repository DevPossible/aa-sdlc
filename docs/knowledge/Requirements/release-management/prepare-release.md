<!-- Generated from ldl/requirements/release-management/prepare-release.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-rel-prepare-release assembles everything needed to say ready or not yet · F-060

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `fdc3e184b7c26c44ac6fbbc5fefc8f261ca9d915a0e1dbc59744be1090622292`

## Feature

<a id="ldl:F-060:feature:F-060"></a>

### F-060

**Output path**  release-management/prepare-release.feature

**Tags**  @agent · @release-management · @O-14 · @O-19 · @O-24

**Description**  The version is derived from the commit types since the last tag, every commit traces to a<br>ticket, the release names the artifact identity that was tested, the notes are generated from<br>the record and edited for the reader, and every go/no-go item links its evidence.

**Background**

- Given a project bootstrapped with "aa init"
- And merged changes since the last release tag, each with a ticket, and test results for every tier

## Scenarios

<a id="ldl:F-060:scenario:F-060-01"></a>

### F-060-01 · The version is derived from the history

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-01

- When "/aa-rel-prepare-release" runs
- Then the version bump is computed from the commit types since the last tag by the project's scheme
- And the commits that drove the bump are listed

<a id="ldl:F-060:scenario:F-060-02"></a>

### F-060-02 · An unexplained commit is a finding, not something to work around

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-02

- Given a commit since the last tag names no ticket or does not parse as a Conventional Commit
- When "/aa-rel-prepare-release" traces the history
- Then the commit is recorded as a finding on the release ticket
- And the release is reported as not ready until it has a ticket or a recorded reason

<a id="ldl:F-060:scenario:F-060-03"></a>

### F-060-03 · The release names the artifact that was tested

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-03

- When "/aa-rel-prepare-release" identifies the artifact
- Then the release names the immutable identity the pipeline produced for the release commit
- And that identity is the one that ran every test tier, the security tests, and UAT
- And a rebuilt or unidentified artifact makes the release not ready

<a id="ldl:F-060:scenario:F-060-04"></a>

### F-060-04 · The notes come from the record and read for the audience

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-04

- When "/aa-rel-prepare-release" writes the release notes
- Then commits are grouped by type and ticket
- And every included ticket appears and nothing appears that is not included
- And the notes are edited for the audience the project names

<a id="ldl:F-060:scenario:F-060-05"></a>

### F-060-05 · Every checklist item links its evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-05

- When "/aa-rel-prepare-release" runs the go/no-go checklist
- Then each item links the test run, the approval, or the scan that satisfies it, or says why it does not apply
- And the decision and who made it are recorded on the release ticket

<a id="ldl:F-060:scenario:F-060-06"></a>

### F-060-06 · The release is recorded in the ticket system and the knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-06

- When "/aa-rel-prepare-release" records the release
- Then the release in the ticket system and the knowledge base entry name the version, the artifact identity, and the notes
- And each links to the release ticket and the ticket links back

<a id="ldl:F-060:scenario:F-060-07"></a>

### F-060-07 · The tag and the notes wait for the user

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/release-management/prepare-release.md#F-060-07

- When "/aa-rel-prepare-release" finishes
- Then the notes file is staged with a Conventional Commit message and not committed unless the user asked
- And the tag name and the commit it will point at are stated
- And the tag is created or pushed only when the user asks

## Relationships

<a id="ldl:F-060:relationship:O-14-F-060-01"></a>

### O-14-F-060-01

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-01](#ldl:F-060:scenario:F-060-01)

<a id="ldl:F-060:relationship:O-19-F-060-01"></a>

### O-19-F-060-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-01](#ldl:F-060:scenario:F-060-01)

<a id="ldl:F-060:relationship:O-24-F-060-01"></a>

### O-24-F-060-01

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-01](#ldl:F-060:scenario:F-060-01)

<a id="ldl:F-060:relationship:O-14-F-060-02"></a>

### O-14-F-060-02

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-02](#ldl:F-060:scenario:F-060-02)

<a id="ldl:F-060:relationship:O-19-F-060-02"></a>

### O-19-F-060-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-02](#ldl:F-060:scenario:F-060-02)

<a id="ldl:F-060:relationship:O-24-F-060-02"></a>

### O-24-F-060-02

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-02](#ldl:F-060:scenario:F-060-02)

<a id="ldl:F-060:relationship:O-14-F-060-03"></a>

### O-14-F-060-03

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-03](#ldl:F-060:scenario:F-060-03)

<a id="ldl:F-060:relationship:O-19-F-060-03"></a>

### O-19-F-060-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-03](#ldl:F-060:scenario:F-060-03)

<a id="ldl:F-060:relationship:O-24-F-060-03"></a>

### O-24-F-060-03

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-03](#ldl:F-060:scenario:F-060-03)

<a id="ldl:F-060:relationship:O-14-F-060-04"></a>

### O-14-F-060-04

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-04](#ldl:F-060:scenario:F-060-04)

<a id="ldl:F-060:relationship:O-19-F-060-04"></a>

### O-19-F-060-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-04](#ldl:F-060:scenario:F-060-04)

<a id="ldl:F-060:relationship:O-24-F-060-04"></a>

### O-24-F-060-04

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-04](#ldl:F-060:scenario:F-060-04)

<a id="ldl:F-060:relationship:O-14-F-060-05"></a>

### O-14-F-060-05

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-05](#ldl:F-060:scenario:F-060-05)

<a id="ldl:F-060:relationship:O-19-F-060-05"></a>

### O-19-F-060-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-05](#ldl:F-060:scenario:F-060-05)

<a id="ldl:F-060:relationship:O-24-F-060-05"></a>

### O-24-F-060-05

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-05](#ldl:F-060:scenario:F-060-05)

<a id="ldl:F-060:relationship:O-14-F-060-06"></a>

### O-14-F-060-06

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-06](#ldl:F-060:scenario:F-060-06)

<a id="ldl:F-060:relationship:O-19-F-060-06"></a>

### O-19-F-060-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-06](#ldl:F-060:scenario:F-060-06)

<a id="ldl:F-060:relationship:O-24-F-060-06"></a>

### O-24-F-060-06

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-06](#ldl:F-060:scenario:F-060-06)

<a id="ldl:F-060:relationship:O-14-F-060-07"></a>

### O-14-F-060-07

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-060#scenario/F-060-07](#ldl:F-060:scenario:F-060-07)

<a id="ldl:F-060:relationship:O-19-F-060-07"></a>

### O-19-F-060-07

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-060#scenario/F-060-07](#ldl:F-060:scenario:F-060-07)

<a id="ldl:F-060:relationship:O-24-F-060-07"></a>

### O-24-F-060-07

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-060#scenario/F-060-07](#ldl:F-060:scenario:F-060-07)
