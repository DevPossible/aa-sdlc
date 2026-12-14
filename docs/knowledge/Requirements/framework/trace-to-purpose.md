<!-- Generated from ldl/requirements/framework/trace-to-purpose.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Every change traces back to its purpose · F-043

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `be13cb6a8b1f01f9585cc6235cdf8416fa7e9981cd7d8d5fdbfa064264358fbe`

## Feature

<a id="ldl:F-043:feature:F-043"></a>

### F-043

**Output path**  framework/trace-to-purpose.feature

**Tags**  @framework · @agent · @O-19 · @O-03 · @T-12

**Description**  Every change to the repository can be followed back to why it was made. The commit names a<br>ticket, the ticket links to the scenarios it satisfies or to the decision record or page that<br>explains it, and the scenario is tagged with the ticket. The chain runs in both directions.<br>A change that cannot name its purpose is a ticket to create first or work not to do.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket linked to scenarios in a feature file

## Scenarios

<a id="ldl:F-043:scenario:F-043-01"></a>

### F-043-01 · A change carries its purpose with it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-01

**Tags**  @G-42

- When "/aa-dev-implement" makes a change for the ticket
- Then the branch name references the ticket
- And every commit message footer references the ticket
- And the merge request references the ticket
- And the ticket links back to the merge request

<a id="ldl:F-043:scenario:F-043-02"></a>

### F-043-02 · From a line of code to the requirement and back

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-02

**Tags**  @G-42

- Given a merged change for the ticket
- When someone follows the chain from a changed line
- Then the commit names the ticket
- And the ticket names the scenario the change satisfies
- And the scenario carries the ticket tag
- And from the scenario the same commit can be reached

<a id="ldl:F-043:scenario:F-043-03"></a>

### F-043-03 · A change with no purpose is stopped before it is made

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-03

**Tags**  @G-42

- Given the agent notices unrelated code it would like to tidy while implementing the ticket
- When it considers making the change
- Then it does not make it on this branch
- And it raises a ticket for the tidy-up, or leaves it
- And the ticket's change stays within its own purpose

<a id="ldl:F-043:scenario:F-043-04"></a>

### F-043-04 · Work with no scenario names a documented explanation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-04

**Tags**  @G-42

- Given a change that no scenario states, such as a dependency upgrade
- When "/aa-dev-implement" makes it
- Then the ticket links to the decision record or page that explains why
- And the commit references the ticket

<a id="ldl:F-043:scenario:F-043-05"></a>

### F-043-05 · Review finds a hunk that traces to nothing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-05

**Tags**  @G-42

- Given a merge request whose diff includes a change unrelated to the ticket's scenarios or stated reason
- When "/aa-dev-review" reviews it
- Then a finding names the hunk and says what purpose it lacks
- And the finding asks for a ticket or for the hunk to be removed

<a id="ldl:F-043:scenario:F-043-06"></a>

### F-043-06 · An incident fix is traced like any other change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-06

**Tags**  @G-42

- Given a change made during an incident to restore service
- When "/aa-sup-respond-incident" records the mitigation
- Then the change references the incident ticket
- And the incident ticket links to the change
- And the post-incident review links the permanent fix to its own ticket

<a id="ldl:F-043:scenario:F-043-07"></a>

### F-043-07 · A release with an untraced commit is not ready

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-07

- Given a commit since the last release tag references no ticket
- When "/aa-rel-prepare-release" runs
- Then the commit is a finding on the release ticket
- And the release is not marked ready until it traces to a ticket or gets one

<a id="ldl:F-043:scenario:F-043-08"></a>

### F-043-08 · Health reports a broken chain

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/trace-to-purpose.md#F-043-08

**Tags**  @R-33

- Given a recent commit references no ticket
- And a ticket referenced by recent commits links to no scenario, record, or page
- When "/aa-fw-health" runs
- Then R-33 is reported as unmet
- And the report lists the commit and the ticket

## Relationships

<a id="ldl:F-043:relationship:O-19-F-043-01"></a>

### O-19-F-043-01

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-01](#ldl:F-043:scenario:F-043-01)

<a id="ldl:F-043:relationship:O-03-F-043-01"></a>

### O-03-F-043-01

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-01](#ldl:F-043:scenario:F-043-01)

<a id="ldl:F-043:relationship:O-19-F-043-02"></a>

### O-19-F-043-02

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-02](#ldl:F-043:scenario:F-043-02)

<a id="ldl:F-043:relationship:O-03-F-043-02"></a>

### O-03-F-043-02

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-02](#ldl:F-043:scenario:F-043-02)

<a id="ldl:F-043:relationship:O-19-F-043-03"></a>

### O-19-F-043-03

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-03](#ldl:F-043:scenario:F-043-03)

<a id="ldl:F-043:relationship:O-03-F-043-03"></a>

### O-03-F-043-03

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-03](#ldl:F-043:scenario:F-043-03)

<a id="ldl:F-043:relationship:O-19-F-043-04"></a>

### O-19-F-043-04

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-04](#ldl:F-043:scenario:F-043-04)

<a id="ldl:F-043:relationship:O-03-F-043-04"></a>

### O-03-F-043-04

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-04](#ldl:F-043:scenario:F-043-04)

<a id="ldl:F-043:relationship:O-19-F-043-05"></a>

### O-19-F-043-05

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-05](#ldl:F-043:scenario:F-043-05)

<a id="ldl:F-043:relationship:O-03-F-043-05"></a>

### O-03-F-043-05

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-05](#ldl:F-043:scenario:F-043-05)

<a id="ldl:F-043:relationship:O-19-F-043-06"></a>

### O-19-F-043-06

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-06](#ldl:F-043:scenario:F-043-06)

<a id="ldl:F-043:relationship:O-03-F-043-06"></a>

### O-03-F-043-06

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-06](#ldl:F-043:scenario:F-043-06)

<a id="ldl:F-043:relationship:O-19-F-043-07"></a>

### O-19-F-043-07

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-07](#ldl:F-043:scenario:F-043-07)

<a id="ldl:F-043:relationship:O-03-F-043-07"></a>

### O-03-F-043-07

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-07](#ldl:F-043:scenario:F-043-07)

<a id="ldl:F-043:relationship:O-19-F-043-08"></a>

### O-19-F-043-08

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-043#scenario/F-043-08](#ldl:F-043:scenario:F-043-08)

<a id="ldl:F-043:relationship:O-03-F-043-08"></a>

### O-03-F-043-08

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-043#scenario/F-043-08](#ldl:F-043:scenario:F-043-08)
