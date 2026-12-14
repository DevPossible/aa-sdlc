<!-- Generated from ldl/requirements/operations/observability.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-ops-observability makes the running system visible · F-048

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `40352b3bff9589d969cbaa015f8cc18c043383072ce103945ae709b23358f851`

## Feature

<a id="ldl:F-048:feature:F-048"></a>

### F-048

**Output path**  operations/observability.feature

**Tags**  @agent · @operations · @O-16

**Description**  Every scenario maps to a signal production can show, the dashboards show the outcome metrics<br>and the health of each component, every alert is code in the repository with a runbook, an<br>owner, and a reasoned threshold, and a scenario the code cannot show becomes a ticket for the<br>signal.

**Background**

- Given a project bootstrapped with "aa init"
- And an anchor epic with outcome metrics and scenarios linked to the ticket

## Scenarios

<a id="ldl:F-048:scenario:F-048-01"></a>

### F-048-01 · Every scenario maps to a signal

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-01

- When "/aa-ops-observability" runs
- Then the ticket lists, for each scenario, the metric, log event, or trace that shows it being met and the component that emits it
- And signals users feel, latency and error rate at the edge, come before machine measures

<a id="ldl:F-048:scenario:F-048-02"></a>

### F-048-02 · A missing signal is a ticket on the code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-02

- Given a scenario that production cannot currently show
- When "/aa-ops-observability" reaches it
- Then a ticket for the code change that emits the signal is raised and linked from the anchor ticket
- And no alert is defined on a signal that does not exist yet

<a id="ldl:F-048:scenario:F-048-03"></a>

### F-048-03 · Dashboards show the outcome and the health of each component

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-03

- When "/aa-ops-observability" builds the dashboards
- Then the dashboards in the observability tool show the outcome metrics from define-outcome
- And they show the health of each component in the architecture
- And each dashboard is linked from the knowledge base page and the page from the dashboard

<a id="ldl:F-048:scenario:F-048-04"></a>

### F-048-04 · The runbook comes before the alert

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-04

- When "/aa-ops-observability" defines an alert
- Then a runbook for it exists in the documents folder before the alert is enabled
- And the alert names its owner and the reason for its threshold

<a id="ldl:F-048:scenario:F-048-05"></a>

### F-048-05 · Alerts are code in the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-05

- Given the observability tool accepts alert definitions as code
- When "/aa-ops-observability" defines the alerts
- Then the definitions are in the repository and staged with the runbooks as one change set with a Conventional Commit message
- And no commit is made unless the user asked for it

<a id="ldl:F-048:scenario:F-048-06"></a>

### F-048-06 · Alerts the tool cannot hold as code are documented

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-06

- Given the observability tool does not accept alert definitions as code
- When "/aa-ops-observability" defines the alerts
- Then each alert is documented in the documents folder with its runbook, owner, and threshold

<a id="ldl:F-048:scenario:F-048-07"></a>

### F-048-07 · An alert nobody would act on is not added

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-07

- Given a proposed alert has no action anyone would take when it fires
- When "/aa-ops-observability" reviews the alerts
- Then the alert is removed or not added
- And the reason is recorded on the ticket

<a id="ldl:F-048:scenario:F-048-08"></a>

### F-048-08 · The signals are proven to arrive

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/operations/observability.md#F-048-08

- When "/aa-ops-observability" finishes
- Then the system was exercised or a known event replayed
- And what the dashboard showed and which alerts fired is quoted in the report

## Relationships

<a id="ldl:F-048:relationship:O-16-F-048-01"></a>

### O-16-F-048-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-01](#ldl:F-048:scenario:F-048-01)

<a id="ldl:F-048:relationship:O-16-F-048-02"></a>

### O-16-F-048-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-02](#ldl:F-048:scenario:F-048-02)

<a id="ldl:F-048:relationship:O-16-F-048-03"></a>

### O-16-F-048-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-03](#ldl:F-048:scenario:F-048-03)

<a id="ldl:F-048:relationship:O-16-F-048-04"></a>

### O-16-F-048-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-04](#ldl:F-048:scenario:F-048-04)

<a id="ldl:F-048:relationship:O-16-F-048-05"></a>

### O-16-F-048-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-05](#ldl:F-048:scenario:F-048-05)

<a id="ldl:F-048:relationship:O-16-F-048-06"></a>

### O-16-F-048-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-06](#ldl:F-048:scenario:F-048-06)

<a id="ldl:F-048:relationship:O-16-F-048-07"></a>

### O-16-F-048-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-07](#ldl:F-048:scenario:F-048-07)

<a id="ldl:F-048:relationship:O-16-F-048-08"></a>

### O-16-F-048-08

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-048#scenario/F-048-08](#ldl:F-048:scenario:F-048-08)
