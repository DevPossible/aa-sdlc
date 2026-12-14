<!-- Generated from ldl/requirements/agent/init.requirements.ton by scripts/Sync-Ldl.ps1 -->

# /aa-fw-init bootstraps what needs judgement · F-002

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `5b786cd21c8e0af554dc42e452e8f7fb5c91d72c0fcad26a56a2460a75dc8b7a`

## Feature

<a id="ldl:F-002:feature:F-002"></a>

### F-002

**Output path**  agent/init.feature

**Tags**  @agent · @T-06 · @T-11

**Description**  aa init on the CLI lays down files. /aa-fw-init in the agent works through the unmet<br>requirements that need a decision, with the user's consent, and reports the rest.

**Background**

- Given the skills and commands are installed in the agent
- And I am in a repository initialised with "aa init"

## Scenarios

<a id="ldl:F-002:scenario:F-002-01"></a>

### F-002-01 · Start from health

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-01

- When I run "/aa-fw-init"
- Then it runs "/aa-fw-health" first
- And it works only on requirements reported as unmet

<a id="ldl:F-002:scenario:F-002-02"></a>

### F-002-02 · Fix what it can, with consent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-02

- Given an unmet requirement has a remedy the agent can perform
- When I run "/aa-fw-init"
- Then it proposes the remedy
- And it performs it only after the user agrees

<a id="ldl:F-002:scenario:F-002-03"></a>

### F-002-03 · A language with no formatter

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-03

- Given the project has a language with no formatter
- When I run "/aa-fw-init"
- Then it names the language
- And it offers the options available in the project's scope, without naming a tool itself
- And it lets the user choose

<a id="ldl:F-002:scenario:F-002-04"></a>

### F-002-04 · A technology with no skill in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-04

- Given the project's stack has a technology with no skill in scope
- When I run "/aa-fw-init"
- Then it names the technology
- And it lists the tech-stack plugins that would cover it
- And it lets the user choose

<a id="ldl:F-002:scenario:F-002-05"></a>

### F-002-05 · Report what it cannot fix

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-05

- Given an unmet requirement that needs the user to act outside the agent
- When I run "/aa-fw-init"
- Then it lists the requirement and the remedy
- And it does not attempt the remedy itself

<a id="ldl:F-002:scenario:F-002-06"></a>

### F-002-06 · Finish with health

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-06

- When "/aa-fw-init" completes
- Then it runs "/aa-fw-health" again
- And it reports what changed and what remains

<a id="ldl:F-002:scenario:F-002-07"></a>

### F-002-07 · Ask for the ticket project and knowledge base

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-07

**Tags**  @O-09 · @O-04 · @R-22 · @R-03 · @T-05

- Given the project config names no ticket project
- When I run "/aa-fw-init"
- Then it asks which ticket project this repository belongs to and where its knowledge base is
- And it accepts a name, a key, or a URL

<a id="ldl:F-002:scenario:F-002-08"></a>

### F-002-08 · A connector for the named system is in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-08

**Tags**  @T-05

- Given the user answers with a system and a project URL
- And the agent has a skill, MCP server, or CLI for that system that is authorised
- When "/aa-fw-init" continues
- Then it confirms through the connector that the project exists
- And it records the project key and URL in the project config
- And it does not name any system the user did not name

<a id="ldl:F-002:scenario:F-002-09"></a>

### F-002-09 · A connector is present but not authorised for the site

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-09

**Tags**  @T-05 · @T-10

- Given the user answers with a system and a project URL
- And the agent has a connector for that system that is not authorised for that site
- When "/aa-fw-init" continues
- Then it says the connector was found and is not authorised for the site
- And it records the mapping in the project config anyway
- And it says health will report R-02 or R-03 unmet until the connector is authorised

<a id="ldl:F-002:scenario:F-002-10"></a>

### F-002-10 · No connector for the named system is in scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-10

**Tags**  @T-05 · @T-10

- Given the user answers with a system and a project URL
- And the agent has nothing in scope for that system
- When "/aa-fw-init" continues
- Then it says nothing in scope reaches that system
- And it records the mapping in the project config anyway
- And the remedy is for the user to install or authorise a connector

<a id="ldl:F-002:scenario:F-002-11"></a>

### F-002-11 · The ticket project is checked as soon as it is confirmed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-11

**Tags**  @O-26 · @R-41 · @R-43 · @T-10

- Given the user has named a ticket project and a connector reaches it
- When "/aa-fw-init" continues
- Then before anything else it reads the project's issue types, workflow, and board
- And it reports every gap R-41 and R-43 find, with the steps that would stumble on each
- And no discipline step is recommended until the gaps are fixed or the user accepts them

<a id="ldl:F-002:scenario:F-002-12"></a>

### F-002-12 · Configure the ticket project with consent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-12

**Tags**  @O-26 · @R-43 · @T-06

- Given the ticket project's workflow is missing states, moves, or parent links the life cycle needs
- When "/aa-fw-init" proposes the changes, one line each, and the user agrees
- Then it makes them through the connector where the user may administer the project
- And it records the mapping in the project config
- And it runs the R-41 and R-43 probes again and reports the result

<a id="ldl:F-002:scenario:F-002-13"></a>

### F-002-13 · A ticket project this user cannot configure

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-13

**Tags**  @O-26 · @R-43 · @T-10

- Given the ticket project needs changes the user is not allowed to make
- When "/aa-fw-init" continues
- Then it lists each change for the project's administrator, in the ticket system's words
- And it records the mapping it could make and says health will report R-43 unmet until then

<a id="ldl:F-002:scenario:F-002-14"></a>

### F-002-14 · A ticket project created during init is configured before it is used

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-14

**Tags**  @O-26 · @R-43

- Given the user asks "/aa-fw-init" to create the ticket project
- When it creates the project with consent
- Then it gives the project the states, moves, kinds, parent links, and board places the life cycle needs
- And it probes R-41 and R-43 before reporting the project ready

<a id="ldl:F-002:scenario:F-002-15"></a>

### F-002-15 · Survey the user when the stack cannot be inferred

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-15

**Tags**  @O-21 · @R-44 · @T-01 · @T-06

- Given the repository has no code, or code that does not settle the stack
- When "/aa-fw-init" reaches the tools
- Then it asks what is being built, in which languages and frameworks at which versions, for which platforms, deployed where, and built by which pipeline
- And it asks nothing the repository already answers

<a id="ldl:F-002:scenario:F-002-16"></a>

### F-002-16 · Choose, record, and install the tools

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-16

**Tags**  @O-21 · @R-44 · @R-45 · @T-01 · @T-06

- Given the stack is known
- When "/aa-fw-init" works through each category the framework and the stack prescribe
- Then for each it proposes the tools in scope or from a tech-stack plugin, and the user chooses
- And it records each choice in the project config with its category, minimum version, check command, and install command per platform
- And it adds each install to the root initialize script, so a fresh clone gets the same tools
- And it installs what is missing on this machine, with consent, and checks each again

<a id="ldl:F-002:scenario:F-002-17"></a>

### F-002-17 · Install or connect the ticket and knowledge connectors

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-17

**Tags**  @O-03 · @O-04 · @R-02 · @R-03 · @T-05 · @T-06

- Given no connector in scope reaches the ticket system or knowledge base the user named
- When "/aa-fw-init" continues
- Then it offers the connectors available for that system, a server the agent can load or a command line tool, and the user chooses
- And with consent it installs and configures the chosen one for this harness
- And it tells the user exactly what to do to authorise it, then probes R-02 or R-03 again

<a id="ldl:F-002:scenario:F-002-18"></a>

### F-002-18 · Draft the doctrines from an existing project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-18

**Tags**  @O-28 · @R-48 · @G-58 · @T-06

- Given the repository already has code, documents, or decision records, or the ticket project already has tickets
- And the product has no doctrines page
- When "/aa-fw-init" continues once the knowledge base is known
- Then it reads them and proposes a mission, who the product is for, candidate doctrines, and non-goals
- And each proposal names the evidence it was drawn from
- And it writes the doctrines page with only what the user confirms or edits, numbered from D-01

<a id="ldl:F-002:scenario:F-002-19"></a>

### F-002-19 · Ask for the doctrines in a blank project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-19

**Tags**  @O-28 · @R-48 · @T-06

- Given a blank repository and an empty ticket project
- When "/aa-fw-init" continues once the knowledge base is known
- Then it asks the user for the product's mission, who it is for, its doctrines, and its non-goals
- And it writes the doctrines page with the answers the user confirms

<a id="ldl:F-002:scenario:F-002-20"></a>

### F-002-20 · A user not ready to write doctrines

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/agent/init.md#F-002-20

**Tags**  @O-28 · @R-48 · @T-03

- Given the user declines to write the doctrines now
- When "/aa-fw-init" finishes
- Then no doctrines page is written
- And R-48 is listed as unmet with its remedy

## Relationships

<a id="ldl:F-002:relationship:O-09-F-002-07"></a>

### O-09-F-002-07

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-002#scenario/F-002-07](#ldl:F-002:scenario:F-002-07)

<a id="ldl:F-002:relationship:O-04-F-002-07"></a>

### O-04-F-002-07

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-002#scenario/F-002-07](#ldl:F-002:scenario:F-002-07)

<a id="ldl:F-002:relationship:O-26-F-002-11"></a>

### O-26-F-002-11

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-002#scenario/F-002-11](#ldl:F-002:scenario:F-002-11)

<a id="ldl:F-002:relationship:O-26-F-002-12"></a>

### O-26-F-002-12

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-002#scenario/F-002-12](#ldl:F-002:scenario:F-002-12)

<a id="ldl:F-002:relationship:O-26-F-002-13"></a>

### O-26-F-002-13

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-002#scenario/F-002-13](#ldl:F-002:scenario:F-002-13)

<a id="ldl:F-002:relationship:O-26-F-002-14"></a>

### O-26-F-002-14

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-002#scenario/F-002-14](#ldl:F-002:scenario:F-002-14)

<a id="ldl:F-002:relationship:O-21-F-002-15"></a>

### O-21-F-002-15

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-002#scenario/F-002-15](#ldl:F-002:scenario:F-002-15)

<a id="ldl:F-002:relationship:O-21-F-002-16"></a>

### O-21-F-002-16

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-002#scenario/F-002-16](#ldl:F-002:scenario:F-002-16)

<a id="ldl:F-002:relationship:O-03-F-002-17"></a>

### O-03-F-002-17

aa-sdlc/framework@1.0.0#policy/O-03 → governs → [F-002#scenario/F-002-17](#ldl:F-002:scenario:F-002-17)

<a id="ldl:F-002:relationship:O-04-F-002-17"></a>

### O-04-F-002-17

aa-sdlc/framework@1.0.0#policy/O-04 → governs → [F-002#scenario/F-002-17](#ldl:F-002:scenario:F-002-17)

<a id="ldl:F-002:relationship:O-28-F-002-18"></a>

### O-28-F-002-18

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-002#scenario/F-002-18](#ldl:F-002:scenario:F-002-18)

<a id="ldl:F-002:relationship:O-28-F-002-19"></a>

### O-28-F-002-19

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-002#scenario/F-002-19](#ldl:F-002:scenario:F-002-19)

<a id="ldl:F-002:relationship:O-28-F-002-20"></a>

### O-28-F-002-20

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-002#scenario/F-002-20](#ldl:F-002:scenario:F-002-20)
