<!-- Generated from ldl/requirements/cli/init.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# aa init bootstraps a repository · F-006

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `cff8dad8ab82fd32898a180c9bfcff790f9b4d950962970dc935b2b68d7d455d`

## Feature

<a id="ldl:F-006:feature:F-006"></a>

### F-006

**Output path**  cli/init.feature

**Tags**  @cli · @T-11 · @R-05 · @R-06 · @R-07 · @R-08 · @R-16

**Description**  Lays down what a repository needs before an agent is involved: the project config, the<br>documents folder, the features folder, and project-scope skills and commands. Then hands off<br>to the agent for the checks and fixes that need judgement.

**Background**

- Given "aa setup" has been run on this machine

## Scenarios

<a id="ldl:F-006:scenario:F-006-01"></a>

### F-006-01 · Initialise the current directory

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-01

- Given I am in a project directory
- When I run "aa init"
- Then a project config exists at the project root
- And a documents folder exists
- And a features folder exists
- And project-scope skills and commands are installed for each harness chosen for this repository

<a id="ldl:F-006:scenario:F-006-02"></a>

### F-006-02 · Initialise a directory by path

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-02

- When I run "aa init -path &lt;dir&gt;"
- Then &lt;dir&gt; is initialised exactly as the current directory would have been

<a id="ldl:F-006:scenario:F-006-03"></a>

### F-006-03 · Project not under source control

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-03

- Given the directory is not a repository
- When I run "aa init"
- Then it offers to initialise a repository
- And it proceeds only with consent

<a id="ldl:F-006:scenario:F-006-04"></a>

### F-006-04 · Layer the scopes into the project config

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-04

- Given user, team, and enterprise configs exist
- When I run "aa init"
- Then the project config is created from the merged scopes
- And project settings take precedence over team, team over enterprise

<a id="ldl:F-006:scenario:F-006-05"></a>

### F-006-05 · Set default conventions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-05

- When I run "aa init"
- Then the project config records a default pattern for referencing the anchor ticket
- And the pattern can be changed in the project config

<a id="ldl:F-006:scenario:F-006-06"></a>

### F-006-06 · Add a lint stub to the build script

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-06

**Tags**  @O-21 · @R-35

- When I run "aa init"
- Then the "build" script stub accepts a lint switch
- And the stub names what it must do: run the formatter in check mode and each configured linter
- And it says which languages were detected with no known linter, if any

<a id="ldl:F-006:scenario:F-006-07"></a>

### F-006-07 · Create the decision record sequence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-07

**Tags**  @O-18 · @R-32

- When I run "aa init"
- Then the decision record folder exists at the location the project config names
- And it holds a template with context, options, decision, and consequences
- And record 0001 records the adoption of the framework, dated today
- And the location can be changed in the project config to a knowledge base page

<a id="ldl:F-006:scenario:F-006-08"></a>

### F-006-08 · Record the commit message format

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-08

**Tags**  @O-14 · @R-28

- When I run "aa init"
- Then the project config records the Conventional Commits pattern
- And it records the default list of commit types
- And the types and scopes can be changed in the project config

<a id="ldl:F-006:scenario:F-006-09"></a>

### F-006-09 · Record the one ticket project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-09

**Tags**  @O-09 · @R-22

- When I run "aa init"
- Then it asks which ticket system project or group this repository maps to
- And the project config records exactly one
- And a second repository may record the same project

<a id="ldl:F-006:scenario:F-006-10"></a>

### F-006-10 · Re-running is safe

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-10

- Given "aa init" has already been run here
- When I run "aa init" again
- Then existing config, folders, and feature files are left as they are
- And missing pieces are added

<a id="ldl:F-006:scenario:F-006-11"></a>

### F-006-11 · Hand off to the agent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-11

- When "aa init" completes
- Then it tells the user to run "/aa-fw-health" and "/aa-fw-init" in their agent

<a id="ldl:F-006:scenario:F-006-12"></a>

### F-006-12 · Health is not a CLI verb

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-12

- When I run "aa health"
- Then the CLI explains that health is an agent command
- And it names "/aa-fw-health"

<a id="ldl:F-006:scenario:F-006-13"></a>

### F-006-13 · The guidance sets are installed beside the project skills

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-13

- Given I am in a project directory
- When I run "aa init"
- Then the shared guidance sets are installed at project scope with no command
- And every installed skill at project scope points at the guidance sets by their project-scope path

<a id="ldl:F-006:scenario:F-006-14"></a>

### F-006-14 · The project instruction file points at the framework

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-14

- Given Codex is a configured target
- When I run "aa init" and name a ticket project
- Then AGENTS.md at the repository root has an AA-SDLC block naming the ticket project and "/aa-fw-whatsnext"
- And any text already in AGENTS.md outside the block is kept

<a id="ldl:F-006:scenario:F-006-15"></a>

### F-006-15 · Re-running replaces the block, never duplicates it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-15

- Given AGENTS.md already has an AA-SDLC block
- When I run "aa init" again
- Then AGENTS.md has exactly one AA-SDLC block

<a id="ldl:F-006:scenario:F-006-16"></a>

### F-006-16 · The ticket life cycle and knowledge base sections are recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-16

- When I run "aa init"
- Then the project config maps the ticket kinds and life-cycle states, starting from the framework's own names
- And the project config maps the knowledge base sections, starting from the framework's own names

<a id="ldl:F-006:scenario:F-006-17"></a>

### F-006-17 · Ask which harnesses the repository gets

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-17

- Given Claude Code, Gemini CLI, and Qwen Code are found on this machine
- When I run "aa init" interactively
- Then it lists only the harnesses found on this machine or already in the repository as a checklist
- And it ticks only the harnesses the repository already has folders for
- And project-scope skills and commands are installed only for the harnesses I leave ticked
- And the project config records exactly those harnesses as its targets

<a id="ldl:F-006:scenario:F-006-18"></a>

### F-006-18 · The machine's harnesses are not the repository's

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-18

- Given "aa setup" recorded Claude Code, Gemini CLI, and Windsurf in the user config
- When I run "aa init" and tick only Claude Code
- Then no .gemini or .windsurf folder is created in the repository
- And the project config's targets name only Claude Code

<a id="ldl:F-006:scenario:F-006-19"></a>

### F-006-19 · Name the harnesses without being asked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-19

- When I run "aa init -targets claude-code,codex"
- Then it does not ask which harnesses to install into
- And project-scope skills and commands are installed for Claude Code and Codex only

<a id="ldl:F-006:scenario:F-006-20"></a>

### F-006-20 · Without anyone to ask, only the harnesses already in the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-20

- Given no terminal is attached and no harness is named
- When I run "aa init"
- Then project-scope skills and commands are installed only for harnesses the repository already has folders for
- And when there are none, it installs none and says how to name them with -targets

<a id="ldl:F-006:scenario:F-006-21"></a>

### F-006-21 · A repository that already records its harnesses is not asked again

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-21

- Given the project config names its targets
- When I run "aa init" again
- Then it installs for those targets without asking
- And it says to edit the project config's targets, or run "aa uninstall -scope project", to change them

<a id="ldl:F-006:scenario:F-006-22"></a>

### F-006-22 · Check the tools the project lists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-22

- Given the project config lists tools with check commands
- When I run "aa init"
- Then it runs each check and reports each tool as found with its version, too old, or missing
- And a tool with no check command is left to "/aa-fw-health" in the agent

<a id="ldl:F-006:scenario:F-006-23"></a>

### F-006-23 · Install a missing project tool only with explicit consent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-23

- Given the project config lists a missing tool with an install command for this platform
- When I run "aa init" interactively
- Then it shows the exact install command and runs it only if I agree
- And "-yes" alone never runs an install command from a project config
- And with no install command for this platform it says to run the root initialize script

<a id="ldl:F-006:scenario:F-006-24"></a>

### F-006-24 · A blank repository is surveyed in the agent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/init.md#F-006-24

- Given the repository has no code to infer a stack from
- When I run "aa init"
- Then it says "/aa-fw-init" will ask what the project is and which tools it needs

## Relationships

<a id="ldl:F-006:relationship:O-21-F-006-06"></a>

### O-21-F-006-06

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-006#scenario/F-006-06](#ldl:F-006:scenario:F-006-06)

<a id="ldl:F-006:relationship:O-18-F-006-07"></a>

### O-18-F-006-07

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-006#scenario/F-006-07](#ldl:F-006:scenario:F-006-07)

<a id="ldl:F-006:relationship:O-14-F-006-08"></a>

### O-14-F-006-08

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-006#scenario/F-006-08](#ldl:F-006:scenario:F-006-08)

<a id="ldl:F-006:relationship:O-09-F-006-09"></a>

### O-09-F-006-09

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-006#scenario/F-006-09](#ldl:F-006:scenario:F-006-09)
