<!-- Generated from ldl/requirements/technical-analysis/spike.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ta-spike answers a technical question inside a time box · F-075

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `810fc87ac75b3965f2888185b1ec39e8f4709c7647c8e84f34ded98736d5735f`

## Feature

<a id="ldl:F-075:feature:F-075"></a>

### F-075

**Output path**  technical-analysis/spike.feature

**Tags**  @agent · @technical-analysis · @O-18

**Description**  Resolve a technical unknown with a time-boxed investigation whose artifact is the finding on<br>the ticket, not the code. Throwaway code stays on its own branch, clearly marked, and a<br>finding that decides something becomes a decision record.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket stating a technical question and a time box

## Scenarios

<a id="ldl:F-075:scenario:F-075-01"></a>

### F-075-01 · The question is written before the code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-01

- Given the ticket names a question but not what would answer it
- When "/aa-ta-spike" starts
- Then it writes on the ticket what evidence would answer the question
- And no code is written until the question and the time box are on the ticket

<a id="ldl:F-075:scenario:F-075-02"></a>

### F-075-02 · The time box is stated and kept

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-02

- When "/aa-ta-spike" reaches the time box with the question unanswered
- Then it stops
- And the finding on the ticket says what was tried, what was learned, and what would answer the question

<a id="ldl:F-075:scenario:F-075-03"></a>

### F-075-03 · Spike code never reaches the main branch

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-03

- When "/aa-ta-spike" writes code
- Then the code is on a branch named for the ticket and marked as spike code
- And it is not merged to the main branch

<a id="ldl:F-075:scenario:F-075-04"></a>

### F-075-04 · The finding quotes evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-04

- When "/aa-ta-spike" records the finding
- Then the finding answers the stated question
- And the actual output of what was run is quoted rather than described
- And the finding says what to do next

<a id="ldl:F-075:scenario:F-075-05"></a>

### F-075-05 · A finding that decides something becomes a decision record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-05

- Given the spike settles which of two approaches to take
- When "/aa-ta-spike" records the finding
- Then a decision record is written, numbered next in the sequence and dated, naming both approaches
- And the record is linked from the ticket

<a id="ldl:F-075:scenario:F-075-06"></a>

### F-075-06 · Keeping the spike code is a decision and a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/spike.md#F-075-06

- Given the spike code appears good enough to keep
- When "/aa-ta-spike" finishes
- Then that is recorded as a decision and a ticket to implement it properly
- And the spike branch is staged and presented with no commit unless the user asked for it

## Relationships

<a id="ldl:F-075:relationship:O-18-F-075-01"></a>

### O-18-F-075-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-01](#ldl:F-075:scenario:F-075-01)

<a id="ldl:F-075:relationship:O-18-F-075-02"></a>

### O-18-F-075-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-02](#ldl:F-075:scenario:F-075-02)

<a id="ldl:F-075:relationship:O-18-F-075-03"></a>

### O-18-F-075-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-03](#ldl:F-075:scenario:F-075-03)

<a id="ldl:F-075:relationship:O-18-F-075-04"></a>

### O-18-F-075-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-04](#ldl:F-075:scenario:F-075-04)

<a id="ldl:F-075:relationship:O-18-F-075-05"></a>

### O-18-F-075-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-05](#ldl:F-075:scenario:F-075-05)

<a id="ldl:F-075:relationship:O-18-F-075-06"></a>

### O-18-F-075-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-075#scenario/F-075-06](#ldl:F-075:scenario:F-075-06)
