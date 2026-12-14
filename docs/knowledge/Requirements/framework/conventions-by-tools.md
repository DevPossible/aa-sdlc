<!-- Generated from ldl/requirements/framework/conventions-by-tools.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Conventions are enforced by tools, not by people · F-022

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `67549b1de71152a06cd2f56d41f236020f5e570d5d042ee04f7044c52fe3cc8c`

## Feature

<a id="ldl:F-022:feature:F-022"></a>

### F-022

**Output path**  framework/conventions-by-tools.feature

**Tags**  @framework · @agent · @O-21 · @T-09 · @T-10

**Description**  Coding conventions live as formatter and linter configuration committed to the repository.<br>Formatting is automated on changed files. Linting runs from the root build and the pipeline<br>calls the same script. A formatter is required; a linter is recommended, and where none is<br>known for a language the project says so once and health warns rather than blocks.

**Background**

- Given a project bootstrapped with "aa init"
- And formatter and linter configuration committed for the project's languages

## Scenarios

<a id="ldl:F-022:scenario:F-022-01"></a>

### F-022-01 · A change is formatted and linted before it is presented

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-01

**Tags**  @G-44 · @G-01

- When "/aa-dev-implement" reaches a green build
- Then the formatter has run on the changed files and no others
- And the root build has run with the lint switch and reported no findings
- And the staged change is presented for the user to commit

<a id="ldl:F-022:scenario:F-022-02"></a>

### F-022-02 · A linter finding is fixed or justified, never ignored

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-02

**Tags**  @G-44

- Given the linter reports a finding on a changed file
- When "/aa-dev-implement" handles it
- Then the finding is fixed, or a suppression is added beside it with the reason
- And the change is not presented with the finding outstanding

<a id="ldl:F-022:scenario:F-022-03"></a>

### F-022-03 · Style is not argued in review

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-03

**Tags**  @G-44

- Given a merge request whose only stylistic issue is one the formatter would fix
- When "/aa-dev-review" reviews it
- Then no style comment is made
- And the review notes that the formatter did not run on that file, if so

<a id="ldl:F-022:scenario:F-022-04"></a>

### F-022-04 · The pipeline and the developer run the same lint

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-04

**Tags**  @G-44

- When "/aa-ops-setup-pipeline" writes the lint stage
- Then the stage calls the root build with the lint switch
- And a lint failure in the pipeline can be reproduced locally with the same command

<a id="ldl:F-022:scenario:F-022-05"></a>

### F-022-05 · A language with no known linter is recorded, not blocked

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-05

**Tags**  @G-44

- Given the project uses a language for which no linter is known
- When "/aa-dev-setup-environment" configures the tools
- Then the development environment configuration records that no linter is known for that language
- And the formatter is still configured for it
- And "/aa-fw-health" warns for R-12 and nothing blocks

<a id="ldl:F-022:scenario:F-022-06"></a>

### F-022-06 · Conventions never live only in a document

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-06

- Given a style rule that can be expressed as formatter or linter configuration
- When it is proposed as a paragraph in a document
- Then it is added to the configuration instead
- And the document, if any, points to the configuration

<a id="ldl:F-022:scenario:F-022-07"></a>

### F-022-07 · Enforced by a hook where the target allows

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-07

- Given the target supports hooks
- When "aa setup" installs the framework
- Then a pre-commit hook runs the formatter on changed files and the linter
- And a failure is reported with its output, never bypassed

<a id="ldl:F-022:scenario:F-022-08"></a>

### F-022-08 · Health reports a project with no root way to lint

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/framework/conventions-by-tools.md#F-022-08

**Tags**  @R-35

- Given neither a lint switch on the build script nor a root lint script exists
- When "/aa-fw-health" runs
- Then R-35 is reported as unmet
- And the remedy names "aa init"

## Relationships

<a id="ldl:F-022:relationship:O-21-F-022-01"></a>

### O-21-F-022-01

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-01](#ldl:F-022:scenario:F-022-01)

<a id="ldl:F-022:relationship:O-21-F-022-02"></a>

### O-21-F-022-02

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-02](#ldl:F-022:scenario:F-022-02)

<a id="ldl:F-022:relationship:O-21-F-022-03"></a>

### O-21-F-022-03

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-03](#ldl:F-022:scenario:F-022-03)

<a id="ldl:F-022:relationship:O-21-F-022-04"></a>

### O-21-F-022-04

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-04](#ldl:F-022:scenario:F-022-04)

<a id="ldl:F-022:relationship:O-21-F-022-05"></a>

### O-21-F-022-05

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-05](#ldl:F-022:scenario:F-022-05)

<a id="ldl:F-022:relationship:O-21-F-022-06"></a>

### O-21-F-022-06

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-06](#ldl:F-022:scenario:F-022-06)

<a id="ldl:F-022:relationship:O-21-F-022-07"></a>

### O-21-F-022-07

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-07](#ldl:F-022:scenario:F-022-07)

<a id="ldl:F-022:relationship:O-21-F-022-08"></a>

### O-21-F-022-08

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-022#scenario/F-022-08](#ldl:F-022:scenario:F-022-08)
