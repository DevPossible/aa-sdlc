<!-- Generated from ldl/requirements/requirements/tooling.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Tooling requirements · F-066

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `1ce2e01a8d3d77ea02cef02ac9f680a33356a69129d7db494ce29558822f150e`

## Feature

<a id="ldl:F-066:feature:F-066"></a>

### F-066

**Output path**  requirements/tooling.feature

**Tags**  @requirements · @health · @tooling · @T-01

**Description**  What the project must supply. The framework names the category and the project, or a<br>tech-stack plugin, supplies the tool. /aa-fw-health detects presence; it never recommends a brand.

**Background**

- Given I am in a repository initialised with "aa init"

## Scenarios

<a id="ldl:F-066:scenario:F-066-01"></a>

### F-066-01 · Every language has a formatter

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-01

**Tags**  @R-09 · @required

- Given for each language detected in the project a formatter configuration or format script exists
- And each one runs on a list of files
- When "/aa-fw-health" probes R-09
- Then R-09 is reported as met

<a id="ldl:F-066:scenario:F-066-02"></a>

### F-066-02 · A language has no formatter

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-02

**Tags**  @R-09 · @required

- Given a language detected in the project has no formatter configuration or format script
- When "/aa-fw-health" probes R-09
- Then R-09 is reported as unmet
- And the report names the language
- And the report names guidance G-01 as depending on it
- And the remedy is for the user or a tech-stack plugin to supply one

<a id="ldl:F-066:scenario:F-066-03"></a>

### F-066-03 · A root initialize script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-03

**Tags**  @R-19 · @required · @O-06

- Given an "initialize" script exists at the repository root
- And it completes on a fresh clone
- When "/aa-fw-health" probes R-19
- Then R-19 is reported as met

<a id="ldl:F-066:scenario:F-066-04"></a>

### F-066-04 · No root initialize script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-04

**Tags**  @R-19 · @required · @O-06

- Given no "initialize" script exists at the repository root
- When "/aa-fw-health" probes R-19
- Then R-19 is reported as unmet
- And the remedy is for "aa init" to create a stub that names what it must do

<a id="ldl:F-066:scenario:F-066-05"></a>

### F-066-05 · A root build script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-05

**Tags**  @R-10 · @required · @O-06

- Given a "build" script exists at the repository root
- And it completes
- When "/aa-fw-health" probes R-10
- Then R-10 is reported as met

<a id="ldl:F-066:scenario:F-066-06"></a>

### F-066-06 · No root build script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-06

**Tags**  @R-10 · @required · @O-06

- Given no "build" script exists at the repository root
- When "/aa-fw-health" probes R-10
- Then R-10 is reported as unmet
- And the report names guidance G-04 as depending on it
- And the remedy is for "aa init" to create a stub

<a id="ldl:F-066:scenario:F-066-07"></a>

### F-066-07 · A root test script exists and filters by tier

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-07

**Tags**  @R-11 · @required · @O-06 · @O-07

- Given a "test" script exists at the repository root
- And it runs, even if it runs zero tests
- And it accepts a tier parameter for unit, integration, and end-to-end
- When "/aa-fw-health" probes R-11
- Then R-11 is reported as met

<a id="ldl:F-066:scenario:F-066-08"></a>

### F-066-08 · No root test script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-08

**Tags**  @R-11 · @required · @O-06

- Given no "test" script exists at the repository root
- When "/aa-fw-health" probes R-11
- Then R-11 is reported as unmet
- And the report names every Testing step as depending on it
- And the remedy is for "aa init" to create a stub

<a id="ldl:F-066:scenario:F-066-09"></a>

### F-066-09 · The root test script cannot select a tier

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-09

**Tags**  @R-11 · @required · @O-07

- Given a "test" script exists at the repository root
- And it has no way to run one tier alone
- When "/aa-fw-health" probes R-11
- Then R-11 is reported as unmet
- And the report says the script must accept a tier parameter

<a id="ldl:F-066:scenario:F-066-10"></a>

### F-066-10 · A root pack script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-10

**Tags**  @R-20 · @required · @O-06

- Given a "pack" script exists at the repository root
- And it completes after "build" and "test"
- When "/aa-fw-health" probes R-20
- Then R-20 is reported as met

<a id="ldl:F-066:scenario:F-066-11"></a>

### F-066-11 · No root pack script exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-11

**Tags**  @R-20 · @required · @O-06

- Given no "pack" script exists at the repository root
- When "/aa-fw-health" probes R-20
- Then R-20 is reported as unmet
- And the report names the release step as depending on it

<a id="ldl:F-066:scenario:F-066-12"></a>

### F-066-12 · All three test tiers have a home

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-12

**Tags**  @R-21 · @required · @O-07

- Given unit tests exist with each project
- And the tests folder has a home for integration tests and for end-to-end tests
- And the "test" script can run each tier alone
- When "/aa-fw-health" probes R-21
- Then R-21 is reported as met

<a id="ldl:F-066:scenario:F-066-13"></a>

### F-066-13 · A test tier is absent

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-13

**Tags**  @R-21 · @required · @O-07

- Given a tier has no home in the repository
- When "/aa-fw-health" probes R-21
- Then R-21 is reported as unmet
- And the report names the missing tier
- And the report says a tier may be nearly empty but may not be absent
- And the remedy is for "aa init" to create its home

<a id="ldl:F-066:scenario:F-066-14"></a>

### F-066-14 · Every pipeline step calls a script in the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-14

**Tags**  @R-24 · @required · @O-11

- Given a pipeline configuration exists in the repository
- And every stage in it calls a root script or a command committed to the repository
- And no stage contains logic of its own beyond the call
- And each called script runs on a clean clone
- When "/aa-fw-health" probes R-24
- Then R-24 is reported as met

<a id="ldl:F-066:scenario:F-066-15"></a>

### F-066-15 · A pipeline step holds logic of its own

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-15

**Tags**  @R-24 · @required · @O-11

- Given a stage in the pipeline configuration contains logic that exists nowhere else in the repository
- When "/aa-fw-health" probes R-24
- Then R-24 is reported as unmet
- And the report names the stage
- And the report says a failure in that stage can only be debugged by pushing and waiting
- And the remedy is for the user to move the logic into a script and call it from the stage

<a id="ldl:F-066:scenario:F-066-16"></a>

### F-066-16 · A pipeline step calls a script that does not run locally

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-16

**Tags**  @R-24 · @required · @O-11

- Given a stage calls a script that depends on a tool or state present only on the pipeline runner
- When "/aa-fw-health" probes R-24
- Then R-24 is reported as unmet
- And the report names the script and what it depends on
- And the remedy is for the user to supply a local equivalent or record the step as pipeline-only with a local stand-in

<a id="ldl:F-066:scenario:F-066-17"></a>

### F-066-17 · Every language has a static analyser with a committed rule set

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-17

**Tags**  @R-12 · @required · @O-21

- Given for each language detected in the project a static analyser is configured and runs
- And its rule set is committed to the repository
- When "/aa-fw-health" probes R-12
- Then R-12 is reported as met

<a id="ldl:F-066:scenario:F-066-18"></a>

### F-066-18 · A language has no static analyser

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-18

**Tags**  @R-12 · @required · @O-21

- Given a language detected in the project has no static analyser configured
- When "/aa-fw-health" probes R-12
- Then R-12 is reported as unmet
- And the report names the language
- And the remedy is "/aa-dev-setup-environment", which helps choose the analyser and its rule set

<a id="ldl:F-066:scenario:F-066-19"></a>

### F-066-19 · An analyser runs with no committed rule set

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-19

**Tags**  @R-12 · @required · @O-21

- Given a language has a static analyser that runs only with its built-in defaults
- When "/aa-fw-health" probes R-12
- Then R-12 is reported as unmet
- And the report says the project's conventions are not written down as a rule set

<a id="ldl:F-066:scenario:F-066-20"></a>

### F-066-20 · The root build runs the formatter check and the linters

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-20

**Tags**  @R-35 · @recommended · @O-21

- Given the "build" script accepts a lint switch or a "lint" script exists at the root
- And it runs the formatter in check mode and each configured linter
- And it exits non-zero on a seeded violation
- And the pipeline's lint stage calls it
- When "/aa-fw-health" probes R-35
- Then R-35 is reported as met

<a id="ldl:F-066:scenario:F-066-21"></a>

### F-066-21 · There is no root way to lint

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-21

**Tags**  @R-35 · @recommended · @O-21

- Given neither a lint switch on "build" nor a root "lint" script exists
- When "/aa-fw-health" probes R-35
- Then R-35 is reported as unmet
- And the report says conventions are not being enforced by a tool
- And the remedy is for "aa init" to add a lint stub to "build"

<a id="ldl:F-066:scenario:F-066-22"></a>

### F-066-22 · A language has no known static analyser

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-22

**Tags**  @R-35 · @recommended · @O-21

- Given a language in the project has no static analyser configured
- And the development environment configuration records that none is known for it
- When "/aa-fw-health" probes R-12 and R-35
- Then R-12 is reported as not applicable for that language, citing the development environment configuration
- And R-35 is reported as met for the languages that do have one
- And nothing blocks

<a id="ldl:F-066:scenario:F-066-23"></a>

### F-066-23 · Each ecosystem has a package manager and a consistent lock file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-23

**Tags**  @R-36 · @required · @O-22

- Given for each ecosystem detected in the project the package manager is available from the shell
- And the lock file is committed
- And the manager's consistency check passes against the manifest
- When "/aa-fw-health" probes R-36
- Then R-36 is reported as met

<a id="ldl:F-066:scenario:F-066-24"></a>

### F-066-24 · The lock file disagrees with the manifest

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-24

**Tags**  @R-36 · @required · @O-22

- Given a manifest names a version the committed lock file does not resolve to
- When "/aa-fw-health" probes R-36
- Then R-36 is reported as unmet
- And the report names the ecosystem and says the manifest was likely edited by hand
- And the remedy is for the user to run the package manager to restore consistency, never to edit the lock file

<a id="ldl:F-066:scenario:F-066-25"></a>

### F-066-25 · The lock file is not committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-25

**Tags**  @R-36 · @required · @O-22

- Given an ecosystem's lock file is absent from the repository or ignored
- When "/aa-fw-health" probes R-36
- Then R-36 is reported as unmet
- And the report says a clean install cannot reproduce the tested dependency tree
- And the remedy is for the user to generate the lock file with the tool and commit it

<a id="ldl:F-066:scenario:F-066-26"></a>

### F-066-26 · No package manager is available

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-26

**Tags**  @R-36 · @required · @O-22

- Given an ecosystem is detected and its package manager is not available from the shell
- When "/aa-fw-health" probes R-36
- Then R-36 is reported as unmet
- And the report names the ecosystem
- And the remedy is for the user or a tech-stack plugin to supply the manager

<a id="ldl:F-066:scenario:F-066-27"></a>

### F-066-27 · Every tier is deterministic and any test runs alone

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-27

**Tags**  @R-37 · @required · @O-23

- Given each test tier gives the same result when run twice, shuffled where the runner allows
- And the "test" script accepts a filter that runs a single test
- And no retry-on-failure setting exists in the test configuration
- And every quarantined test names a ticket
- When "/aa-fw-health" probes R-37
- Then R-37 is reported as met

<a id="ldl:F-066:scenario:F-066-28"></a>

### F-066-28 · A test gives different results on two runs

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-28

**Tags**  @R-37 · @required · @O-23

- Given a test passes on one run of its tier and fails on the next with no change in between
- When "/aa-fw-health" probes R-37
- Then R-37 is reported as unmet
- And the report names the test
- And the remedy is to fix the test or quarantine it with a ticket, never to add a retry

<a id="ldl:F-066:scenario:F-066-29"></a>

### F-066-29 · A retry-on-failure setting exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-29

**Tags**  @R-37 · @required · @O-23

- Given the test configuration retries failing tests
- When "/aa-fw-health" probes R-37
- Then R-37 is reported as unmet
- And the report names the setting and says it hides defects (G-06)

<a id="ldl:F-066:scenario:F-066-30"></a>

### F-066-30 · A quarantined test has no ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-30

**Tags**  @R-37 · @required · @O-23

- Given a test is skipped or quarantined with no ticket reference
- When "/aa-fw-health" probes R-37
- Then R-37 is reported as unmet
- And the report names the test
- And the remedy is to raise the ticket and reference it, or to fix and unquarantine the test

<a id="ldl:F-066:scenario:F-066-31"></a>

### F-066-31 · One build per commit, promoted through every environment

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-31

**Tags**  @R-38 · @required · @O-24

- Given the pipeline has one build or pack stage per commit that emits an immutable identity
- And every deploy stage consumes that identity rather than building
- And recent deployment records for one release name the same identity in every environment
- And no artifact is referenced by a mutable label
- When "/aa-fw-health" probes R-38
- Then R-38 is reported as met

<a id="ldl:F-066:scenario:F-066-32"></a>

### F-066-32 · A deploy stage rebuilds

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-32

**Tags**  @R-38 · @required · @O-24

- Given a deploy stage for a later environment runs a build rather than consuming the identity
- When "/aa-fw-health" probes R-38
- Then R-38 is reported as unmet
- And the report names the stage and says what reaches that environment was never tested
- And the remedy is for "/aa-ops-setup-pipeline" to restructure the pipeline to build once and promote

<a id="ldl:F-066:scenario:F-066-33"></a>

### F-066-33 · Environments of one release ran different identities

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-33

**Tags**  @R-38 · @required · @O-24

- Given deployment records for one release name different identities in two environments
- When "/aa-fw-health" probes R-38
- Then R-38 is reported as unmet
- And the report lists the release and the identities

<a id="ldl:F-066:scenario:F-066-34"></a>

### F-066-34 · An artifact is referenced by a mutable label

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-34

**Tags**  @R-38 · @required · @O-24

- Given a deploy stage references an artifact by a label that can move, such as "latest"
- When "/aa-fw-health" probes R-38
- Then R-38 is reported as unmet
- And the report names the stage and the label
- And the remedy is to reference the artifact by its digest or never-reused version

<a id="ldl:F-066:scenario:F-066-35"></a>

### F-066-35 · Feature files can be executed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-35

**Tags**  @R-17 · @recommended · @T-12

- Given a tool that can execute the project's feature files exists and runs
- When "/aa-fw-health" probes R-17
- Then R-17 is reported as met

<a id="ldl:F-066:scenario:F-066-36"></a>

### F-066-36 · Feature files cannot be executed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-36

**Tags**  @R-17 · @recommended · @T-12

- Given no tool that can execute feature files exists in the project
- When "/aa-fw-health" probes R-17
- Then R-17 is reported as unmet
- And the report says feature files remain the source of truth but are not yet executable tests
- And the remedy is for the user or a tech-stack plugin to supply one

<a id="ldl:F-066:scenario:F-066-37"></a>

### F-066-37 · The feature-file check runs before a commit and in the pipeline

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-37

**Tags**  @R-47 · @recommended · @T-12 · @O-11

- Given the repository's pre-commit hook runs the feature-file check
- And the root build script runs it with its lint switch
- When "/aa-fw-health" probes R-47
- Then R-47 is reported as met

<a id="ldl:F-066:scenario:F-066-38"></a>

### F-066-38 · The feature-file check does not run

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/tooling.md#F-066-38

**Tags**  @R-47 · @recommended · @T-12

- Given no pre-commit hook or build step runs the feature-file check
- When "/aa-fw-health" probes R-47
- Then R-47 is reported as unmet
- And the remedy is "aa init", which writes the hook, and "/aa-dev-setup-environment", which adds the check to the build script

## Relationships

<a id="ldl:F-066:relationship:O-06-F-066-03"></a>

### O-06-F-066-03

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-03](#ldl:F-066:scenario:F-066-03)

<a id="ldl:F-066:relationship:O-06-F-066-04"></a>

### O-06-F-066-04

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-04](#ldl:F-066:scenario:F-066-04)

<a id="ldl:F-066:relationship:O-06-F-066-05"></a>

### O-06-F-066-05

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-05](#ldl:F-066:scenario:F-066-05)

<a id="ldl:F-066:relationship:O-06-F-066-06"></a>

### O-06-F-066-06

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-06](#ldl:F-066:scenario:F-066-06)

<a id="ldl:F-066:relationship:O-06-F-066-07"></a>

### O-06-F-066-07

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-07](#ldl:F-066:scenario:F-066-07)

<a id="ldl:F-066:relationship:O-07-F-066-07"></a>

### O-07-F-066-07

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-066#scenario/F-066-07](#ldl:F-066:scenario:F-066-07)

<a id="ldl:F-066:relationship:O-06-F-066-08"></a>

### O-06-F-066-08

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-08](#ldl:F-066:scenario:F-066-08)

<a id="ldl:F-066:relationship:O-07-F-066-09"></a>

### O-07-F-066-09

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-066#scenario/F-066-09](#ldl:F-066:scenario:F-066-09)

<a id="ldl:F-066:relationship:O-06-F-066-10"></a>

### O-06-F-066-10

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-10](#ldl:F-066:scenario:F-066-10)

<a id="ldl:F-066:relationship:O-06-F-066-11"></a>

### O-06-F-066-11

aa-sdlc/framework@1.0.0#policy/O-06 → governs → [F-066#scenario/F-066-11](#ldl:F-066:scenario:F-066-11)

<a id="ldl:F-066:relationship:O-07-F-066-12"></a>

### O-07-F-066-12

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-066#scenario/F-066-12](#ldl:F-066:scenario:F-066-12)

<a id="ldl:F-066:relationship:O-07-F-066-13"></a>

### O-07-F-066-13

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-066#scenario/F-066-13](#ldl:F-066:scenario:F-066-13)

<a id="ldl:F-066:relationship:O-11-F-066-14"></a>

### O-11-F-066-14

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-066#scenario/F-066-14](#ldl:F-066:scenario:F-066-14)

<a id="ldl:F-066:relationship:O-11-F-066-15"></a>

### O-11-F-066-15

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-066#scenario/F-066-15](#ldl:F-066:scenario:F-066-15)

<a id="ldl:F-066:relationship:O-11-F-066-16"></a>

### O-11-F-066-16

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-066#scenario/F-066-16](#ldl:F-066:scenario:F-066-16)

<a id="ldl:F-066:relationship:O-21-F-066-17"></a>

### O-21-F-066-17

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-17](#ldl:F-066:scenario:F-066-17)

<a id="ldl:F-066:relationship:O-21-F-066-18"></a>

### O-21-F-066-18

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-18](#ldl:F-066:scenario:F-066-18)

<a id="ldl:F-066:relationship:O-21-F-066-19"></a>

### O-21-F-066-19

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-19](#ldl:F-066:scenario:F-066-19)

<a id="ldl:F-066:relationship:O-21-F-066-20"></a>

### O-21-F-066-20

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-20](#ldl:F-066:scenario:F-066-20)

<a id="ldl:F-066:relationship:O-21-F-066-21"></a>

### O-21-F-066-21

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-21](#ldl:F-066:scenario:F-066-21)

<a id="ldl:F-066:relationship:O-21-F-066-22"></a>

### O-21-F-066-22

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-066#scenario/F-066-22](#ldl:F-066:scenario:F-066-22)

<a id="ldl:F-066:relationship:O-22-F-066-23"></a>

### O-22-F-066-23

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-066#scenario/F-066-23](#ldl:F-066:scenario:F-066-23)

<a id="ldl:F-066:relationship:O-22-F-066-24"></a>

### O-22-F-066-24

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-066#scenario/F-066-24](#ldl:F-066:scenario:F-066-24)

<a id="ldl:F-066:relationship:O-22-F-066-25"></a>

### O-22-F-066-25

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-066#scenario/F-066-25](#ldl:F-066:scenario:F-066-25)

<a id="ldl:F-066:relationship:O-22-F-066-26"></a>

### O-22-F-066-26

aa-sdlc/framework@1.0.0#policy/O-22 → governs → [F-066#scenario/F-066-26](#ldl:F-066:scenario:F-066-26)

<a id="ldl:F-066:relationship:O-23-F-066-27"></a>

### O-23-F-066-27

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-066#scenario/F-066-27](#ldl:F-066:scenario:F-066-27)

<a id="ldl:F-066:relationship:O-23-F-066-28"></a>

### O-23-F-066-28

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-066#scenario/F-066-28](#ldl:F-066:scenario:F-066-28)

<a id="ldl:F-066:relationship:O-23-F-066-29"></a>

### O-23-F-066-29

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-066#scenario/F-066-29](#ldl:F-066:scenario:F-066-29)

<a id="ldl:F-066:relationship:O-23-F-066-30"></a>

### O-23-F-066-30

aa-sdlc/framework@1.0.0#policy/O-23 → governs → [F-066#scenario/F-066-30](#ldl:F-066:scenario:F-066-30)

<a id="ldl:F-066:relationship:O-24-F-066-31"></a>

### O-24-F-066-31

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-066#scenario/F-066-31](#ldl:F-066:scenario:F-066-31)

<a id="ldl:F-066:relationship:O-24-F-066-32"></a>

### O-24-F-066-32

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-066#scenario/F-066-32](#ldl:F-066:scenario:F-066-32)

<a id="ldl:F-066:relationship:O-24-F-066-33"></a>

### O-24-F-066-33

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-066#scenario/F-066-33](#ldl:F-066:scenario:F-066-33)

<a id="ldl:F-066:relationship:O-24-F-066-34"></a>

### O-24-F-066-34

aa-sdlc/framework@1.0.0#policy/O-24 → governs → [F-066#scenario/F-066-34](#ldl:F-066:scenario:F-066-34)

<a id="ldl:F-066:relationship:O-11-F-066-37"></a>

### O-11-F-066-37

aa-sdlc/framework@1.0.0#policy/O-11 → governs → [F-066#scenario/F-066-37](#ldl:F-066:scenario:F-066-37)
