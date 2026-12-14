<!-- Generated from ldl/requirements/testing/performance-test.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-qa-performance-test measures the system against stated targets · F-079

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `ba1948aab41bd1437e604ffca2e2e96bf69aaa108db2d971f3e2a8507d48fe26`

## Feature

<a id="ldl:F-079:feature:F-079"></a>

### F-079

**Output path**  testing/performance-test.feature

**Tags**  @agent · @testing · @O-23

**Description**  Establish how the system behaves under expected and peak load against numeric targets, in<br>an environment recorded with the result, and record the baseline in the knowledge base with<br>a ticket for every target that was missed.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with performance targets from the technical constraints and a load testing tool category in scope

## Scenarios

<a id="ldl:F-079:scenario:F-079-01"></a>

### F-079-01 · No number, no test

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-01

- Given a target that says only that a page must be fast
- When "/aa-qa-performance-test" starts
- Then a question asking for a number, a load, and a percentile is on the ticket
- And nothing is run against that target until it has one

<a id="ldl:F-079:scenario:F-079-02"></a>

### F-079-02 · The environment is recorded before the first measurement

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-02

- When "/aa-qa-performance-test" stands up the environment
- Then the system and its dependencies start from the repository's container definitions where the stack allows
- And the machine class, configuration, revision, and data volume are recorded with the suite
- And the data is loaded from a seeded, repeatable source

<a id="ldl:F-079:scenario:F-079-03"></a>

### F-079-03 · The suite is reproducible from the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-03

- When "/aa-qa-performance-test" writes the load profiles
- Then each profile is in the end-to-end folder or the location the project config names for performance tests
- And each profile records its environment, data volume, and load profile beside it
- And each profile creates its own data and cleans it up

<a id="ldl:F-079:scenario:F-079-04"></a>

### F-079-04 · The distribution is reported, not the average

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-04

- When "/aa-qa-performance-test" runs a profile with the load testing tool
- Then the result records the percentiles, the error rate, and the throughput
- And the run is repeated to show the numbers hold
- And the raw output is kept

<a id="ldl:F-079:scenario:F-079-05"></a>

### F-079-05 · Every miss is a ticket with the measured gap

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-05

- Given a target the measurement does not meet
- When "/aa-qa-performance-test" compares the result with the target
- Then the comparison is computed and recorded as a fail with the gap
- And a ticket in the configured project carries the gap, the profile, and a link to the report
- And the anchor ticket links to it

<a id="ldl:F-079:scenario:F-079-06"></a>

### F-079-06 · The baseline report lives in the knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/performance-test.md#F-079-06

- When "/aa-qa-performance-test" finishes
- Then a baseline report in the knowledge base lists each target with its measured value, method, environment, and pass or fail
- And the report is linked from the ticket and links back
- And the suite is staged with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-079:relationship:O-23-F-079-01"></a>

### O-23-F-079-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-01](#ldl:F-079:scenario:F-079-01)

<a id="ldl:F-079:relationship:O-23-F-079-02"></a>

### O-23-F-079-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-02](#ldl:F-079:scenario:F-079-02)

<a id="ldl:F-079:relationship:O-23-F-079-03"></a>

### O-23-F-079-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-03](#ldl:F-079:scenario:F-079-03)

<a id="ldl:F-079:relationship:O-23-F-079-04"></a>

### O-23-F-079-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-04](#ldl:F-079:scenario:F-079-04)

<a id="ldl:F-079:relationship:O-23-F-079-05"></a>

### O-23-F-079-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-05](#ldl:F-079:scenario:F-079-05)

<a id="ldl:F-079:relationship:O-23-F-079-06"></a>

### O-23-F-079-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-079#scenario/F-079-06](#ldl:F-079:scenario:F-079-06)
