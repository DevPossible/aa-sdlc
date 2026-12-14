<!-- Generated from ldl/requirements/framework/new-opinion.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-internal-new-opinion adds an opinion with all of its plumbing · F-030

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `b8b75150d80962d6de0f9f345cfddfa96ef617ee1aa86bf79c82b7f55490b905`

## Feature

<a id="ldl:F-030:feature:F-030"></a>

### F-030

**Output path**  framework/new-opinion.feature

**Tags**  @framework · @agent · @fw

**Description**  An opinion is only real when the framework depends on it. The command adds the entry and<br>everything the entry implies, in one change, in the aa-sdlc repository.

**Background**

- Given I am in the aa-sdlc repository

## Scenarios

<a id="ldl:F-030:scenario:F-030-01"></a>

### F-030-01 · Add a well-formed opinion

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-opinion.md#F-030-01

- When I run "/aa-internal-new-opinion" with a stance, its reasoning, and the alternatives it rejects
- Then docs/opinions.md gains an entry with the next O-nn id
- And the entry has stance, why, rejected, would-change-our-mind, and requirements
- And the README's opinions list and the design's opinions sentence include it

<a id="ldl:F-030:scenario:F-030-02"></a>

### F-030-02 · Implied requirements and guidance are created

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-opinion.md#F-030-02

- Given the stance assumes a capability the framework did not previously require
- When I run "/aa-internal-new-opinion"
- Then a requirement with met and unmet scenarios exists for the capability
- And any practice the stance demands is guidance attached to the steps it applies to

<a id="ldl:F-030:scenario:F-030-03"></a>

### F-030-03 · A stance that names a tool is refused

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-opinion.md#F-030-03

- Given the stance names a product or language
- When I run "/aa-internal-new-opinion"
- Then it reports the tenet T-01 violation
- And it does not write the entry until the stance is rewritten

<a id="ldl:F-030:scenario:F-030-04"></a>

### F-030-04 · Ids are never reused

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-opinion.md#F-030-04

- Given an earlier opinion was withdrawn
- When I run "/aa-internal-new-opinion"
- Then the new opinion takes the next unused id, not the withdrawn one

<a id="ldl:F-030:scenario:F-030-05"></a>

### F-030-05 · The change is verified before it is reported

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/new-opinion.md#F-030-05

- When "/aa-internal-new-opinion" finishes
- Then the unit test tier has been run and passes
- And docs/discipline-review.md has been regenerated
- And the decision log records the opinion
- And the report lists every file changed
