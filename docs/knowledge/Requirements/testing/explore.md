<!-- Generated from ldl/requirements/testing/explore.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-qa-explore finds what the scenarios did not think of · F-077

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `8cccc2a13a66fa5795a98ac67468fb1102606375728085b68ada59dafc77f30c`

## Feature

<a id="ldl:F-077:feature:F-077"></a>

### F-077

**Output path**  testing/explore.feature

**Tags**  @agent · @testing · @T-07

**Description**  A time-boxed session using the running system with a charter and a testing lens, recording<br>what was tried and what surprised, and turning every surprise into a defect ticket, a<br>question on the ticket, or a pending scenario in the feature file.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket naming an area of the running system and its scenarios

## Scenarios

<a id="ldl:F-077:scenario:F-077-01"></a>

### F-077-01 · No charter, no session

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-01

- Given the ticket names an area but no lens and no time box
- When "/aa-qa-explore" starts
- Then it asks for the lens and the time box before touching the system
- And the charter is written on the ticket before the session begins

<a id="ldl:F-077:scenario:F-077-02"></a>

### F-077-02 · The environment under test is recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-02

- When "/aa-qa-explore" starts the system
- Then it prefers the repository's container definitions
- And the revision and configuration under test are at the top of the session notes

<a id="ldl:F-077:scenario:F-077-03"></a>

### F-077-03 · Interruptions are tried and noted against the scenarios

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-03

- When "/aa-qa-explore" works the charter
- Then it cancels midway, drops the connection, submits twice, goes back, and changes role
- And each attempt is noted with what happened and whether any scenario says what should have

<a id="ldl:F-077:scenario:F-077-04"></a>

### F-077-04 · The time box is honoured

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-04

- Given the time box has elapsed with the charter half covered
- When "/aa-qa-explore" reaches it
- Then it stops and records what the charter did and did not cover
- And it continues only with a second stated time box

<a id="ldl:F-077:scenario:F-077-05"></a>

### F-077-05 · A contradiction is a defect ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-05

- Given the system does something a scenario says it must not
- When "/aa-qa-explore" records the surprise
- Then a defect ticket in the configured project carries the steps to reproduce it
- And the defect ticket and the anchor ticket link to each other

<a id="ldl:F-077:scenario:F-077-06"></a>

### F-077-06 · Behaviour no scenario states is a pending scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-06

- Given the system does something no scenario mentions
- When "/aa-qa-explore" records the surprise
- Then a question is on the ticket
- And a pending scenario tagged with the ticket is in the feature file
- And the feature file change is staged and presented, not committed

<a id="ldl:F-077:scenario:F-077-07"></a>

### F-077-07 · Session notes are on the ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-07

- When "/aa-qa-explore" finishes
- Then the ticket holds the charter, the environment, what was tried, what surprised, and what was concluded
- And every surprise links to a ticket, a question, or a pending scenario
- And nothing remains only as a note

<a id="ldl:F-077:scenario:F-077-08"></a>

### F-077-08 · The session is run by a separate mind where one is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/testing/explore.md#F-077-08

- Given the harness has explicit authorization to run the aa-qa subagent
- When "/aa-qa-explore" runs
- Then it hands the session, from starting the system to sorting the surprises, to the aa-qa subagent with the charter
- And where no separate reviewer is authorized or available it runs the session itself
