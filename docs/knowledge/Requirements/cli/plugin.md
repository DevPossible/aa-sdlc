<!-- Generated from ldl/requirements/cli/plugin.requirements.ton by scripts/Sync-Ldl.ps1 -->

# aa plugin manages plugins at a scope · F-007

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `5d56aa63e7ef5f310059950a648e0642b4e485514a4ee9ef57815dbac1de7b72`

## Feature

<a id="ldl:F-007:feature:F-007"></a>

### F-007

**Output path**  cli/plugin.feature

**Tags**  @cli · @T-02

**Description**  Plugins supply the specifics the core deliberately leaves out: tech-stack packs, tool packs,<br>and process packs. They add skills, steps, guidance, and requirements without changing core,<br>and every skill in a plugin attaches to the life cycle: it names the core step or process it<br>serves, or the core requirement it satisfies. A skill that attaches to nothing is an ordinary<br>agent skill, not a plugin.

**Background**

- Given "aa setup" has been run on this machine

## Scenarios

<a id="ldl:F-007:scenario:F-007-01"></a>

### F-007-01 · Install a plugin at project scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-01

- Given I am in a repository initialised with "aa init"
- When I run "aa plugin install &lt;plugin&gt;"
- Then the plugin's skills and commands are installed at project scope
- And the project config records the plugin with its version and source

<a id="ldl:F-007:scenario:F-007-02"></a>

### F-007-02 · Install a plugin at user scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-02

- When I run "aa plugin install &lt;plugin&gt; --scope user"
- Then the plugin's skills and commands are installed at user scope
- And the user config records the plugin

<a id="ldl:F-007:scenario:F-007-03"></a>

### F-007-03 · add is another name for install

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-03

- Given I am in a repository initialised with "aa init"
- When I run "aa plugin add &lt;plugin&gt;"
- Then the plugin's skills and commands are installed at project scope

<a id="ldl:F-007:scenario:F-007-04"></a>

### F-007-04 · Update a plugin from its source

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-04

- Given a plugin is installed at a scope
- And its source now has a newer version that adds one skill and drops another
- When I run "aa plugin update &lt;plugin&gt;"
- Then the new skill is installed and the dropped skill is removed
- And the config records the newer version
- And the output names the old and new versions and what was added, changed, and removed
- And core skills are untouched

<a id="ldl:F-007:scenario:F-007-05"></a>

### F-007-05 · Update every plugin at a scope

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-05

- Given a plugin is installed at a scope
- When I run "aa plugin update"
- Then every plugin recorded at that scope is reinstalled from its source
- And a plugin already at its source's version is reported as current

<a id="ldl:F-007:scenario:F-007-06"></a>

### F-007-06 · Remove a plugin

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-06

- Given a plugin is installed at a scope
- When I run "aa plugin remove &lt;plugin&gt;"
- Then its skills and commands are removed from that scope
- And core skills are untouched

<a id="ldl:F-007:scenario:F-007-07"></a>

### F-007-07 · List plugins

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-07

- When I run "aa plugin list"
- Then it lists installed plugins by scope, with each one's version and source
- And it lists the plugins available from the organisation config repository, if one is set

<a id="ldl:F-007:scenario:F-007-08"></a>

### F-007-08 · A plugin cannot change core

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-08

- Given a plugin that redefines a core skill
- When I run "aa plugin install &lt;plugin&gt;"
- Then the plugin is refused
- And the reason names the core skill it tried to change

<a id="ldl:F-007:scenario:F-007-09"></a>

### F-007-09 · A plugin declares one of the three kinds

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-09

- Given a plugin whose kind is not tech-stack, tool, or process
- When I run "aa plugin install &lt;plugin&gt;"
- Then the plugin is refused
- And the reason names the three kinds

<a id="ldl:F-007:scenario:F-007-10"></a>

### F-007-10 · Every plugin skill attaches to the life cycle

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-10

- Given a plugin with a skill that names no core step, process, or requirement
- When I run "aa plugin install &lt;plugin&gt;"
- Then the plugin is refused
- And the reason names the skill and says to install it as an ordinary agent skill instead

<a id="ldl:F-007:scenario:F-007-11"></a>

### F-007-11 · A plugin skill attaches only to what core defines

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/cli/plugin.md#F-007-11

- Given a plugin with a skill that attaches to a step core does not define
- When I run "aa plugin install &lt;plugin&gt;"
- Then the plugin is refused
- And the reason names the unknown step
