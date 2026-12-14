<!-- Generated from ldl/requirements/cli/update.requirements.ton by scripts/Sync-Ldl.ps1 -->

# aa update brings the install up to the package version · F-009

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `b488c56acbb5eafb90644cc7ad0ae37c431e89053550f74d06b71a2df2b59a50`

## Feature

<a id="ldl:F-009:feature:F-009"></a>

### F-009

**Output path**  cli/update.feature

**Tags**  @cli

**Description**  Everything setup and init installed is updated together, so the CLI and the skills it<br>installed never drift apart.

**Background**

- Given "aa setup" has been run on this machine

## Scenarios

<a id="ldl:F-009:scenario:F-009-01"></a>

### F-009-01 · Update user scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/update.md#F-009-01

- Given a newer aa-sdlc package is installed globally
- When I run "aa update"
- Then the skills and commands at user scope match the package version
- And the user config records the new version

<a id="ldl:F-009:scenario:F-009-02"></a>

### F-009-02 · Update project scope from inside a repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/update.md#F-009-02

- Given I am in a repository initialised with "aa init"
- When I run "aa update"
- Then the project-scope skills and commands match the package version
- And project config, documents, and feature files are left as they are

<a id="ldl:F-009:scenario:F-009-03"></a>

### F-009-03 · Report what changed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/update.md#F-009-03

- When "aa update" completes
- Then it names each root folder it installs into at each scope, such as USER .claude, with its number of files
- And it counts the files added, changed, and removed in each, without listing them one by one

<a id="ldl:F-009:scenario:F-009-04"></a>

### F-009-04 · Update the plugins installed at each scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/update.md#F-009-04

- Given a plugin is installed at a scope
- When I run "aa update"
- Then the plugin is reinstalled from the source the config records for it
- And the plugin's files are not reported as stale core files

<a id="ldl:F-009:scenario:F-009-05"></a>

### F-009-05 · A repository keeps its own harnesses

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/update.md#F-009-05

- Given the project config names no targets
- And "aa setup" installed into more harnesses on this machine than the repository has folders for
- When I run "aa update" inside the repository
- Then project scope is refreshed only for the harnesses the repository already has folders for
