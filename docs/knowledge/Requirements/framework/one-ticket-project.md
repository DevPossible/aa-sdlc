<!-- Generated from ldl/requirements/framework/one-ticket-project.requirements.ton by scripts/Sync-Ldl.ps1 -->

# One repository, one ticket project · F-035

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `9e3633a2012b732d0b77940aa245cfa38f008ac3536892e3815b0afb5af69727`

## Feature

<a id="ldl:F-035:feature:F-035"></a>

### F-035

**Output path**  framework/one-ticket-project.feature

**Tags**  @framework · @agent · @O-09 · @O-03

**Description**  Every repository maps to exactly one ticket system project. Many repositories may share it;<br>none manages tickets across two. The mapping lives in the project config and every anchored<br>step works within it.

**Background**

- Given a repository initialised with "aa init"
- And its project config names one ticket project

## Scenarios

<a id="ldl:F-035:scenario:F-035-01"></a>

### F-035-01 · Every step anchors within the configured project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-ticket-project.md#F-035-01

- When any anchored step is run with a ticket id
- Then the id is resolved within the configured project without a qualifier
- And the step refuses an id from another project and explains why

<a id="ldl:F-035:scenario:F-035-02"></a>

### F-035-02 · Two repositories share a project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-ticket-project.md#F-035-02

- Given a second repository whose config names the same ticket project
- When work in both repositories anchors on the same ticket
- Then both record their branches and merge requests against that one ticket
- And neither repository's config changes

<a id="ldl:F-035:scenario:F-035-03"></a>

### F-035-03 · Cross-project work is linked, not shared

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-ticket-project.md#F-035-03

- Given work in this repository depends on a ticket in a different project
- When a step needs to reference it
- Then a ticket exists in this repository's project that links to the other
- And the step anchors on the local ticket

<a id="ldl:F-035:scenario:F-035-04"></a>

### F-035-04 · Health reports a repository drifting across projects

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/one-ticket-project.md#F-035-04

- Given branches or commits reference tickets from two projects
- When "/aa-fw-health" runs
- Then R-22 is reported as unmet with the foreign references listed

## Relationships

<a id="ldl:F-035:relationship:O-09-F-035-01"></a>

### O-09-F-035-01

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-035#scenario/F-035-01](#ldl:F-035:scenario:F-035-01)

<a id="ldl:F-035:relationship:O-03-F-035-01"></a>

### O-03-F-035-01

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-035#scenario/F-035-01](#ldl:F-035:scenario:F-035-01)

<a id="ldl:F-035:relationship:O-09-F-035-02"></a>

### O-09-F-035-02

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-035#scenario/F-035-02](#ldl:F-035:scenario:F-035-02)

<a id="ldl:F-035:relationship:O-03-F-035-02"></a>

### O-03-F-035-02

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-035#scenario/F-035-02](#ldl:F-035:scenario:F-035-02)

<a id="ldl:F-035:relationship:O-09-F-035-03"></a>

### O-09-F-035-03

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-035#scenario/F-035-03](#ldl:F-035:scenario:F-035-03)

<a id="ldl:F-035:relationship:O-03-F-035-03"></a>

### O-03-F-035-03

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-035#scenario/F-035-03](#ldl:F-035:scenario:F-035-03)

<a id="ldl:F-035:relationship:O-09-F-035-04"></a>

### O-09-F-035-04

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-035#scenario/F-035-04](#ldl:F-035:scenario:F-035-04)

<a id="ldl:F-035:relationship:O-03-F-035-04"></a>

### O-03-F-035-04

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-035#scenario/F-035-04](#ldl:F-035:scenario:F-035-04)
