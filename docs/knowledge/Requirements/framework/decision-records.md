<!-- Generated from ldl/requirements/framework/decision-records.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Decisions are decision records · F-023

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `97ff24d5abc042ab2cec0ea6fca641eb8354ea6462bb93b21af88043ccdeee73`

## Feature

<a id="ldl:F-023:feature:F-023"></a>

### F-023

**Output path**  framework/decision-records.feature

**Tags**  @framework · @agent · @O-18 · @O-04 · @T-04

**Description**  Every significant decision, technical, product, or process, is a decision record: one<br>screen, numbered next in one sequence per repository, dated, with context, options,<br>decision, and consequences. A record is immutable once accepted; a change of mind is a new<br>record that supersedes the old one and links back.

**Background**

- Given a project bootstrapped with "aa init"
- And the decision record location the project config names holds record 0001

## Scenarios

<a id="ldl:F-023:scenario:F-023-01"></a>

### F-023-01 · A technical decision becomes the next record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-01

**Tags**  @G-41

- Given a ticket where a technology choice is made
- When "/aa-ta-decide" runs
- Then record 0002 is written in the decision record location
- And it is dated and states context, options considered, the decision, and consequences
- And it is linked from the anchor ticket and the ticket links back

<a id="ldl:F-023:scenario:F-023-02"></a>

### F-023-02 · A product decision gets the same form

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-02

**Tags**  @G-41

- Given "/aa-pd-prioritise" demotes an epic that was committed to a date
- When the change of rank is recorded
- Then a decision record is written with the options and the reason
- And the ticket comment cites the record rather than restating it

<a id="ldl:F-023:scenario:F-023-03"></a>

### F-023-03 · A process decision from a retrospective is a record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-03

**Tags**  @G-41

- Given a retrospective agrees to change how the team reviews merge requests
- When "/aa-pm-retrospective" records the action
- Then a decision record captures the context, the options, and the choice
- And the improvement ticket links to it

<a id="ldl:F-023:scenario:F-023-04"></a>

### F-023-04 · A change of mind supersedes, never edits

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-04

**Tags**  @G-41

- Given record 0002 is accepted
- When the team later reverses that decision
- Then record 0003 is written stating the new decision and why
- And record 0002 gains only a superseded-by link to 0003
- And the body of record 0002 is unchanged

<a id="ldl:F-023:scenario:F-023-05"></a>

### F-023-05 · A decision made mid-implementation is captured

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-05

**Tags**  @G-41

- Given "/aa-dev-implement" discovers that the plan cannot be followed and chooses a different approach
- When the deviation is recorded on the ticket
- Then "/aa-ta-decide" writes a decision record for the choice
- And the plan on the ticket cites the record

<a id="ldl:F-023:scenario:F-023-06"></a>

### F-023-06 · The record fits on one screen

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-06

- Given a decision whose draft record runs to several pages
- When "/aa-ta-decide" reviews it
- Then it splits the draft into one record per decision
- And each record fits on one screen

<a id="ldl:F-023:scenario:F-023-07"></a>

### F-023-07 · The record lives where the config says

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-07

- Given the project config names a knowledge base location for decision records
- When a decision record is written
- Then it is created there with the next number in the same sequence
- And it is linked from the anchor ticket exactly as a repository record would be

<a id="ldl:F-023:scenario:F-023-08"></a>

### F-023-08 · Health reports an edited record

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/decision-records.md#F-023-08

**Tags**  @R-32

- Given the content of an accepted decision record was changed after acceptance
- When "/aa-fw-health" runs
- Then R-32 is reported as unmet with the record named

## Relationships

<a id="ldl:F-023:relationship:O-18-F-023-01"></a>

### O-18-F-023-01

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-01](#ldl:F-023:scenario:F-023-01)

<a id="ldl:F-023:relationship:O-04-F-023-01"></a>

### O-04-F-023-01

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-01](#ldl:F-023:scenario:F-023-01)

<a id="ldl:F-023:relationship:O-18-F-023-02"></a>

### O-18-F-023-02

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-02](#ldl:F-023:scenario:F-023-02)

<a id="ldl:F-023:relationship:O-04-F-023-02"></a>

### O-04-F-023-02

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-02](#ldl:F-023:scenario:F-023-02)

<a id="ldl:F-023:relationship:O-18-F-023-03"></a>

### O-18-F-023-03

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-03](#ldl:F-023:scenario:F-023-03)

<a id="ldl:F-023:relationship:O-04-F-023-03"></a>

### O-04-F-023-03

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-03](#ldl:F-023:scenario:F-023-03)

<a id="ldl:F-023:relationship:O-18-F-023-04"></a>

### O-18-F-023-04

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-04](#ldl:F-023:scenario:F-023-04)

<a id="ldl:F-023:relationship:O-04-F-023-04"></a>

### O-04-F-023-04

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-04](#ldl:F-023:scenario:F-023-04)

<a id="ldl:F-023:relationship:O-18-F-023-05"></a>

### O-18-F-023-05

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-05](#ldl:F-023:scenario:F-023-05)

<a id="ldl:F-023:relationship:O-04-F-023-05"></a>

### O-04-F-023-05

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-05](#ldl:F-023:scenario:F-023-05)

<a id="ldl:F-023:relationship:O-18-F-023-06"></a>

### O-18-F-023-06

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-06](#ldl:F-023:scenario:F-023-06)

<a id="ldl:F-023:relationship:O-04-F-023-06"></a>

### O-04-F-023-06

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-06](#ldl:F-023:scenario:F-023-06)

<a id="ldl:F-023:relationship:O-18-F-023-07"></a>

### O-18-F-023-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-07](#ldl:F-023:scenario:F-023-07)

<a id="ldl:F-023:relationship:O-04-F-023-07"></a>

### O-04-F-023-07

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-07](#ldl:F-023:scenario:F-023-07)

<a id="ldl:F-023:relationship:O-18-F-023-08"></a>

### O-18-F-023-08

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-023#scenario/F-023-08](#ldl:F-023:scenario:F-023-08)

<a id="ldl:F-023:relationship:O-04-F-023-08"></a>

### O-04-F-023-08

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-023#scenario/F-023-08](#ldl:F-023:scenario:F-023-08)
