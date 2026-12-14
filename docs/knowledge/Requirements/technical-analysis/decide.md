<!-- Generated from ldl/requirements/technical-analysis/decide.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-ta-decide records one significant decision as a decision record · F-074

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `ecbe6fa86bbf716d9efd24fa5d4ec9ff2e1cd0b8f66f3c0cf67ba089bcaff6b2`

## Feature

<a id="ldl:F-074:feature:F-074"></a>

### F-074

**Output path**  technical-analysis/decide.feature

**Tags**  @agent · @technical-analysis · @O-04 · @O-18 · @O-20

**Description**  Capture one technical decision, made in an architecture session or in the middle of a<br>change, as a one-screen record with context, options, decision, and consequences, numbered<br>next in the repository sequence, dated, immutable once accepted, and linked from its ticket.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket on which a technical decision has arisen

## Scenarios

<a id="ldl:F-074:scenario:F-074-01"></a>

### F-074-01 · The record has every part and one screen

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-01

- When "/aa-ta-decide" writes the record
- Then the record states the context, the options considered, the decision, and the consequences
- And it is numbered next in the repository sequence and dated
- And it fits on one screen

<a id="ldl:F-074:scenario:F-074-02"></a>

### F-074-02 · The losing options are recorded with the winner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-02

- Given three options were seriously considered
- When "/aa-ta-decide" writes the record
- Then all three options appear with what each costs and gives
- And the chosen option is the simplest that meets the scenarios that exist

<a id="ldl:F-074:scenario:F-074-03"></a>

### F-074-03 · An existing record that answers the question is cited, not duplicated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-03

- Given an accepted decision record already answers the question
- When "/aa-ta-decide" reads the records in the same area
- Then it cites that record on the ticket
- And no new record is written

<a id="ldl:F-074:scenario:F-074-04"></a>

### F-074-04 · A reversal supersedes and never edits

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-04

- Given an accepted decision record is being reversed
- When "/aa-ta-decide" records the reversal
- Then a new record names the record it supersedes and links back to it
- And the superseded record is unchanged

<a id="ldl:F-074:scenario:F-074-05"></a>

### F-074-05 · The record and the ticket link both ways

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-05

- When "/aa-ta-decide" finishes
- Then the record links to the ticket and the ticket links to the record
- And anything the decision left open is a question on the ticket

<a id="ldl:F-074:scenario:F-074-06"></a>

### F-074-06 · A record in the repository is staged, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/technical-analysis/decide.md#F-074-06

- Given the project config keeps decision records in the documents folder
- When "/aa-ta-decide" finishes
- Then the new record is staged with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

## Relationships

<a id="ldl:F-074:relationship:O-04-F-074-01"></a>

### O-04-F-074-01

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-01](#ldl:F-074:scenario:F-074-01)

<a id="ldl:F-074:relationship:O-18-F-074-01"></a>

### O-18-F-074-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-01](#ldl:F-074:scenario:F-074-01)

<a id="ldl:F-074:relationship:O-20-F-074-01"></a>

### O-20-F-074-01

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-01](#ldl:F-074:scenario:F-074-01)

<a id="ldl:F-074:relationship:O-04-F-074-02"></a>

### O-04-F-074-02

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-02](#ldl:F-074:scenario:F-074-02)

<a id="ldl:F-074:relationship:O-18-F-074-02"></a>

### O-18-F-074-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-02](#ldl:F-074:scenario:F-074-02)

<a id="ldl:F-074:relationship:O-20-F-074-02"></a>

### O-20-F-074-02

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-02](#ldl:F-074:scenario:F-074-02)

<a id="ldl:F-074:relationship:O-04-F-074-03"></a>

### O-04-F-074-03

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-03](#ldl:F-074:scenario:F-074-03)

<a id="ldl:F-074:relationship:O-18-F-074-03"></a>

### O-18-F-074-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-03](#ldl:F-074:scenario:F-074-03)

<a id="ldl:F-074:relationship:O-20-F-074-03"></a>

### O-20-F-074-03

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-03](#ldl:F-074:scenario:F-074-03)

<a id="ldl:F-074:relationship:O-04-F-074-04"></a>

### O-04-F-074-04

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-04](#ldl:F-074:scenario:F-074-04)

<a id="ldl:F-074:relationship:O-18-F-074-04"></a>

### O-18-F-074-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-04](#ldl:F-074:scenario:F-074-04)

<a id="ldl:F-074:relationship:O-20-F-074-04"></a>

### O-20-F-074-04

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-04](#ldl:F-074:scenario:F-074-04)

<a id="ldl:F-074:relationship:O-04-F-074-05"></a>

### O-04-F-074-05

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-05](#ldl:F-074:scenario:F-074-05)

<a id="ldl:F-074:relationship:O-18-F-074-05"></a>

### O-18-F-074-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-05](#ldl:F-074:scenario:F-074-05)

<a id="ldl:F-074:relationship:O-20-F-074-05"></a>

### O-20-F-074-05

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-05](#ldl:F-074:scenario:F-074-05)

<a id="ldl:F-074:relationship:O-04-F-074-06"></a>

### O-04-F-074-06

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-074#scenario/F-074-06](#ldl:F-074:scenario:F-074-06)

<a id="ldl:F-074:relationship:O-18-F-074-06"></a>

### O-18-F-074-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-074#scenario/F-074-06](#ldl:F-074:scenario:F-074-06)

<a id="ldl:F-074:relationship:O-20-F-074-06"></a>

### O-20-F-074-06

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-074#scenario/F-074-06](#ldl:F-074:scenario:F-074-06)
