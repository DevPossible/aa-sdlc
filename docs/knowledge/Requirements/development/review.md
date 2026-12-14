<!-- Generated from ldl/requirements/development/review.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-dev-review reviews a merge request against its purpose · F-014

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d59ccaa251a78a34ac96999283fdb01b888bfbfa5c2ad37e99a61e2e7a18f28e`

## Feature

<a id="ldl:F-014:feature:F-014"></a>

### F-014

**Output path**  development/review.feature

**Tags**  @agent · @development · @O-19 · @O-20 · @O-23 · @T-07

**Description**  Review a merge request against its ticket, scenarios, plan, and the project's conventions,<br>run it yourself, and record findings where the author will see them.

**Background**

- Given a project bootstrapped with "aa init"
- And an identified candidate for a ticket with scenarios and a plan

## Scenarios

<a id="ldl:F-014:scenario:F-014-01"></a>

### F-014-01 · Purpose before diff, and the branch is run

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-01

- When "/aa-dev-review" starts
- Then it reads the ticket, scenarios, and plan before the diff
- And it executes the independent candidate gate or validates a still-current independently executed run for the same scope
- And it retains actual output, executor identity and independence rather than trusting author-only results

<a id="ldl:F-014:scenario:F-014-02"></a>

### F-014-02 · A hunk that serves no scenario is a finding

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-02

- Given the diff contains a change unrelated to the ticket's scenarios or a stated reason
- When "/aa-dev-review" reviews it
- Then a finding names the hunk and asks what it is for

<a id="ldl:F-014:scenario:F-014-03"></a>

### F-014-03 · Speculative structure is a finding

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-03

- Given the diff introduces an interface with a single implementation and no scenario needing another
- When "/aa-dev-review" reviews it
- Then a finding names the interface and cites the simplest-design opinion

<a id="ldl:F-014:scenario:F-014-04"></a>

### F-014-04 · A non-deterministic test is blocking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-04

- Given the diff adds a test that sleeps or calls a live service
- When "/aa-dev-review" reviews it
- Then a blocking finding names the test and the source of variance

<a id="ldl:F-014:scenario:F-014-05"></a>

### F-014-05 · Style is never a review comment

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-05

- Given the only issue is one the formatter would fix
- When "/aa-dev-review" reviews it
- Then no style comment is made
- And the finding, if any, is that the tools did not run

<a id="ldl:F-014:scenario:F-014-06"></a>

### F-014-06 · Findings are recorded where the author sees them

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-06

- When "/aa-dev-review" finishes
- Then each finding is on the authorized merge request or local review record with file, line, reason, and blocking or not
- And a summary is on the ticket
- And the review says what it did not check

<a id="ldl:F-014:scenario:F-014-07"></a>

### F-014-07 · Approval means the tests were seen to pass

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-07

- When "/aa-dev-review" approves
- Then every required scenario has passing proof in an independently executed run the reviewer observed or validated for the same scope

<a id="ldl:F-014:scenario:F-014-08"></a>

### F-014-08 · The review goes to a separate mind where one is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-08

- Given the harness can run a separate reviewer and delegation is explicitly authorized
- When "/aa-dev-review" runs
- Then it hands the candidate, brief and evidence to the separate reviewer
- And it records the reviewer's findings on the authorized review surface
- And without an authorized reviewer it labels its own review as self-review and does not substitute it for required independent acceptance

<a id="ldl:F-014:scenario:F-014-09"></a>

### F-014-09 · A feature file not pulled from its page is blocking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/review.md#F-014-09

**Tags**  @G-56 · @R-46

- Given the branch has a feature file with no provenance header, a checksum that does not match, or no page that generates it
- When "/aa-dev-review" runs the feature-file check
- Then a blocking finding names the feature file
- And it says to change the page and pull it, never to edit the file

## Relationships

<a id="ldl:F-014:relationship:O-19-F-014-01"></a>

### O-19-F-014-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-01](#ldl:F-014:scenario:F-014-01)

<a id="ldl:F-014:relationship:O-20-F-014-01"></a>

### O-20-F-014-01

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-01](#ldl:F-014:scenario:F-014-01)

<a id="ldl:F-014:relationship:O-23-F-014-01"></a>

### O-23-F-014-01

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-01](#ldl:F-014:scenario:F-014-01)

<a id="ldl:F-014:relationship:O-19-F-014-02"></a>

### O-19-F-014-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-02](#ldl:F-014:scenario:F-014-02)

<a id="ldl:F-014:relationship:O-20-F-014-02"></a>

### O-20-F-014-02

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-02](#ldl:F-014:scenario:F-014-02)

<a id="ldl:F-014:relationship:O-23-F-014-02"></a>

### O-23-F-014-02

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-02](#ldl:F-014:scenario:F-014-02)

<a id="ldl:F-014:relationship:O-19-F-014-03"></a>

### O-19-F-014-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-03](#ldl:F-014:scenario:F-014-03)

<a id="ldl:F-014:relationship:O-20-F-014-03"></a>

### O-20-F-014-03

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-03](#ldl:F-014:scenario:F-014-03)

<a id="ldl:F-014:relationship:O-23-F-014-03"></a>

### O-23-F-014-03

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-03](#ldl:F-014:scenario:F-014-03)

<a id="ldl:F-014:relationship:O-19-F-014-04"></a>

### O-19-F-014-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-04](#ldl:F-014:scenario:F-014-04)

<a id="ldl:F-014:relationship:O-20-F-014-04"></a>

### O-20-F-014-04

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-04](#ldl:F-014:scenario:F-014-04)

<a id="ldl:F-014:relationship:O-23-F-014-04"></a>

### O-23-F-014-04

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-04](#ldl:F-014:scenario:F-014-04)

<a id="ldl:F-014:relationship:O-19-F-014-05"></a>

### O-19-F-014-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-05](#ldl:F-014:scenario:F-014-05)

<a id="ldl:F-014:relationship:O-20-F-014-05"></a>

### O-20-F-014-05

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-05](#ldl:F-014:scenario:F-014-05)

<a id="ldl:F-014:relationship:O-23-F-014-05"></a>

### O-23-F-014-05

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-05](#ldl:F-014:scenario:F-014-05)

<a id="ldl:F-014:relationship:O-19-F-014-06"></a>

### O-19-F-014-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-06](#ldl:F-014:scenario:F-014-06)

<a id="ldl:F-014:relationship:O-20-F-014-06"></a>

### O-20-F-014-06

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-06](#ldl:F-014:scenario:F-014-06)

<a id="ldl:F-014:relationship:O-23-F-014-06"></a>

### O-23-F-014-06

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-06](#ldl:F-014:scenario:F-014-06)

<a id="ldl:F-014:relationship:O-19-F-014-07"></a>

### O-19-F-014-07

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-07](#ldl:F-014:scenario:F-014-07)

<a id="ldl:F-014:relationship:O-20-F-014-07"></a>

### O-20-F-014-07

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-07](#ldl:F-014:scenario:F-014-07)

<a id="ldl:F-014:relationship:O-23-F-014-07"></a>

### O-23-F-014-07

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-07](#ldl:F-014:scenario:F-014-07)

<a id="ldl:F-014:relationship:O-19-F-014-08"></a>

### O-19-F-014-08

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-08](#ldl:F-014:scenario:F-014-08)

<a id="ldl:F-014:relationship:O-20-F-014-08"></a>

### O-20-F-014-08

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-08](#ldl:F-014:scenario:F-014-08)

<a id="ldl:F-014:relationship:O-23-F-014-08"></a>

### O-23-F-014-08

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-08](#ldl:F-014:scenario:F-014-08)

<a id="ldl:F-014:relationship:O-19-F-014-09"></a>

### O-19-F-014-09

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-014#scenario/F-014-09](#ldl:F-014:scenario:F-014-09)

<a id="ldl:F-014:relationship:O-20-F-014-09"></a>

### O-20-F-014-09

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-014#scenario/F-014-09](#ldl:F-014:scenario:F-014-09)

<a id="ldl:F-014:relationship:O-23-F-014-09"></a>

### O-23-F-014-09

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-014#scenario/F-014-09](#ldl:F-014:scenario:F-014-09)
