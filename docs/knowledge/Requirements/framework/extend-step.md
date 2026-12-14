<!-- Generated from ldl/requirements/framework/extend-step.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-fw-extend walks a need to a valid, installable extension · F-026

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `408a744b757a4c165a8e6e49e0e8cb9e1eee67e6fbff520b0708e8846152259d`

## Feature

<a id="ldl:F-026:feature:F-026"></a>

### F-026

**Output path**  framework/extend-step.feature

**Tags**  @agent · @framework · @T-01 · @T-02 · @T-11 · @T-12

**Description**  The step reads what is installed before adding, fits the kind to the need, refuses what would<br>change core by name, writes the feature file before the skill, declares requirements in the<br>extension's own id range, validates before installing, and stages rather than commits. The<br>kinds of extension and their shapes are specified in extensibility.feature; this file<br>specifies how the step behaves.

**Background**

- Given a project bootstrapped with "aa init"
- And a need the installed skills do not cover

## Scenarios

<a id="ldl:F-026:scenario:F-026-01"></a>

### F-026-01 · What exists is read before anything is added

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-01

- When "/aa-fw-extend" runs
- Then it reads the installed extensions at every scope and the organisation config repository if one is set
- And where an existing pack covers the same technology or process it offers to add to that pack

<a id="ldl:F-026:scenario:F-026-02"></a>

### F-026-02 · The kind is fitted to the need and confirmed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-02

- When "/aa-fw-extend" chooses the kind
- Then it explains in one sentence why that kind fits
- And it confirms the choice with the user before scaffolding

<a id="ldl:F-026:scenario:F-026-03"></a>

### F-026-03 · A change to core is refused by name

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-03

- Given the need would redefine a core skill, step, tenet, or opinion
- When "/aa-fw-extend" assesses it
- Then it names the exact core item it would change
- And it offers the nearest allowed alternative

<a id="ldl:F-026:scenario:F-026-04"></a>

### F-026-04 · The feature file comes before the skill

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-04

- When "/aa-fw-extend" scaffolds the extension
- Then scenarios describing its behaviour exist in its features folder, tagged with the framework ids they realise
- And no skill text is written before them

<a id="ldl:F-026:scenario:F-026-05"></a>

### F-026-05 · Requirements are declared in the extension's own range

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-05

- When "/aa-fw-extend" scaffolds the extension
- Then every capability its guidance depends on is a requirement with an id in the extension's own numbered range
- And the manifest names the range

<a id="ldl:F-026:scenario:F-026-06"></a>

### F-026-06 · Validation runs before installation and is quoted

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-06

- When "/aa-fw-extend" finishes scaffolding
- Then it checks the structure, the manifest, the requirement ids, and the feature files
- And it checks that nothing in core changed and that no core-level guidance names a tool
- And every problem is reported with the file that has it
- And the extension is installed at the chosen scope only when validation passes, with the validator output quoted

<a id="ldl:F-026:scenario:F-026-07"></a>

### F-026-07 · The extension is staged, not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-07

- When "/aa-fw-extend" finishes
- Then the extension's files are staged as one change set with a Conventional Commit message
- And no commit is made unless the user asked for it
- And the ticket, when one was given, records what was produced and where

<a id="ldl:F-026:scenario:F-026-08"></a>

### F-026-08 · Without a ticket the step still runs

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extend-step.md#F-026-08

- Given no ticket was given
- When "/aa-fw-extend" runs
- Then it produces the extension locally
- And it says that no ticket was updated
