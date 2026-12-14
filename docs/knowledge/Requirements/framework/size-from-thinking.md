<!-- Generated from ldl/requirements/framework/size-from-thinking.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# A size is grounded in implementation thinking · F-040

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `c9dd9a7e8789189d044a544f5e8ef56f15d419504ac9ed519a33aa172adfa5a8`

## Feature

<a id="ldl:F-040:feature:F-040"></a>

### F-040

**Output path**  framework/size-from-thinking.feature

**Tags**  @framework · @agent · @O-10 · @T-07

**Description**  No unit of work carries a size or an effort estimate that is not backed by written thought<br>about how it will be built: what changes, what is unknown, what could go wrong. The depth<br>matches the stakes. The framework does not say when the thinking happens or who does it;<br>it says a number without it is a guess, labelled as one and never recorded as the size.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket whose scenarios are linked and whose questions are answered
- And the ticket has no size

## Scenarios

<a id="ldl:F-040:scenario:F-040-01"></a>

### F-040-01 · A ticket is sized from written implementation thinking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-01

**Tags**  @G-28

- When "/aa-rf-refine-ticket" sizes the ticket
- Then the ticket first records what changes, what is unknown, and what could go wrong
- And the size is recorded on the ticket after that reasoning
- And the size cites the reasoning as its basis

<a id="ldl:F-040:scenario:F-040-02"></a>

### F-040-02 · The depth of thinking matches the stakes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-02

**Tags**  @G-28

- Given one ticket changes a label and another changes a payment flow
- When each is sized
- Then the label ticket's reasoning is a sentence naming the file that changes
- And the payment ticket's reasoning is a full implementation plan
- And both sizes cite their reasoning

<a id="ldl:F-040:scenario:F-040-03"></a>

### F-040-03 · A number asked for before any thinking is a labelled guess

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-03

**Tags**  @G-28

- Given the ticket has no written thought about how it will be built
- When a size or estimate is requested for it
- Then the answer is a range labelled as a guess
- And no size is recorded on the ticket
- And the ticket is not reported as ready

<a id="ldl:F-040:scenario:F-040-04"></a>

### F-040-04 · An iteration is not committed on a guess

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-04

**Tags**  @G-28

- Given a ticket carries a size with no reasoning behind it
- When "/aa-pm-plan-iteration" considers it
- Then the ticket is reported as not ready
- And it is not committed to the iteration
- And the reason names the missing reasoning

<a id="ldl:F-040:scenario:F-040-05"></a>

### F-040-05 · The implementation plan checks the size

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-05

- Given a sized ticket whose reasoning was a short sketch
- When "/aa-ip-plan-implementation" produces a plan that reveals more than the sketch saw
- Then the size on the ticket is revised
- And the revision says what the plan found that the sketch did not

<a id="ldl:F-040:scenario:F-040-06"></a>

### F-040-06 · Health reports sizes with nothing behind them

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/size-from-thinking.md#F-040-06

**Tags**  @R-23

- Given sized tickets in the configured project have no implementation thinking recorded
- When "/aa-fw-health" runs
- Then R-23 is reported as unmet with those tickets listed

## Relationships

<a id="ldl:F-040:relationship:O-10-F-040-01"></a>

### O-10-F-040-01

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-01](#ldl:F-040:scenario:F-040-01)

<a id="ldl:F-040:relationship:O-10-F-040-02"></a>

### O-10-F-040-02

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-02](#ldl:F-040:scenario:F-040-02)

<a id="ldl:F-040:relationship:O-10-F-040-03"></a>

### O-10-F-040-03

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-03](#ldl:F-040:scenario:F-040-03)

<a id="ldl:F-040:relationship:O-10-F-040-04"></a>

### O-10-F-040-04

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-04](#ldl:F-040:scenario:F-040-04)

<a id="ldl:F-040:relationship:O-10-F-040-05"></a>

### O-10-F-040-05

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-05](#ldl:F-040:scenario:F-040-05)

<a id="ldl:F-040:relationship:O-10-F-040-06"></a>

### O-10-F-040-06

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-040#scenario/F-040-06](#ldl:F-040:scenario:F-040-06)
