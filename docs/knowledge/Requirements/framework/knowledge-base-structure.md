<!-- Generated from ldl/requirements/framework/knowledge-base-structure.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# The knowledge base has one structure · F-084

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `63403d561e43881b6cb7bf643fcc3e96751f3de1ef5e3bbbace2f42e82b53a6b`

## Feature

<a id="ldl:F-084:feature:F-084"></a>

### F-084

**Output path**  framework/knowledge-base-structure.feature

**Tags**  @framework · @agent · @O-27 · @T-12 · @T-14

**Description**  Every project's knowledge base has six top-level sections under the project's own root:<br>Overview, Requirements, Architecture, Operations, Releases, and Guides. The feature pages under<br>Requirements are the source of truth for requirements, and the repository's feature files are<br>pulled from them; decision records stay in the repository and the other pages explain and<br>index. Superseded pages are marked and linked, never deleted.

**Background**

- Given a project bootstrapped with "aa init" with a linked knowledge base

## Scenarios

<a id="ldl:F-084:scenario:F-084-01"></a>

### F-084-01 · A requirement page lives under Requirements and names its feature

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/knowledge-base-structure.md#F-084-01

- When "/aa-ba-refine-requirements" writes the page for a feature
- Then the page is under the Requirements section of the project's own root
- And its title names the feature and its feature id
- And the feature file pulled from it names the page and its version in its provenance header

<a id="ldl:F-084:scenario:F-084-02"></a>

### F-084-02 · A decision is indexed, not copied

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/knowledge-base-structure.md#F-084-02

- When "/aa-ta-decide" records a decision
- Then the decision record is written in the repository
- And the Architecture section's index of decision records links to it

<a id="ldl:F-084:scenario:F-084-03"></a>

### F-084-03 · A superseded page is kept and linked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/knowledge-base-structure.md#F-084-03

- Given a Guides page that a change has made wrong
- When "/aa-doc-maintain-docs" replaces it with a new page
- Then the old page is marked superseded and links to the new one
- And the old page is not deleted

<a id="ldl:F-084:scenario:F-084-04"></a>

### F-084-04 · A missing section is offered, not assumed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/knowledge-base-structure.md#F-084-04

- Given the knowledge base has no Releases section
- When "/aa-fw-init" runs
- Then it offers to create the Releases section, and creates it only with the user's consent

<a id="ldl:F-084:scenario:F-084-05"></a>

### F-084-05 · In a shared space, the sections are under the project's own root

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/knowledge-base-structure.md#F-084-05

**Tags**  @T-14 · @G-55

- Given a knowledge base space shared with other projects
- When "/aa-fw-init" creates the sections with the user's consent
- Then they are created under the project's own root page
- And no other project's page and nothing in the space's structure is changed

## Relationships

<a id="ldl:F-084:relationship:O-27-F-084-01"></a>

### O-27-F-084-01

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-084#scenario/F-084-01](#ldl:F-084:scenario:F-084-01)

<a id="ldl:F-084:relationship:O-27-F-084-02"></a>

### O-27-F-084-02

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-084#scenario/F-084-02](#ldl:F-084:scenario:F-084-02)

<a id="ldl:F-084:relationship:O-27-F-084-03"></a>

### O-27-F-084-03

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-084#scenario/F-084-03](#ldl:F-084:scenario:F-084-03)

<a id="ldl:F-084:relationship:O-27-F-084-04"></a>

### O-27-F-084-04

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-084#scenario/F-084-04](#ldl:F-084:scenario:F-084-04)

<a id="ldl:F-084:relationship:O-27-F-084-05"></a>

### O-27-F-084-05

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-084#scenario/F-084-05](#ldl:F-084:scenario:F-084-05)
