<!-- Generated from ldl/requirements/cli/uninstall.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# aa uninstall removes the framework from the harnesses the user picks · F-083

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `558014a9fcb15d8cf95c8806c7c4b1ec7b6902b195611b0f77aeabc29ce7b2e9`

## Feature

<a id="ldl:F-083:feature:F-083"></a>

### F-083

**Output path**  cli/uninstall.feature

**Tags**  @cli · @T-03

**Description**  The reverse of aa setup and aa init. It removes only what the framework installed: the aa-<br>skills, the shared guidance sets, the aa- commands, and the AA-SDLC block in an instruction<br>file. Anything else in those folders and files is the user's and is left alone. Harnesses that<br>are not picked keep working, even where they shared a folder with one that was removed.

**Background**

- Given "aa setup" has been run on this machine

## Scenarios

<a id="ldl:F-083:scenario:F-083-01"></a>

### F-083-01 · Remove the framework from one harness

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-01

- Given Claude Code and Codex are installed and set up
- When I run "aa uninstall -targets codex"
- Then the shared agents skills folder no longer holds any aa- skill
- And Claude Code still has every skill and command
- And the user config records only claude-code

<a id="ldl:F-083:scenario:F-083-02"></a>

### F-083-02 · A harness that shared a folder keeps its skills

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-02

- Given Claude Code and Cursor are installed and set up
- When I run "aa uninstall -targets claude-code"
- Then Cursor's skills are reinstalled in a folder it reads
- And the Claude Code skills and commands are gone

<a id="ldl:F-083:scenario:F-083-03"></a>

### F-083-03 · Remove the framework from every harness

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-03

- Given Claude Code and Codex are installed and set up
- When I run "aa uninstall -all"
- Then no aa- skill, guidance set, or command remains in any harness folder at user scope
- And the user config records no targets

<a id="ldl:F-083:scenario:F-083-04"></a>

### F-083-04 · Only the framework's files are removed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-04

- Given a skill of the user's own sits beside the aa- skills
- When I run "aa uninstall -all"
- Then the user's own skill is still there

<a id="ldl:F-083:scenario:F-083-05"></a>

### F-083-05 · Pick from a checklist

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-05

- Given Claude Code and Codex are installed and set up
- When I run "aa uninstall" interactively and tick Codex
- Then only Codex's framework files are removed

<a id="ldl:F-083:scenario:F-083-06"></a>

### F-083-06 · Nothing is removed without a choice

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-06

- When I run "aa uninstall" with no targets named, no -all, and no terminal
- Then it removes nothing
- And it says to name the harnesses with -targets or use -all

<a id="ldl:F-083:scenario:F-083-07"></a>

### F-083-07 · Remove the framework from a repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/uninstall.md#F-083-07

- Given I am in a repository initialised with "aa init"
- When I run "aa uninstall -all -scope project"
- Then no aa- skill or command remains in the repository
- And the AA-SDLC block is gone from its instruction files
- And the rest of each instruction file is left as it was
