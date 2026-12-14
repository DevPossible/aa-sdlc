<!-- Generated from ldl/requirements/security/security-test.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-sec-security-test proves the built system against the threat model · F-068

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `60ac6e97b799799008a76b08a22e939ccd072389e7b4a1c3d21422682182a1d1`

## Feature

<a id="ldl:F-068:feature:F-068"></a>

### F-068

**Output path**  security/security-test.feature

**Tags**  @agent · @security

**Description**  Test the built system for the weaknesses the threat model and the common weakness classes<br>predict, record a result for every security scenario and a ticket for every finding, and<br>map each required control to its evidence in the compliance report.

**Background**

- Given a project bootstrapped with "aa init"
- And a ticket with a threat model, security scenarios, and a built system in a production-like environment

## Scenarios

<a id="ldl:F-068:scenario:F-068-01"></a>

### F-068-01 · The model comes before the checklist

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-01

- When "/aa-sec-security-test" plans the tests
- Then every security scenario from the threat model has a named test
- And the common weakness classes are added after the scenarios, each with a named test

<a id="ldl:F-068:scenario:F-068-02"></a>

### F-068-02 · Production is never tested without written permission

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-02

- Given the only deployed system is production
- And the ticket carries no written permission to test it
- When "/aa-sec-security-test" starts
- Then it stops before running any test against production
- And it records on the ticket what permission is needed

<a id="ldl:F-068:scenario:F-068-03"></a>

### F-068-03 · A scanner result counts only for the current revision

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-03

- Given a dependency scan report exists from an earlier revision
- When "/aa-sec-security-test" runs the security tooling
- Then it runs the scanner against the current revision
- And it quotes the actual output rather than the earlier report

<a id="ldl:F-068:scenario:F-068-04"></a>

### F-068-04 · Every scenario has a result and every finding has a ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-04

- When "/aa-sec-security-test" finishes the run
- Then every security scenario has a result on the ticket, including any reported as not run with the reason
- And every finding has a severity from impact and likelihood and a ticket in the configured ticket project
- And every finding can be reproduced from the recorded steps

<a id="ldl:F-068:scenario:F-068-05"></a>

### F-068-05 · The compliance report maps controls to evidence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-05

- When "/aa-sec-security-test" updates the security compliance report
- Then every control the organisation requires maps to the evidence that it is met or to the ticket that will meet it
- And no control is left unmapped

<a id="ldl:F-068:scenario:F-068-06"></a>

### F-068-06 · Run output in the repository is staged, committed only with authorization

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-06

- Given the project config keeps run output in the documents folder
- When "/aa-sec-security-test" finishes
- Then the run output is staged with a Conventional Commit message naming the ticket
- And no commit is made without explicit authorization covering the task

<a id="ldl:F-068:scenario:F-068-07"></a>

### F-068-07 · The security pass is run by a separate mind where one is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/security/security-test.md#F-068-07

- Given the harness has explicit authorization to run the aa-sec subagent
- When "/aa-sec-security-test" runs
- Then it hands the plan, the tooling, the scenarios, and the findings to the aa-sec subagent with the threat model
- And where no separate reviewer is authorized or available it does that work itself
