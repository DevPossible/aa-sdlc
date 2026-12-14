<!-- Generated from ldl/requirements/cli/setup.requirements.ton by scripts/Sync-Ldl.ps1 -->

# aa setup bootstraps the machine · F-008

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d9707585e244c1302da03d15c31baf849abcf385f8bee3e9ef1fe6a85ce2666c`

## Feature

<a id="ldl:F-008:feature:F-008"></a>

### F-008

**Output path**  cli/setup.feature

**Tags**  @cli · @T-11

**Description**  The main CLI verb. Run once per machine after installing the package globally. It prepares<br>every agent target on the machine so that any repository can then be initialised with aa init.

**Background**

- Given the aa-sdlc package is installed globally

## Scenarios

<a id="ldl:F-008:scenario:F-008-01"></a>

### F-008-01 · Detect installed agent targets

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-01

- When I run "aa setup"
- Then it lists every supported agent target found on the machine
- And it installs the skills and commands for each at user scope

<a id="ldl:F-008:scenario:F-008-02"></a>

### F-008-02 · Write the user config

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-02

- When I run "aa setup"
- Then a user-scope config exists
- And it records the targets installed and the package version

<a id="ldl:F-008:scenario:F-008-03"></a>

### F-008-03 · Connect to an organisation config repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-03

- When I run "aa setup" with an organisation config repository
- Then the enterprise and team plugins and settings from that repository are layered over core
- And the user config records the repository

<a id="ldl:F-008:scenario:F-008-04"></a>

### F-008-04 · Re-running is safe

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-04

- Given "aa setup" has already been run
- When I run "aa setup" again
- Then nothing is duplicated
- And any newly installed agent targets are picked up

<a id="ldl:F-008:scenario:F-008-05"></a>

### F-008-05 · No supported target found

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-05

- Given no supported agent target is installed
- When I run "aa setup"
- Then it names the targets it supports
- And it still writes the user config

<a id="ldl:F-008:scenario:F-008-06"></a>

### F-008-06 · Tell the user what to do next

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-06

- When "aa setup" completes
- Then it tells the user to run "aa init" in a repository

<a id="ldl:F-008:scenario:F-008-07"></a>

### F-008-07 · The guidance sets are installed once beside the skills

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-07

- When I run "aa setup"
- Then the shared guidance sets are installed at user scope with no command
- And every installed skill at user scope points at the guidance sets by their user-scope path

<a id="ldl:F-008:scenario:F-008-08"></a>

### F-008-08 · Install into every harness found

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-08

- Given Claude Code, Codex, and Gemini CLI are installed on this machine
- When I run "aa setup"
- Then it lists all three as installed at user scope
- And the skills are written once to the Claude Code skills folder and once to the shared agents skills folder
- And Gemini CLI gets its commands in its own command format
- And the user config records all three targets

<a id="ldl:F-008:scenario:F-008-09"></a>

### F-008-09 · Choose the harnesses explicitly

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-09

- Given Claude Code and Codex are installed on this machine
- When I run "aa setup -targets codex"
- Then only Codex is installed
- And the user config records only codex

<a id="ldl:F-008:scenario:F-008-10"></a>

### F-008-10 · Pick from a checklist

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-10

- Given Claude Code and Codex are installed on this machine
- When I run "aa setup" interactively and untick Claude Code
- Then only Codex is installed

<a id="ldl:F-008:scenario:F-008-11"></a>

### F-008-11 · A harness that would see a skill twice is named

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-11

- Given Claude Code and Codex are installed on this machine
- And Cursor is installed on this machine
- When I run "aa setup"
- Then it names Cursor as reading the skills from more than one folder

<a id="ldl:F-008:scenario:F-008-12"></a>

### F-008-12 · A harness that cannot load skills is named, not installed into

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-12

- Given Aider is installed on this machine
- When I run "aa setup"
- Then it says Aider has no skills support and installs nothing for it

<a id="ldl:F-008:scenario:F-008-13"></a>

### F-008-13 · Discipline subagents are installed where the harness takes them

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-13

- Given Claude Code and Codex are installed on this machine
- When I run "aa setup"
- Then Claude Code gets one subagent per delivery discipline
- And nothing is written for Codex's subagents

<a id="ldl:F-008:scenario:F-008-14"></a>

### F-008-14 · Check the framework's own prerequisites

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-14

- When I run "aa setup"
- Then it checks this machine has a source control client and PowerShell 7 or newer
- And it reports each as found with its version, too old, or missing

<a id="ldl:F-008:scenario:F-008-15"></a>

### F-008-15 · Install a missing prerequisite with consent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-15

- Given PowerShell 7 is not installed on this machine
- When I run "aa setup" interactively and agree to install it
- Then it installs PowerShell with the platform's package manager and checks it again
- And where the platform has no package manager it knows, it says where to get it instead

<a id="ldl:F-008:scenario:F-008-16"></a>

### F-008-16 · Each skill is named for the command that runs it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/setup.md#F-008-16

- Given Claude Code is installed on this machine
- When I run "aa setup"
- Then every installed skill's name is its command, such as aa-fw-health
- And Claude Code gets no command files, because it runs a skill by its name
