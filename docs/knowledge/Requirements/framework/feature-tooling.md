<!-- Generated from ldl/requirements/framework/feature-tooling.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Feature tooling preserves reviewed requirements · F-093

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `f98965f2859f7e6868fa446fcbb7e30e0dddd922e6b6b58b037906cad9366bcd`

## Feature

<a id="ldl:F-093:feature:F-093"></a>

### F-093

**Output path**  framework/feature-tooling.feature

**Tags**  @agent · @T-12

**Description**  The ten behavior changes approved in the eleven-item backport on 2026-11-02.<br>Executable regression coverage and the local approval anchor are in docs/feature-tooling-backport.md.

## Scenarios

<a id="ldl:F-093:scenario:F-093-01"></a>

### F-093-01 · MCP exports preserve every scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-01

- Given a feature page exported with Setext headings or empty table headers
- When the page is converted
- Then the Approved output equals the canonical Markdown output including identities steps and examples

<a id="ldl:F-093:scenario:F-093-02"></a>

### F-093-02 · Malformed requirement tables cannot disappear

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-02

- Given a page with malformed duplicate foreign or unconsumed requirement tables
- When the page is converted including a selected subset
- Then conversion fails before generating acceptance output

<a id="ldl:F-093:scenario:F-093-03"></a>

### F-093-03 · Invalid synchronization sources preserve the batch

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-03

- Given existing generated features and a missing Requirements folder invalid page duplicate destination or unsafe filename
- When feature synchronization is requested
- Then it fails before changing any generated file

<a id="ldl:F-093:scenario:F-093-04"></a>

### F-093-04 · Public tooling modules have versioned manifests

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-04

- Given the installed feature converter and snapshot importer
- When their manifests are inspected and imported
- Then each declares its version PowerShell requirement and explicit public exports

<a id="ldl:F-093:scenario:F-093-05"></a>

### F-093-05 · Snapshot import uses the configured knowledge identity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-05

- Given an offline storage snapshot and the project's configured knowledge space and URL
- When the snapshot is imported
- Then only Approved scenarios generate with the exact page and version provenance
- And invalid metadata wrong spaces and unsupported content are rejected

<a id="ldl:F-093:scenario:F-093-06"></a>

### F-093-06 · Named entities preserve one reference layer

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-06

- Given a storage snapshot containing named numeric and escaped entity references
- When it is imported
- Then recognized references retain their exact text without becoming markup
- And unknown references DTDs and external entities are rejected

<a id="ldl:F-093:scenario:F-093-07"></a>

### F-093-07 · Simple preamble lists preserve meaning

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-07

- Given a storage snapshot containing a simple ordered or unordered preamble list
- When it is imported
- Then item order text and links survive
- And unsupported nesting attributes casing and scenario lists are rejected

<a id="ldl:F-093:scenario:F-093-08"></a>

### F-093-08 · Snapshot command preserves destination identity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-08

- Given an offline snapshot and an existing generated feature
- When the snapshot command generates or checks its output
- Then source changes downgrades same-version conflicts and hand edits are rejected without replacing existing bytes
- And lost approvals never silently delete the destination

<a id="ldl:F-093:scenario:F-093-09"></a>

### F-093-09 · Exact Approved scenario selection preserves source order

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-09

- Given a fully validated feature page and an explicit list of Approved scenario IDs
- When a component projection is generated
- Then only those scenarios generate in source order with their IDs recorded
- And empty duplicate unknown case-mismatched Draft or Retired selections are rejected

<a id="ldl:F-093:scenario:F-093-10"></a>

### F-093-10 · Selected output binds the full source

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/feature-tooling.md#F-093-10

- Given a selected projection bound to its full source Markdown checksum
- When the source selection version or projection metadata changes
- Then the import command rejects same-version conflicts malformed metadata and silent membership changes
- And a newer valid source updates the full-source checksum even when selected steps stay unchanged
