<!-- Generated from ldl/requirements/development/setup-environment.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# /aa-dev-setup-environment makes a fresh clone buildable and testable · F-015

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `9a9ef109972793bb7ce873442bed39a6c1a764ffb5c27951db6a0d664349f489`

## Feature

<a id="ldl:F-015:feature:F-015"></a>

### F-015

**Output path**  development/setup-environment.feature

**Tags**  @agent · @development · @O-05 · @O-06 · @O-07 · @O-11 · @O-12 · @O-16 · @O-21 · @O-25

**Description**  Fill in the root scripts, configure the tools the stack needs, split the configuration, define<br>the end-to-end environment, and record anything a new developer must do by hand. Proven on a<br>clean clone.

**Background**

- Given a project bootstrapped with "aa init"
- And a technology stack document and the stub root scripts

## Scenarios

<a id="ldl:F-015:scenario:F-015-01"></a>

### F-015-01 · The root scripts are filled in and proven on a clean clone

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-01

- When "/aa-dev-setup-environment" runs
- Then initialize, build, test, and pack each run to completion on a fresh clone
- And build accepts a lint switch and test accepts a tier
- And the output of the clean-clone run is quoted

<a id="ldl:F-015:scenario:F-015-02"></a>

### F-015-02 · Existing equivalents are mapped, not duplicated

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-02

- Given the repository already keeps its documents in a folder with another name
- When "/aa-dev-setup-environment" runs
- Then the project config maps that folder as the documents folder
- And no second documents folder is created

<a id="ldl:F-015:scenario:F-015-03"></a>

### F-015-03 · Tools are configured, never chosen for the project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-03

- Given a language in the stack has no formatter configured
- When "/aa-dev-setup-environment" reaches it
- Then it lists what is available in the project's scope or as a plugin
- And the user chooses
- And a language with no known static analyser is recorded in the development environment configuration

<a id="ldl:F-015:scenario:F-015-04"></a>

### F-015-04 · The conventions start from a published baseline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-04

- Given a language in the stack has no static analyser rule set
- When "/aa-dev-setup-environment" reaches it
- Then it offers a published best-practice rule set matching the language, the framework version, and the kind of application
- And it offers a short list of other widely used rule sets with what distinguishes each
- And it offers to build a rule set from scratch by asking the user's preferences
- And the user chooses

<a id="ldl:F-015:scenario:F-015-05"></a>

### F-015-05 · The chosen rule set is tailored and recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-05

- Given the user has chosen a baseline rule set
- When "/aa-dev-setup-environment" configures it
- Then the rule set is committed to the repository and the analyser runs from the root build's lint switch
- And each rule the user changes from the baseline is changed in the rule set file, not suppressed in code
- And a decision record names the baseline, its version, and every departure with the reason

<a id="ldl:F-015:scenario:F-015-06"></a>

### F-015-06 · An existing codebase adopts a rule set without a big-bang change

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-06

- Given the chosen rule set reports findings in code the change did not touch
- When "/aa-dev-setup-environment" configures it
- Then the existing findings are recorded as a baseline the analyser accepts, or raised as tickets
- And new and changed code is held to the full rule set

<a id="ldl:F-015:scenario:F-015-07"></a>

### F-015-07 · Configuration is split by what varies

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-07

- When "/aa-dev-setup-environment" writes the configuration
- Then one environment template per environment holds the settings that differ, with placeholders for secrets
- And the application configuration holds the functional settings once
- And the development environment configuration says where each secret comes from

<a id="ldl:F-015:scenario:F-015-08"></a>

### F-015-08 · The end-to-end environment is code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-08

- Given the stack can run in containers
- When "/aa-dev-setup-environment" runs
- Then container definitions for the system and its dependencies are committed
- And test with the e2e tier starts them

<a id="ldl:F-015:scenario:F-015-09"></a>

### F-015-09 · A manual step is a bug until proven otherwise

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/development/setup-environment.md#F-015-09

- Given a setup step could not be automated
- When "/aa-dev-setup-environment" documents it
- Then the development environment configuration records the step and the reason it is manual

## Relationships

<a id="ldl:F-015:relationship:O-05-F-015-01"></a>

### O-05-F-015-01

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-06-F-015-01"></a>

### O-06-F-015-01

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-07-F-015-01"></a>

### O-07-F-015-01

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-11-F-015-01"></a>

### O-11-F-015-01

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-12-F-015-01"></a>

### O-12-F-015-01

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-16-F-015-01"></a>

### O-16-F-015-01

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-21-F-015-01"></a>

### O-21-F-015-01

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-25-F-015-01"></a>

### O-25-F-015-01

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-01](#ldl:F-015:scenario:F-015-01)

<a id="ldl:F-015:relationship:O-05-F-015-02"></a>

### O-05-F-015-02

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-06-F-015-02"></a>

### O-06-F-015-02

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-07-F-015-02"></a>

### O-07-F-015-02

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-11-F-015-02"></a>

### O-11-F-015-02

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-12-F-015-02"></a>

### O-12-F-015-02

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-16-F-015-02"></a>

### O-16-F-015-02

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-21-F-015-02"></a>

### O-21-F-015-02

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-25-F-015-02"></a>

### O-25-F-015-02

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-02](#ldl:F-015:scenario:F-015-02)

<a id="ldl:F-015:relationship:O-05-F-015-03"></a>

### O-05-F-015-03

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-06-F-015-03"></a>

### O-06-F-015-03

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-07-F-015-03"></a>

### O-07-F-015-03

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-11-F-015-03"></a>

### O-11-F-015-03

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-12-F-015-03"></a>

### O-12-F-015-03

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-16-F-015-03"></a>

### O-16-F-015-03

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-21-F-015-03"></a>

### O-21-F-015-03

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-25-F-015-03"></a>

### O-25-F-015-03

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-03](#ldl:F-015:scenario:F-015-03)

<a id="ldl:F-015:relationship:O-05-F-015-04"></a>

### O-05-F-015-04

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-06-F-015-04"></a>

### O-06-F-015-04

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-07-F-015-04"></a>

### O-07-F-015-04

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-11-F-015-04"></a>

### O-11-F-015-04

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-12-F-015-04"></a>

### O-12-F-015-04

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-16-F-015-04"></a>

### O-16-F-015-04

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-21-F-015-04"></a>

### O-21-F-015-04

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-25-F-015-04"></a>

### O-25-F-015-04

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-04](#ldl:F-015:scenario:F-015-04)

<a id="ldl:F-015:relationship:O-05-F-015-05"></a>

### O-05-F-015-05

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-06-F-015-05"></a>

### O-06-F-015-05

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-07-F-015-05"></a>

### O-07-F-015-05

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-11-F-015-05"></a>

### O-11-F-015-05

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-12-F-015-05"></a>

### O-12-F-015-05

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-16-F-015-05"></a>

### O-16-F-015-05

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-21-F-015-05"></a>

### O-21-F-015-05

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-25-F-015-05"></a>

### O-25-F-015-05

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-05](#ldl:F-015:scenario:F-015-05)

<a id="ldl:F-015:relationship:O-05-F-015-06"></a>

### O-05-F-015-06

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-06-F-015-06"></a>

### O-06-F-015-06

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-07-F-015-06"></a>

### O-07-F-015-06

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-11-F-015-06"></a>

### O-11-F-015-06

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-12-F-015-06"></a>

### O-12-F-015-06

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-16-F-015-06"></a>

### O-16-F-015-06

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-21-F-015-06"></a>

### O-21-F-015-06

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-25-F-015-06"></a>

### O-25-F-015-06

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-06](#ldl:F-015:scenario:F-015-06)

<a id="ldl:F-015:relationship:O-05-F-015-07"></a>

### O-05-F-015-07

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-06-F-015-07"></a>

### O-06-F-015-07

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-07-F-015-07"></a>

### O-07-F-015-07

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-11-F-015-07"></a>

### O-11-F-015-07

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-12-F-015-07"></a>

### O-12-F-015-07

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-16-F-015-07"></a>

### O-16-F-015-07

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-21-F-015-07"></a>

### O-21-F-015-07

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-25-F-015-07"></a>

### O-25-F-015-07

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-07](#ldl:F-015:scenario:F-015-07)

<a id="ldl:F-015:relationship:O-05-F-015-08"></a>

### O-05-F-015-08

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-06-F-015-08"></a>

### O-06-F-015-08

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-07-F-015-08"></a>

### O-07-F-015-08

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-11-F-015-08"></a>

### O-11-F-015-08

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-12-F-015-08"></a>

### O-12-F-015-08

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-16-F-015-08"></a>

### O-16-F-015-08

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-21-F-015-08"></a>

### O-21-F-015-08

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-25-F-015-08"></a>

### O-25-F-015-08

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-08](#ldl:F-015:scenario:F-015-08)

<a id="ldl:F-015:relationship:O-05-F-015-09"></a>

### O-05-F-015-09

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-06-F-015-09"></a>

### O-06-F-015-09

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-07-F-015-09"></a>

### O-07-F-015-09

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-11-F-015-09"></a>

### O-11-F-015-09

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-12-F-015-09"></a>

### O-12-F-015-09

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-16-F-015-09"></a>

### O-16-F-015-09

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-21-F-015-09"></a>

### O-21-F-015-09

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)

<a id="ldl:F-015:relationship:O-25-F-015-09"></a>

### O-25-F-015-09

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-015#scenario/F-015-09](#ldl:F-015:scenario:F-015-09)
