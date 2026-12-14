<!-- Generated from ldl/requirements/framework/extensibility.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-fw-extend helps the user create extensions to the framework · F-027

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `2fd3c8a030888a258b0cdb45da1b6135b96511dae1e7b7145412377c2186ab96`

## Feature

<a id="ldl:F-027:feature:F-027"></a>

### F-027

**Output path**  framework/extensibility.feature

**Tags**  @framework · @agent · @T-02 · @T-01

**Description**  The core roughs in the framework and expects others to supply the specifics (T-02). /aa-fw-extend<br>is the skill that makes supplying them easy: it walks the user from "I need the framework to<br>know about X" to a valid, installable extension that follows the tenets, declares its<br>requirements, and carries its own feature files.

**Background**

- Given the skills and commands are installed in the agent

## Scenarios

<a id="ldl:F-027:scenario:F-027-01"></a>

### F-027-01 · Choose the kind of extension

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-01

- When I run "/aa-fw-extend"
- Then it asks what the extension is for
- And it offers the kinds: a tech-stack pack, a tool pack, a process pack, a project skill, a target adapter, added guidance, and an added requirement
- And it explains which kind fits the need before scaffolding anything

<a id="ldl:F-027:scenario:F-027-02"></a>

### F-027-02 · Scaffold a tech-stack pack

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-02

- Given I choose a tech-stack pack for a technology
- When "/aa-fw-extend" scaffolds it
- Then a plugin folder exists with a manifest naming the technology it covers
- And it contains stack-specific guidance for implement, generate-tests, setup-pipeline, and the other steps it extends
- And it may name the tools of that stack, because that is what a plugin is for
- And it declares the requirements those tools imply

<a id="ldl:F-027:scenario:F-027-03"></a>

### F-027-03 · Scaffold a tool pack

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-03

- Given I choose a tool pack for a tool the life cycle uses, such as a formatter, a load-testing tool, or a pipeline system
- When "/aa-fw-extend" scaffolds it
- Then a plugin folder exists with a manifest of kind tool
- And each skill names the core step or process it serves, or the core requirement it satisfies
- And it may name the tool and carry opinions on how to use it, per language where that matters
- And a pipeline pack covers pipeline definitions and runs, never the tickets, merge requests, or wiki of the same system (T-05)

<a id="ldl:F-027:scenario:F-027-04"></a>

### F-027-04 · Refuse a skill that does not attach to the life cycle

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-04

- Given I ask for a plugin skill that serves no step, process, or requirement, such as code generation, script generation, organisation-wide practice, or media generation
- When "/aa-fw-extend" fits the kind
- Then it says the skill is an ordinary agent skill, not a plugin
- And it offers to leave it as a user or project skill outside the framework

<a id="ldl:F-027:scenario:F-027-05"></a>

### F-027-05 · Scaffold a process pack

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-05

- Given I choose a process pack for an extra step or gate
- When "/aa-fw-extend" scaffolds it
- Then a plugin folder exists with a manifest naming the process it adds to
- And each added step has a skill, a command, and named artifacts
- And the added process is described, not enforced

<a id="ldl:F-027:scenario:F-027-06"></a>

### F-027-06 · Scaffold a project skill

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-06

- Given I choose a project skill for something specific to this repository
- When "/aa-fw-extend" scaffolds it
- Then a skill folder exists in the project's own skills location
- And it is installed at project scope only
- And "/aa-fw-health" reports it as covering the technology or concern it names

<a id="ldl:F-027:scenario:F-027-07"></a>

### F-027-07 · Scaffold a target adapter

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-07

- Given I choose a target adapter for an agent the framework does not yet support
- When "/aa-fw-extend" scaffolds it
- Then a target folder exists with templates for where skills and commands are installed
- And it declares whether the target supports commands and hooks
- And the skills themselves are not copied or changed

<a id="ldl:F-027:scenario:F-027-08"></a>

### F-027-08 · An extension declares its requirements

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-08

- When "/aa-fw-extend" scaffolds any extension
- Then every capability the extension depends on is declared as a requirement in its own numbered range
- And "/aa-fw-health" aggregates those requirements once the extension is installed

<a id="ldl:F-027:scenario:F-027-09"></a>

### F-027-09 · An extension carries its own feature files

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-09

- When "/aa-fw-extend" scaffolds any extension
- Then the extension has a features folder
- And its behaviour is captured as scenarios before its skills are written
- And the scenarios are tagged with the framework IDs they realise

<a id="ldl:F-027:scenario:F-027-10"></a>

### F-027-10 · An extension cannot change core

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-10

- Given an extension that redefines a core skill, step, tenet, or opinion
- When "/aa-fw-extend" validates it
- Then the extension is refused
- And the reason names what it tried to change
- And it suggests adding guidance or a new step instead

<a id="ldl:F-027:scenario:F-027-11"></a>

### F-027-11 · Core extensions stay tool-neutral

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-11

- Given an extension that adds guidance to core steps rather than to a tech-stack pack
- And that guidance names a tool
- When "/aa-fw-extend" validates it
- Then it reports the tenet T-01 violation
- And it suggests moving the guidance into a tech-stack pack

<a id="ldl:F-027:scenario:F-027-12"></a>

### F-027-12 · Validate before installing

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-12

- When "/aa-fw-extend" finishes scaffolding
- Then it validates the extension's structure, requirements, and feature files
- And it reports every problem with the file that has it
- And it installs the extension at the chosen scope only when validation passes

<a id="ldl:F-027:scenario:F-027-13"></a>

### F-027-13 · Share an extension with a team or organisation

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-13

- Given a valid extension
- And an organisation config repository is set
- When I ask "/aa-fw-extend" to share it
- Then it adds the extension to the config repository
- And "aa setup" on other machines picks it up at team or enterprise scope

<a id="ldl:F-027:scenario:F-027-14"></a>

### F-027-14 · Extend an existing extension

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/extensibility.md#F-027-14

- Given a tech-stack pack is installed
- When I run "/aa-fw-extend" and choose to add to it
- Then it adds the new guidance, step, or requirement to that pack
- And it updates the pack's feature files to match
- And it does not create a second pack for the same technology
