<!-- Generated from ldl/requirements/requirements/project.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# Project requirements · F-065

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `2a5a6eb2de264030a5978ef2788efd735d92430502cbc95986b427435da6f25f`

## Feature

<a id="ldl:F-065:feature:F-065"></a>

### F-065

**Output path**  requirements/project.feature

**Tags**  @requirements · @health · @project

**Description**  What the repository must contain. aa init lays most of these down; /aa-fw-health reports them.

**Background**

- Given I am in a project directory

## Scenarios

<a id="ldl:F-065:scenario:F-065-01"></a>

### F-065-01 · The project is under source control with a remote

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-01

**Tags**  @R-05 · @required

- Given a repository is initialised at the project root
- And it has at least one remote
- When "/aa-fw-health" probes R-05
- Then R-05 is reported as met

<a id="ldl:F-065:scenario:F-065-02"></a>

### F-065-02 · The project is not under source control

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-02

**Tags**  @R-05 · @required

- Given no repository is initialised at the project root
- When "/aa-fw-health" probes R-05
- Then R-05 is reported as unmet
- And the remedy is for "aa init" or "/aa-fw-init" to initialise a repository with consent
- And the user supplies the remote

<a id="ldl:F-065:scenario:F-065-03"></a>

### F-065-03 · A documents folder exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-03

**Tags**  @R-06 · @required

- Given a documents folder exists at the conventional location or the project config names one
- When "/aa-fw-health" probes R-06
- Then R-06 is reported as met

<a id="ldl:F-065:scenario:F-065-04"></a>

### F-065-04 · No documents folder exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-04

**Tags**  @R-06 · @required

- Given no documents folder exists
- When "/aa-fw-health" probes R-06
- Then R-06 is reported as unmet
- And the remedy is for "aa init" or "/aa-fw-init" to create it

<a id="ldl:F-065:scenario:F-065-05"></a>

### F-065-05 · A project config exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-05

**Tags**  @R-07 · @required

- Given the config file exists at the project root and parses
- When "/aa-fw-health" probes R-07
- Then R-07 is reported as met

<a id="ldl:F-065:scenario:F-065-06"></a>

### F-065-06 · No project config exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-06

**Tags**  @R-07 · @required

- Given no config file exists at the project root
- When "/aa-fw-health" probes R-07
- Then R-07 is reported as unmet
- And the remedy is for "aa init" to create it from the merged scopes

<a id="ldl:F-065:scenario:F-065-07"></a>

### F-065-07 · Ticket reference conventions are defined

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-07

**Tags**  @R-08 · @recommended

- Given the project config or the ticket system defines a ticket reference pattern
- When "/aa-fw-health" probes R-08
- Then R-08 is reported as met

<a id="ldl:F-065:scenario:F-065-08"></a>

### F-065-08 · No ticket reference convention is defined

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-08

**Tags**  @R-08 · @recommended

- Given neither the project config nor the ticket system defines a pattern
- When "/aa-fw-health" probes R-08
- Then R-08 is reported as unmet
- And the remedy is for "aa init" to write a default pattern into the project config

<a id="ldl:F-065:scenario:F-065-09"></a>

### F-065-09 · A features folder exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-09

**Tags**  @R-16 · @required · @T-12

- Given a features folder exists at the conventional location or the project config names one
- When "/aa-fw-health" probes R-16
- Then R-16 is reported as met

<a id="ldl:F-065:scenario:F-065-10"></a>

### F-065-10 · No features folder exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-10

**Tags**  @R-16 · @required · @T-12

- Given no features folder exists
- When "/aa-fw-health" probes R-16
- Then R-16 is reported as unmet
- And the report says requirements cannot be captured as the source of truth until it exists
- And the remedy is for "aa init" or "/aa-fw-init" to create it

<a id="ldl:F-065:scenario:F-065-11"></a>

### F-065-11 · The repository maps to one ticket project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-11

**Tags**  @R-22 · @required · @O-09

- Given the merged config names exactly one ticket project
- And the tickets referenced in recent branches and commits resolve within it
- When "/aa-fw-health" probes R-22
- Then R-22 is reported as met

<a id="ldl:F-065:scenario:F-065-12"></a>

### F-065-12 · The repository names no ticket project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-12

**Tags**  @R-22 · @required · @O-09

- Given the merged config has no ticket project
- When "/aa-fw-health" probes R-22
- Then R-22 is reported as unmet
- And the remedy is for "aa init" to ask for the project and write it

<a id="ldl:F-065:scenario:F-065-13"></a>

### F-065-13 · The repository references tickets in more than one project

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-13

**Tags**  @R-22 · @required · @O-09

- Given the config names one ticket project
- And branches or commits reference tickets in a different project
- When "/aa-fw-health" probes R-22
- Then R-22 is reported as unmet
- And the report lists the foreign references
- And the remedy is for "/aa-fw-init" to help relink them to tickets in the configured project

<a id="ldl:F-065:scenario:F-065-14"></a>

### F-065-14 · Every sized ticket carries the thinking behind its size

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-14

**Tags**  @R-23 · @required · @O-10

- Given a sample of sized tickets in the configured project
- And each has written implementation thinking on the ticket at a depth that matches its stakes
- And each size cites that reasoning as its basis
- When "/aa-fw-health" probes R-23
- Then R-23 is reported as met

<a id="ldl:F-065:scenario:F-065-15"></a>

### F-065-15 · A ticket carries a size but no implementation thinking

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-15

**Tags**  @R-23 · @required · @O-10

- Given a sized ticket in the configured project has no written thought about how it will be built
- When "/aa-fw-health" probes R-23
- Then R-23 is reported as unmet
- And the report lists the ticket
- And the remedy is for the user to write down how it will be built and re-size it, or clear the size

<a id="ldl:F-065:scenario:F-065-16"></a>

### F-065-16 · A size does not cite its reasoning

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-16

**Tags**  @R-23 · @required · @O-10

- Given a sized ticket in the configured project has implementation thinking on it
- But the size does not cite it
- When "/aa-fw-health" probes R-23
- Then R-23 is reported as unmet
- And the report says the size is not linked to its basis
- And the remedy is for the user to cite the reasoning from the size, or re-size from it

<a id="ldl:F-065:scenario:F-065-17"></a>

### F-065-17 · The local end-to-end environment is defined as code

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-17

**Tags**  @R-26 · @recommended · @O-12

- Given a container definition or composition for the system and its dependencies exists in the repository
- And "test" with the e2e tier starts it
- And the development environment configuration names any dependency reached outside it
- When "/aa-fw-health" probes R-26
- Then R-26 is reported as met

<a id="ldl:F-065:scenario:F-065-18"></a>

### F-065-18 · No local end-to-end environment is defined

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-18

**Tags**  @R-26 · @recommended · @O-12

- Given no container definition for the system and its dependencies exists in the repository
- When "/aa-fw-health" probes R-26
- Then R-26 is reported as unmet
- And the report says the e2e tier depends on an environment the repository does not describe
- And the remedy is for "/aa-dev-setup-environment" to write one

<a id="ldl:F-065:scenario:F-065-19"></a>

### F-065-19 · A dependency is reached outside the containers without being recorded

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-19

**Tags**  @R-26 · @recommended · @O-12

- Given the e2e tier reaches a dependency that is not in the container definitions
- And the development environment configuration does not name it
- When "/aa-fw-health" probes R-26
- Then R-26 is reported as unmet
- And the report names the dependency
- And the remedy is for the user to containerise it or record it as reached in a shared environment

<a id="ldl:F-065:scenario:F-065-20"></a>

### F-065-20 · Refined tickets record their revision and started tickets record their check

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-20

**Tags**  @R-27 · @required · @O-13

- Given a sample of ready tickets in the configured project each record a repository revision
- And a sample of in-progress tickets each record a currency check made at or after work started
- And each check names what changed and whether the scenarios and plan still hold
- When "/aa-fw-health" probes R-27
- Then R-27 is reported as met

<a id="ldl:F-065:scenario:F-065-21"></a>

### F-065-21 · A ready ticket records no revision

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-21

**Tags**  @R-27 · @required · @O-13

- Given a ready ticket in the configured project records no repository revision
- When "/aa-fw-health" probes R-27
- Then R-27 is reported as unmet
- And the report lists the ticket
- And the remedy is for "/aa-rf-refine-ticket" or "/aa-ip-plan-implementation" to record the revision the next time it runs

<a id="ldl:F-065:scenario:F-065-22"></a>

### F-065-22 · Work started on a ticket with no currency check

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-22

**Tags**  @R-27 · @required · @O-13

- Given an in-progress ticket in the configured project records a revision
- But it records no check of that revision against the head at the time work started
- When "/aa-fw-health" probes R-27
- Then R-27 is reported as unmet
- And the report says the ticket may be building against a repository that has moved
- And the remedy is for the user to run the check now and record it

<a id="ldl:F-065:scenario:F-065-23"></a>

### F-065-23 · Commits follow the configured Conventional Commits format

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-23

**Tags**  @R-28 · @required · @O-14

- Given the merged config has a commit pattern and a list of allowed types
- And a sample of recent commits on the default branch parse against them
- When "/aa-fw-health" probes R-28
- Then R-28 is reported as met

<a id="ldl:F-065:scenario:F-065-24"></a>

### F-065-24 · The config names no commit format

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-24

**Tags**  @R-28 · @required · @O-14

- Given the merged config has no commit pattern or no list of types
- When "/aa-fw-health" probes R-28
- Then R-28 is reported as unmet
- And the remedy is for "aa init" to write the default pattern and types

<a id="ldl:F-065:scenario:F-065-25"></a>

### F-065-25 · Commits on the default branch do not conform

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-25

**Tags**  @R-28 · @required · @O-14

- Given the merged config names the commit format
- And recent commits on the default branch do not parse against it
- When "/aa-fw-health" probes R-28
- Then R-28 is reported as unmet
- And the report lists the non-conforming commits
- And the report says prepare-release cannot derive notes or a version from them
- And the remedy names a commit-message hook where the target supports hooks

<a id="ldl:F-065:scenario:F-065-26"></a>

### F-065-26 · Every mock-up names the scenarios it renders

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-26

**Tags**  @R-29 · @required · @O-15

- Given a sample of mock-ups linked from tickets and pages each name the scenarios they render
- And those scenarios exist in the features folder
- And no scenario in the feature files cites an image or design file as its source
- When "/aa-fw-health" probes R-29
- Then R-29 is reported as met

<a id="ldl:F-065:scenario:F-065-27"></a>

### F-065-27 · A mock-up names no scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-27

**Tags**  @R-29 · @required · @O-15

- Given a mock-up linked from a ticket names no scenario
- When "/aa-fw-health" probes R-29
- Then R-29 is reported as unmet
- And the report lists the mock-up and the ticket
- And the remedy is for "/aa-ux-prototype" to regenerate it from the ticket's scenarios or record the scenarios it renders

<a id="ldl:F-065:scenario:F-065-28"></a>

### F-065-28 · A scenario was written from a picture

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-28

**Tags**  @R-29 · @required · @O-15

- Given a scenario in the feature files cites a screenshot or design file as its source
- When "/aa-fw-health" probes R-29
- Then R-29 is reported as unmet
- And the report names the scenario
- And the remedy is for "/aa-ba-discover" to write the goals the picture implies and record what it does not show as questions

<a id="ldl:F-065:scenario:F-065-29"></a>

### F-065-29 · The project has no user interface

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-29

**Tags**  @R-29 · @required · @O-15

- Given the project has no user interface and no mock-ups
- When "/aa-fw-health" probes R-29
- Then R-29 is reported as not applicable

<a id="ldl:F-065:scenario:F-065-30"></a>

### F-065-30 · The repository holds everything needed to build and operate the software

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-30

**Tags**  @R-30 · @required · @O-16

- Given a configuration template exists for each environment the infrastructure names
- And no template contains a secret value
- And the migrations live in the repository and a script in it applies them
- And the pipeline, infrastructure, container, and alert definitions are in the repository
- And the documents folder holds a runbook for every manual operation
- And the development environment configuration names how each secret is obtained
- When "/aa-fw-health" probes R-30
- Then R-30 is reported as met

<a id="ldl:F-065:scenario:F-065-31"></a>

### F-065-31 · An environment has no configuration template

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-31

**Tags**  @R-30 · @required · @O-16

- Given the infrastructure names an environment that has no configuration template in the repository
- When "/aa-fw-health" probes R-30
- Then R-30 is reported as unmet
- And the report names the environment
- And the remedy is for the user to commit a template with every key named and no secret values

<a id="ldl:F-065:scenario:F-065-32"></a>

### F-065-32 · Migrations are applied from outside the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-32

**Tags**  @R-30 · @required · @O-16

- Given the schema is changed by scripts that are not in the repository
- When "/aa-fw-health" probes R-30
- Then R-30 is reported as unmet
- And the report says the schema cannot be reproduced from a fresh clone
- And the remedy is for the user to commit the migrations and a script that applies them

<a id="ldl:F-065:scenario:F-065-33"></a>

### F-065-33 · A manual operation has no runbook in the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-33

**Tags**  @R-30 · @required · @O-16

- Given a manual operation is documented only in the knowledge base or nowhere
- When "/aa-fw-health" probes R-30
- Then R-30 is reported as unmet
- And the report names the operation
- And the remedy is for "/aa-ops-setup-infrastructure" to write the runbook in the documents folder

<a id="ldl:F-065:scenario:F-065-34"></a>

### F-065-34 · A secret value is committed

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-34

**Tags**  @R-30 · @required · @O-16

- Given a file in the repository contains a secret value rather than a placeholder
- When "/aa-fw-health" probes R-30
- Then R-30 is reported as unmet
- And the report names the file but never the value
- And the remedy is for "/aa-sec-maintain-security" to rotate the secret and replace it with a placeholder

<a id="ldl:F-065:scenario:F-065-35"></a>

### F-065-35 · Commits are the user's, one change each

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-35

**Tags**  @R-31 · @required · @O-17

- Given no commit on the default branch has an agent identity as author or committer
- And no commit carries a trailer or body line attributing it to an agent
- And a sample of recent commits each touch one concern and reference one ticket
- When "/aa-fw-health" probes R-31
- Then R-31 is reported as met

<a id="ldl:F-065:scenario:F-065-36"></a>

### F-065-36 · A commit was made under an agent identity

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-36

**Tags**  @R-31 · @required · @O-17

- Given a commit on the default branch has an agent as author or committer
- When "/aa-fw-health" probes R-31
- Then R-31 is reported as unmet
- And the report lists the commit
- And the remedy is for "aa setup" to configure the target to use the user's identity and never commit unasked

<a id="ldl:F-065:scenario:F-065-37"></a>

### F-065-37 · A commit carries an agent attribution

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-37

**Tags**  @R-31 · @required · @O-17

- Given a commit on the default branch has a trailer or body line naming an agent as author or generator
- When "/aa-fw-health" probes R-31
- Then R-31 is reported as unmet
- And the report lists the commit
- And the remedy names a commit-message hook where the target supports hooks

<a id="ldl:F-065:scenario:F-065-38"></a>

### F-065-38 · A commit bundles several concerns

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-38

**Tags**  @R-31 · @required · @O-17

- Given a recent commit touches two unrelated concerns or references two tickets
- When "/aa-fw-health" probes R-31
- Then R-31 is reported as unmet
- And the report lists the commit and names guidance G-39

<a id="ldl:F-065:scenario:F-065-39"></a>

### F-065-39 · Decision records form one numbered, immutable sequence

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-39

**Tags**  @R-32 · @required · @O-18

- Given the decision record location the project config names exists
- And it holds a contiguous numbered sequence of dated records
- And a sample of records each state context, options, decision, and consequences
- And history shows no content change to an accepted record other than a superseded-by link
- When "/aa-fw-health" probes R-32
- Then R-32 is reported as met

<a id="ldl:F-065:scenario:F-065-40"></a>

### F-065-40 · No decision record location exists

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-40

**Tags**  @R-32 · @required · @O-18

- Given neither the documents folder nor the project config provides a decision record location
- When "/aa-fw-health" probes R-32
- Then R-32 is reported as unmet
- And the remedy is for "aa init" to create the folder with a template and record 0001

<a id="ldl:F-065:scenario:F-065-41"></a>

### F-065-41 · A record is missing a section or a number

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-41

**Tags**  @R-32 · @required · @O-18

- Given a decision record has no options section or no number in the sequence
- When "/aa-fw-health" probes R-32
- Then R-32 is reported as unmet
- And the report names the record and what it lacks

<a id="ldl:F-065:scenario:F-065-42"></a>

### F-065-42 · An accepted record was edited

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-42

**Tags**  @R-32 · @required · @O-18

- Given history shows the content of an accepted decision record changed after acceptance
- And the change is not a superseded-by link
- When "/aa-fw-health" probes R-32
- Then R-32 is reported as unmet
- And the report names the record and the change
- And the remedy is to restore the record and write a new one that supersedes it

<a id="ldl:F-065:scenario:F-065-43"></a>

### F-065-43 · Every change traces to its purpose in both directions

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-43

**Tags**  @R-33 · @required · @O-19

- Given a sample of recent commits each reference a ticket that resolves in the configured project
- And each such ticket links to at least one scenario, decision record, or page
- And each linked scenario carries the ticket tag
- And each ticket links back to its commits or merge request
- When "/aa-fw-health" probes R-33
- Then R-33 is reported as met

<a id="ldl:F-065:scenario:F-065-44"></a>

### F-065-44 · A commit references no ticket

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-44

**Tags**  @R-33 · @required · @O-19

- Given a recent commit on the default branch references no ticket
- When "/aa-fw-health" probes R-33
- Then R-33 is reported as unmet
- And the report lists the commit
- And the remedy is for the user to create or name the ticket, and names a commit-message hook where the target supports hooks

<a id="ldl:F-065:scenario:F-065-45"></a>

### F-065-45 · A ticket has no purpose behind it

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-45

**Tags**  @R-33 · @required · @O-19

- Given a ticket referenced by recent commits links to no scenario, decision record, or page
- When "/aa-fw-health" probes R-33
- Then R-33 is reported as unmet
- And the report lists the ticket
- And the remedy is for the user to link the scenario it satisfies or write the decision record that explains it

<a id="ldl:F-065:scenario:F-065-46"></a>

### F-065-46 · The chain is broken on the way back

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-46

**Tags**  @R-33 · @required · @O-19

- Given a scenario is linked from a ticket but carries no ticket tag
- When "/aa-fw-health" probes R-33
- Then R-33 is reported as unmet
- And the report names the scenario and cites guidance G-19

<a id="ldl:F-065:scenario:F-065-47"></a>

### F-065-47 · Every component in the architecture is required by something

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-47

**Tags**  @R-34 · @required · @O-20

- Given the system architecture document maps each component, boundary, and extension point to a scenario or a decision record
- And no entry is unmapped
- When "/aa-fw-health" probes R-34
- Then R-34 is reported as met

<a id="ldl:F-065:scenario:F-065-48"></a>

### F-065-48 · A component serves no scenario

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-48

**Tags**  @R-34 · @required · @O-20

- Given the architecture names an extension point that maps to no scenario and no decision record
- When "/aa-fw-health" probes R-34
- Then R-34 is reported as unmet
- And the report names the entry
- And the remedy is for "/aa-ta-architect" to remove it or for "/aa-ta-decide" to record why it stays

<a id="ldl:F-065:scenario:F-065-49"></a>

### F-065-49 · The architecture has not been written yet

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-49

**Tags**  @R-34 · @required · @O-20

- Given "/aa-ta-architect" has not run and no architecture document exists
- When "/aa-fw-health" probes R-34
- Then R-34 is reported as not applicable

<a id="ldl:F-065:scenario:F-065-50"></a>

### F-065-50 · Environment and functional settings are kept apart

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-50

**Tags**  @R-39 · @required · @O-25

- Given an environment template exists for each named environment and they share one key set
- And every environment key differs in value between at least two environments or is a credential placeholder
- And the application configuration contains no endpoint, connection string, resource name, or credential key
- And no key appears in both places
- When "/aa-fw-health" probes R-39
- Then R-39 is reported as met

<a id="ldl:F-065:scenario:F-065-51"></a>

### F-065-51 · A functional setting is in an environment file

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-51

**Tags**  @R-39 · @required · @O-25

- Given a timeout or limit appears in the environment templates with the same value in every environment
- And no decision record explains it
- When "/aa-fw-health" probes R-39
- Then R-39 is reported as unmet
- And the report names the key and says it belongs in the application configuration
- And the remedy is for "/aa-dev-setup-environment" to move it

<a id="ldl:F-065:scenario:F-065-52"></a>

### F-065-52 · An environment setting is in the application configuration

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-52

**Tags**  @R-39 · @required · @O-25

- Given a connection string or endpoint appears in the committed application configuration
- When "/aa-fw-health" probes R-39
- Then R-39 is reported as unmet
- And the report names the key and says it belongs in the environment file for each environment
- And the remedy is to move it to the environment templates as a key with a placeholder

<a id="ldl:F-065:scenario:F-065-53"></a>

### F-065-53 · A key lives in both places

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-53

**Tags**  @R-39 · @required · @O-25

- Given the same key appears in the application configuration and in an environment template
- When "/aa-fw-health" probes R-39
- Then R-39 is reported as unmet
- And the report names the key and asks which kind of setting it is

<a id="ldl:F-065:scenario:F-065-54"></a>

### F-065-54 · The repository follows the conventional structure

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-54

**Tags**  @R-18 · @required · @O-05

- Given the documents, features, scripts, source, and tests folders exist at the root
- And the source folder has one subfolder per project
- When "/aa-fw-health" probes R-18
- Then R-18 is reported as met

<a id="ldl:F-065:scenario:F-065-55"></a>

### F-065-55 · The repository maps an existing layout to the convention

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-55

**Tags**  @R-18 · @required · @O-05

- Given the repository predates the framework and uses different folder names
- And the project config maps each conventional folder to its equivalent
- When "/aa-fw-health" probes R-18
- Then R-18 is reported as met
- And the report shows the mapping

<a id="ldl:F-065:scenario:F-065-56"></a>

### F-065-56 · The repository does not follow the conventional structure

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-56

**Tags**  @R-18 · @required · @O-05

- Given a conventional folder is missing and the project config does not map it
- When "/aa-fw-health" probes R-18
- Then R-18 is reported as unmet
- And the report names the missing folders
- And the remedy is for "aa init" to create them or "/aa-fw-init" to propose a mapping

<a id="ldl:F-065:scenario:F-065-57"></a>

### F-065-57 · Every scenario is named by a test

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-57

**Tags**  @R-40 · @recommended · @O-01 · @O-07

- Given every scenario id in the features folder appears in at least one automated test
- When "/aa-fw-health" probes R-40
- Then R-40 is reported as met
- And the report gives the count of scenarios covered and the total

<a id="ldl:F-065:scenario:F-065-58"></a>

### F-065-58 · Some scenarios are named by no test

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-58

**Tags**  @R-40 · @recommended · @O-01 · @O-07

- Given a scenario id in the features folder appears in no automated test
- When "/aa-fw-health" probes R-40
- Then R-40 is reported as unmet
- And the report lists the uncovered scenario ids with their features
- And the remedy is "/aa-qa-generate-tests" with those ids

<a id="ldl:F-065:scenario:F-065-59"></a>

### F-065-59 · Scenarios proven another way are not counted as gaps

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-59

**Tags**  @R-40 · @recommended

- Given the development environment configuration records that some features are executed directly or reviewed as contracts
- When "/aa-fw-health" probes R-40
- Then those scenarios are reported as not applicable, citing the configuration
- And the remaining scenarios are counted as usual

<a id="ldl:F-065:scenario:F-065-60"></a>

### F-065-60 · The ticket kinds and states are mapped to the ticket system

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-60

**Tags**  @R-41 · @required · @O-26

- Given the project config maps every ticket kind and life-cycle state
- And reading the ticket project finds each mapped issue type and workflow state
- When "/aa-fw-health" probes R-41
- Then R-41 is reported as met

<a id="ldl:F-065:scenario:F-065-61"></a>

### F-065-61 · A mapped state does not exist in the ticket system

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-61

**Tags**  @R-41 · @required · @O-26

- Given the project config maps the state In review to a name the ticket project's workflow does not have
- When "/aa-fw-health" probes R-41
- Then R-41 is reported as unmet
- And the report names the state and the missing name
- And the remedy is "/aa-fw-init", which matches the mapping to the ticket system with the user

<a id="ldl:F-065:scenario:F-065-62"></a>

### F-065-62 · The knowledge base has the six sections

**Status**  Retired

**Tags**  @R-42 · @recommended · @O-27

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-62

- Given the project's knowledge base space has a top-level page for each section, by its own name or its mapped name
- When "/aa-fw-health" probes R-42
- Then R-42 is reported as met

<a id="ldl:F-065:scenario:F-065-63"></a>

### F-065-63 · A section is missing from the knowledge base

**Status**  Retired

**Tags**  @R-42 · @recommended · @O-27

**Retirement reason**  Not recorded

**Source**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-63

- Given the project's knowledge base space has no Operations section under any mapped name
- When "/aa-fw-health" probes R-42
- Then R-42 is reported as unmet
- And the remedy is "/aa-fw-init", which offers to create the missing sections

<a id="ldl:F-065:scenario:F-065-64"></a>

### F-065-64 · The ticket project can carry the life cycle

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-43 · @required · @O-26 · @AA-1

- Given the project config maps every ticket kind and life-cycle state (R-41)
- And the ticket project's workflow and board are this project's alone
- And reading the ticket project's workflow finds seven distinct states for the seven life-cycle states
- And the workflow lets a ticket move from each state to the next, and back from In review to In progress
- And an epic can be the parent of a story and a story the parent of a task
- And where the project has a board of its own, every mapped state has a place on it
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as met

<a id="ldl:F-065:scenario:F-065-65"></a>

### F-065-65 · Two life-cycle states share one workflow state

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-43 · @required · @O-26 · @AA-1

- Given the ticket project's workflow has only three states, such as a new board's default
- And the workflow is this project's alone
- And the project config maps Refined and Planned to the same state
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as unmet
- And the report names the life-cycle states that share a workflow state
- And the remedy is "/aa-fw-init", which proposes the missing states for the ticket project

<a id="ldl:F-065:scenario:F-065-66"></a>

### F-065-66 · The workflow cannot make a move a step makes

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-66

**Tags**  @R-43 · @required · @O-26

- Given the ticket project's workflow has no way to move a ticket from Planned to In progress
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as unmet
- And the report names the move and the step that makes it
- And the remedy is "/aa-fw-init"

<a id="ldl:F-065:scenario:F-065-67"></a>

### F-065-67 · A ticket kind cannot hold its children

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-67

**Tags**  @R-43 · @required · @O-26

- Given the ticket project cannot make a story the child of an epic
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as unmet
- And the report names the kinds and the missing parent link

<a id="ldl:F-065:scenario:F-065-68"></a>

### F-065-68 · The board hides a state

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-68

**Tags**  @R-43 · @required · @O-26

- Given the ticket project's board has no place for the state In review is mapped to
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as unmet
- And the report names the state a ticket would disappear into

<a id="ldl:F-065:scenario:F-065-69"></a>

### F-065-69 · The configuration can be read but not changed by this user

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-69

**Tags**  @R-43 · @required · @O-26 · @T-10

- Given the ticket project is misconfigured and the user cannot administer it
- When "/aa-fw-health" probes R-43
- Then R-43 is reported as unmet
- And the remedy lists each change for the ticket project's administrator to make

<a id="ldl:F-065:scenario:F-065-70"></a>

### F-065-70 · The project names a tool for every category it needs

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-70

**Tags**  @R-44 · @required · @O-21

- Given the project config lists its tools, each with a category, a minimum version, and a command that checks it
- And there is a shell for the root scripts, a source control client, and a connector for the ticket system and the knowledge base
- And for each language in the project there is a build toolchain, a package manager, a formatter, and a static analyser
- And there is a tool that runs the feature files
- When "/aa-fw-health" probes R-44
- Then R-44 is reported as met

<a id="ldl:F-065:scenario:F-065-71"></a>

### F-065-71 · A category has no tool

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-71

**Tags**  @R-44 · @required · @O-21

- Given the project has C# code and the project config lists no formatter for C#
- When "/aa-fw-health" probes R-44
- Then R-44 is reported as unmet
- And the report names the language and the category
- And the remedy is "/aa-fw-init", which proposes tools for the user to choose from

<a id="ldl:F-065:scenario:F-065-72"></a>

### F-065-72 · The project's root page has the six sections

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-72

**Tags**  @R-42 · @recommended · @O-27 · @T-14

- Given the project config names the project's root page in the knowledge base
- And each of the six sections is a page under it, by its own name or its mapped name
- When "/aa-fw-health" probes R-42
- Then R-42 is reported as met
- And no page outside the project's root is read

<a id="ldl:F-065:scenario:F-065-73"></a>

### F-065-73 · A section is missing under the project's root

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-73

**Tags**  @R-42 · @recommended · @O-27 · @T-14

- Given the project's root page has no Operations section under any mapped name
- When "/aa-fw-health" probes R-42
- Then R-42 is reported as unmet
- And the remedy is "/aa-fw-init", which offers to create the missing sections under the project's root and never restructures a shared space

<a id="ldl:F-065:scenario:F-065-74"></a>

### F-065-74 · Every feature file was pulled from its page

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-74

**Tags**  @R-46 · @required · @T-12

- Given every feature file carries a provenance header, matches its checksum, and is generated by a page
- When "/aa-fw-health" probes R-46
- Then R-46 is reported as met

<a id="ldl:F-065:scenario:F-065-75"></a>

### F-065-75 · A feature file was edited in the repository

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-75

**Tags**  @R-46 · @required · @T-12

- Given a feature file whose body no longer matches its checksum, or that has no provenance header
- When "/aa-fw-health" probes R-46
- Then R-46 is reported as unmet
- And the report names each file
- And the remedy is to change the page and pull it, or to seed pages from feature files that predate the knowledge base

<a id="ldl:F-065:scenario:F-065-76"></a>

### F-065-76 · A shared ticket workflow is changed only by its owner

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-76

**Tags**  @R-43 · @required · @T-14

- Given the ticket project's workflow is shared with other projects
- And it cannot carry the life cycle
- When "/aa-fw-init" continues
- Then it names each change for the workflow's owner and makes none of them itself unless the owner has consented

<a id="ldl:F-065:scenario:F-065-77"></a>

### F-065-77 · The product has doctrines

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-77

**Tags**  @R-48 · @required · @O-28

- Given the Overview section under the project's knowledge root has a doctrines page
- And the page holds a mission, who the product is for, at least one D-nn doctrine, and a list of non-goals
- When "/aa-fw-health" probes R-48
- Then R-48 is reported as met

<a id="ldl:F-065:scenario:F-065-78"></a>

### F-065-78 · The product has no doctrines

**Status**  Approved

**Ticket**  Not recorded

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-78

**Tags**  @R-48 · @required · @O-28

- Given the Overview section under the project's knowledge root has no doctrines page, or one with no D-nn doctrine
- When "/aa-fw-health" probes R-48
- Then R-48 is reported as unmet
- And the steps that check against the doctrines are listed as depending on it
- And the remedy is "/aa-fw-init", which drafts the doctrines with the user

<a id="ldl:F-065:scenario:F-065-79"></a>

### F-065-79 · The default full-suite policy is met

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-79

**Tags**  @R-49 · @required · @O-29 · @AP-413

- Given testing.fullSuite or its mode is absent, or mode is per-branch
- When "/aa-fw-health" probes R-49
- Then R-49 is reported as met with the per-branch default named

<a id="ldl:F-065:scenario:F-065-80"></a>

### F-065-80 · A complete checkpoint policy is met

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-80

**Tags**  @R-49 · @required · @O-29 · @AP-413

- Given testing.fullSuite.mode is checkpoint
- And the policy names an integration branch and at least one checkpointBefore event
- And perMerge includes build, lint, smoke and changed-components and any backstop has positive integer bounds
- When "/aa-fw-health" probes R-49
- Then R-49 is reported as met with the configured policy named

<a id="ldl:F-065:scenario:F-065-81"></a>

### F-065-81 · A checkpoint policy without events is unmet

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-81

**Tags**  @R-49 · @required · @O-29 · @AP-413

- Given testing.fullSuite.mode is checkpoint but checkpointBefore is missing or empty
- When "/aa-fw-health" probes R-49
- Then R-49 is reported as unmet with testing.fullSuite.checkpointBefore named
- And the remedy is "/aa-fw-init", which offers to name the events with the user or restore per-branch
- And health changes nothing and never silently treats the policy as per-branch

<a id="ldl:F-065:scenario:F-065-82"></a>

### F-065-82 · A malformed checkpoint policy is unmet

**Status**  Approved

**Ticket**  AP-413

**Approval**  git:2c4c073c9b85fb16dc5b00fd46d61acbb6c3499f:docs/knowledge/Requirements/requirements/project.md#F-065-82

**Tags**  @R-49 · @required · @O-29 · @AP-413

- Given a full-suite policy has an unknown mode, no integration branch, a missing mandatory perMerge gate or an invalid backstop
- When "/aa-fw-health" probes R-49
- Then R-49 is reported as unmet with the invalid keys named
- And the remedy is "/aa-fw-init", which offers to correct the policy with the user

<a id="ldl:F-065:scenario:F-065-83"></a>

### F-065-83 · The shared ticket project's mark is selected by its filter

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-50 · @required · @O-30 · @AA-1

- Given the merged config sets conventions.ticket.filter to select this project's tickets
- And conventions.ticket.mark names fields that every one of the filter's conditions covers
- And every ticket referenced in recent branches and commits is among those the filter selects
- When "/aa-fw-health" probes R-50
- Then R-50 is reported as met

<a id="ldl:F-065:scenario:F-065-84"></a>

### F-065-84 · A shared ticket project has a filter but no mark

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-50 · @required · @O-30 · @AA-1

- Given the merged config sets conventions.ticket.filter
- And it has no conventions.ticket.mark
- When "/aa-fw-health" probes R-50
- Then R-50 is reported as unmet
- And the remedy is "/aa-fw-init", which agrees the mark with the user and checks it against the filter

<a id="ldl:F-065:scenario:F-065-85"></a>

### F-065-85 · The filter does not select what the mark sets

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-50 · @required · @O-30 · @AA-1

- Given the filter selects tickets by one component
- And the mark sets only a label
- When "/aa-fw-health" probes R-50
- Then R-50 is reported as unmet
- And the report names the field the filter does not select on
- And health creates no ticket to test the mark

<a id="ldl:F-065:scenario:F-065-86"></a>

### F-065-86 · A shared workflow that merges states meets the minimum

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-51 · @R-43 · @required · @O-30 · @AA-1

- Given the ticket project is shared with others and its owner keeps a workflow with To Do, In Progress and Done
- And the project config maps New, Refined and Planned to To Do, In progress, In review and Accepted to In Progress, and Done to Done
- And the workflow can move a ticket from To Do to In Progress and from In Progress to Done
- And an epic can be the parent of a story
- When "/aa-fw-health" probes R-43 and R-51
- Then R-51 is reported as met
- And R-43 is reported as unmet at the recommended level, naming the states that share a workflow state
- And the shared board is not checked

<a id="ldl:F-065:scenario:F-065-87"></a>

### F-065-87 · New and In progress share one workflow state

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-51 · @required · @O-30 · @AA-1

- Given the project config maps New and In progress to the same workflow state
- When "/aa-fw-health" probes R-51
- Then R-51 is reported as unmet
- And the report says no step can tell whether work on a ticket has started

<a id="ldl:F-065:scenario:F-065-88"></a>

### F-065-88 · Merged life-cycle states are not next to each other

**Status**  Approved

**Ticket**  AA-1

**Approval**  AA-1#comment-15018

**Tags**  @R-51 · @required · @O-30 · @AA-1

- Given the project config maps Refined and In review to one workflow state and Planned to another
- When "/aa-fw-health" probes R-51
- Then R-51 is reported as unmet
- And the report names the life-cycle states that break the order

## Relationships

<a id="ldl:F-065:relationship:O-09-F-065-11"></a>

### O-09-F-065-11

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-065#scenario/F-065-11](#ldl:F-065:scenario:F-065-11)

<a id="ldl:F-065:relationship:O-09-F-065-12"></a>

### O-09-F-065-12

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-065#scenario/F-065-12](#ldl:F-065:scenario:F-065-12)

<a id="ldl:F-065:relationship:O-09-F-065-13"></a>

### O-09-F-065-13

aa-sdlc/framework@1.0.0#policy/O-09 → governs → [F-065#scenario/F-065-13](#ldl:F-065:scenario:F-065-13)

<a id="ldl:F-065:relationship:O-10-F-065-14"></a>

### O-10-F-065-14

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-065#scenario/F-065-14](#ldl:F-065:scenario:F-065-14)

<a id="ldl:F-065:relationship:O-10-F-065-15"></a>

### O-10-F-065-15

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-065#scenario/F-065-15](#ldl:F-065:scenario:F-065-15)

<a id="ldl:F-065:relationship:O-10-F-065-16"></a>

### O-10-F-065-16

aa-sdlc/framework@1.0.0#policy/O-10 → governs → [F-065#scenario/F-065-16](#ldl:F-065:scenario:F-065-16)

<a id="ldl:F-065:relationship:O-12-F-065-17"></a>

### O-12-F-065-17

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-065#scenario/F-065-17](#ldl:F-065:scenario:F-065-17)

<a id="ldl:F-065:relationship:O-12-F-065-18"></a>

### O-12-F-065-18

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-065#scenario/F-065-18](#ldl:F-065:scenario:F-065-18)

<a id="ldl:F-065:relationship:O-12-F-065-19"></a>

### O-12-F-065-19

aa-sdlc/framework@1.0.0#policy/O-12 → governs → [F-065#scenario/F-065-19](#ldl:F-065:scenario:F-065-19)

<a id="ldl:F-065:relationship:O-13-F-065-20"></a>

### O-13-F-065-20

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-065#scenario/F-065-20](#ldl:F-065:scenario:F-065-20)

<a id="ldl:F-065:relationship:O-13-F-065-21"></a>

### O-13-F-065-21

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-065#scenario/F-065-21](#ldl:F-065:scenario:F-065-21)

<a id="ldl:F-065:relationship:O-13-F-065-22"></a>

### O-13-F-065-22

aa-sdlc/framework@1.0.0#policy/O-13 → governs → [F-065#scenario/F-065-22](#ldl:F-065:scenario:F-065-22)

<a id="ldl:F-065:relationship:O-14-F-065-23"></a>

### O-14-F-065-23

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-065#scenario/F-065-23](#ldl:F-065:scenario:F-065-23)

<a id="ldl:F-065:relationship:O-14-F-065-24"></a>

### O-14-F-065-24

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-065#scenario/F-065-24](#ldl:F-065:scenario:F-065-24)

<a id="ldl:F-065:relationship:O-14-F-065-25"></a>

### O-14-F-065-25

aa-sdlc/framework@1.0.0#policy/O-14 → governs → [F-065#scenario/F-065-25](#ldl:F-065:scenario:F-065-25)

<a id="ldl:F-065:relationship:O-15-F-065-26"></a>

### O-15-F-065-26

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-065#scenario/F-065-26](#ldl:F-065:scenario:F-065-26)

<a id="ldl:F-065:relationship:O-15-F-065-27"></a>

### O-15-F-065-27

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-065#scenario/F-065-27](#ldl:F-065:scenario:F-065-27)

<a id="ldl:F-065:relationship:O-15-F-065-28"></a>

### O-15-F-065-28

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-065#scenario/F-065-28](#ldl:F-065:scenario:F-065-28)

<a id="ldl:F-065:relationship:O-15-F-065-29"></a>

### O-15-F-065-29

aa-sdlc/framework@1.0.0#policy/O-15 → governs → [F-065#scenario/F-065-29](#ldl:F-065:scenario:F-065-29)

<a id="ldl:F-065:relationship:O-16-F-065-30"></a>

### O-16-F-065-30

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-065#scenario/F-065-30](#ldl:F-065:scenario:F-065-30)

<a id="ldl:F-065:relationship:O-16-F-065-31"></a>

### O-16-F-065-31

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-065#scenario/F-065-31](#ldl:F-065:scenario:F-065-31)

<a id="ldl:F-065:relationship:O-16-F-065-32"></a>

### O-16-F-065-32

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-065#scenario/F-065-32](#ldl:F-065:scenario:F-065-32)

<a id="ldl:F-065:relationship:O-16-F-065-33"></a>

### O-16-F-065-33

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-065#scenario/F-065-33](#ldl:F-065:scenario:F-065-33)

<a id="ldl:F-065:relationship:O-16-F-065-34"></a>

### O-16-F-065-34

aa-sdlc/framework@1.0.0#policy/O-16 → governs → [F-065#scenario/F-065-34](#ldl:F-065:scenario:F-065-34)

<a id="ldl:F-065:relationship:O-17-F-065-35"></a>

### O-17-F-065-35

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-065#scenario/F-065-35](#ldl:F-065:scenario:F-065-35)

<a id="ldl:F-065:relationship:O-17-F-065-36"></a>

### O-17-F-065-36

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-065#scenario/F-065-36](#ldl:F-065:scenario:F-065-36)

<a id="ldl:F-065:relationship:O-17-F-065-37"></a>

### O-17-F-065-37

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-065#scenario/F-065-37](#ldl:F-065:scenario:F-065-37)

<a id="ldl:F-065:relationship:O-17-F-065-38"></a>

### O-17-F-065-38

aa-sdlc/framework@1.0.0#policy/O-17 → governs → [F-065#scenario/F-065-38](#ldl:F-065:scenario:F-065-38)

<a id="ldl:F-065:relationship:O-18-F-065-39"></a>

### O-18-F-065-39

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-065#scenario/F-065-39](#ldl:F-065:scenario:F-065-39)

<a id="ldl:F-065:relationship:O-18-F-065-40"></a>

### O-18-F-065-40

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-065#scenario/F-065-40](#ldl:F-065:scenario:F-065-40)

<a id="ldl:F-065:relationship:O-18-F-065-41"></a>

### O-18-F-065-41

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-065#scenario/F-065-41](#ldl:F-065:scenario:F-065-41)

<a id="ldl:F-065:relationship:O-18-F-065-42"></a>

### O-18-F-065-42

aa-sdlc/framework@1.0.0#policy/O-18 → governs → [F-065#scenario/F-065-42](#ldl:F-065:scenario:F-065-42)

<a id="ldl:F-065:relationship:O-19-F-065-43"></a>

### O-19-F-065-43

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-065#scenario/F-065-43](#ldl:F-065:scenario:F-065-43)

<a id="ldl:F-065:relationship:O-19-F-065-44"></a>

### O-19-F-065-44

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-065#scenario/F-065-44](#ldl:F-065:scenario:F-065-44)

<a id="ldl:F-065:relationship:O-19-F-065-45"></a>

### O-19-F-065-45

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-065#scenario/F-065-45](#ldl:F-065:scenario:F-065-45)

<a id="ldl:F-065:relationship:O-19-F-065-46"></a>

### O-19-F-065-46

aa-sdlc/framework@1.0.0#policy/O-19 → governs → [F-065#scenario/F-065-46](#ldl:F-065:scenario:F-065-46)

<a id="ldl:F-065:relationship:O-20-F-065-47"></a>

### O-20-F-065-47

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-065#scenario/F-065-47](#ldl:F-065:scenario:F-065-47)

<a id="ldl:F-065:relationship:O-20-F-065-48"></a>

### O-20-F-065-48

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-065#scenario/F-065-48](#ldl:F-065:scenario:F-065-48)

<a id="ldl:F-065:relationship:O-20-F-065-49"></a>

### O-20-F-065-49

aa-sdlc/framework@1.0.0#policy/O-20 → governs → [F-065#scenario/F-065-49](#ldl:F-065:scenario:F-065-49)

<a id="ldl:F-065:relationship:O-25-F-065-50"></a>

### O-25-F-065-50

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-065#scenario/F-065-50](#ldl:F-065:scenario:F-065-50)

<a id="ldl:F-065:relationship:O-25-F-065-51"></a>

### O-25-F-065-51

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-065#scenario/F-065-51](#ldl:F-065:scenario:F-065-51)

<a id="ldl:F-065:relationship:O-25-F-065-52"></a>

### O-25-F-065-52

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-065#scenario/F-065-52](#ldl:F-065:scenario:F-065-52)

<a id="ldl:F-065:relationship:O-25-F-065-53"></a>

### O-25-F-065-53

aa-sdlc/framework@1.0.0#policy/O-25 → governs → [F-065#scenario/F-065-53](#ldl:F-065:scenario:F-065-53)

<a id="ldl:F-065:relationship:O-05-F-065-54"></a>

### O-05-F-065-54

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-065#scenario/F-065-54](#ldl:F-065:scenario:F-065-54)

<a id="ldl:F-065:relationship:O-05-F-065-55"></a>

### O-05-F-065-55

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-065#scenario/F-065-55](#ldl:F-065:scenario:F-065-55)

<a id="ldl:F-065:relationship:O-05-F-065-56"></a>

### O-05-F-065-56

aa-sdlc/framework@1.0.0#policy/O-05 → governs → [F-065#scenario/F-065-56](#ldl:F-065:scenario:F-065-56)

<a id="ldl:F-065:relationship:O-01-F-065-57"></a>

### O-01-F-065-57

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-065#scenario/F-065-57](#ldl:F-065:scenario:F-065-57)

<a id="ldl:F-065:relationship:O-07-F-065-57"></a>

### O-07-F-065-57

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-065#scenario/F-065-57](#ldl:F-065:scenario:F-065-57)

<a id="ldl:F-065:relationship:O-01-F-065-58"></a>

### O-01-F-065-58

aa-sdlc/framework@1.0.0#policy/O-01 → governs → [F-065#scenario/F-065-58](#ldl:F-065:scenario:F-065-58)

<a id="ldl:F-065:relationship:O-07-F-065-58"></a>

### O-07-F-065-58

aa-sdlc/framework@1.0.0#policy/O-07 → governs → [F-065#scenario/F-065-58](#ldl:F-065:scenario:F-065-58)

<a id="ldl:F-065:relationship:O-26-F-065-60"></a>

### O-26-F-065-60

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-60](#ldl:F-065:scenario:F-065-60)

<a id="ldl:F-065:relationship:O-26-F-065-61"></a>

### O-26-F-065-61

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-61](#ldl:F-065:scenario:F-065-61)

<a id="ldl:F-065:relationship:O-26-F-065-64"></a>

### O-26-F-065-64

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-64](#ldl:F-065:scenario:F-065-64)

<a id="ldl:F-065:relationship:O-26-F-065-65"></a>

### O-26-F-065-65

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-65](#ldl:F-065:scenario:F-065-65)

<a id="ldl:F-065:relationship:O-26-F-065-66"></a>

### O-26-F-065-66

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-66](#ldl:F-065:scenario:F-065-66)

<a id="ldl:F-065:relationship:O-26-F-065-67"></a>

### O-26-F-065-67

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-67](#ldl:F-065:scenario:F-065-67)

<a id="ldl:F-065:relationship:O-26-F-065-68"></a>

### O-26-F-065-68

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-68](#ldl:F-065:scenario:F-065-68)

<a id="ldl:F-065:relationship:O-26-F-065-69"></a>

### O-26-F-065-69

aa-sdlc/framework@1.0.0#policy/O-26 → governs → [F-065#scenario/F-065-69](#ldl:F-065:scenario:F-065-69)

<a id="ldl:F-065:relationship:O-21-F-065-70"></a>

### O-21-F-065-70

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-065#scenario/F-065-70](#ldl:F-065:scenario:F-065-70)

<a id="ldl:F-065:relationship:O-21-F-065-71"></a>

### O-21-F-065-71

aa-sdlc/framework@1.0.0#policy/O-21 → governs → [F-065#scenario/F-065-71](#ldl:F-065:scenario:F-065-71)

<a id="ldl:F-065:relationship:O-27-F-065-72"></a>

### O-27-F-065-72

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-065#scenario/F-065-72](#ldl:F-065:scenario:F-065-72)

<a id="ldl:F-065:relationship:O-27-F-065-73"></a>

### O-27-F-065-73

aa-sdlc/framework@1.0.0#policy/O-27 → governs → [F-065#scenario/F-065-73](#ldl:F-065:scenario:F-065-73)

<a id="ldl:F-065:relationship:O-28-F-065-77"></a>

### O-28-F-065-77

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-065#scenario/F-065-77](#ldl:F-065:scenario:F-065-77)

<a id="ldl:F-065:relationship:O-28-F-065-78"></a>

### O-28-F-065-78

aa-sdlc/framework@1.0.0#policy/O-28 → governs → [F-065#scenario/F-065-78](#ldl:F-065:scenario:F-065-78)

<a id="ldl:F-065:relationship:O-29-F-065-79"></a>

### O-29-F-065-79

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-065#scenario/F-065-79](#ldl:F-065:scenario:F-065-79)

<a id="ldl:F-065:relationship:O-29-F-065-80"></a>

### O-29-F-065-80

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-065#scenario/F-065-80](#ldl:F-065:scenario:F-065-80)

<a id="ldl:F-065:relationship:O-29-F-065-81"></a>

### O-29-F-065-81

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-065#scenario/F-065-81](#ldl:F-065:scenario:F-065-81)

<a id="ldl:F-065:relationship:O-29-F-065-82"></a>

### O-29-F-065-82

aa-sdlc/framework@1.0.0#policy/O-29 → governs → [F-065#scenario/F-065-82](#ldl:F-065:scenario:F-065-82)

<a id="ldl:F-065:relationship:O-30-F-065-83"></a>

### O-30-F-065-83

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-83](#ldl:F-065:scenario:F-065-83)

<a id="ldl:F-065:relationship:O-30-F-065-84"></a>

### O-30-F-065-84

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-84](#ldl:F-065:scenario:F-065-84)

<a id="ldl:F-065:relationship:O-30-F-065-85"></a>

### O-30-F-065-85

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-85](#ldl:F-065:scenario:F-065-85)

<a id="ldl:F-065:relationship:O-30-F-065-86"></a>

### O-30-F-065-86

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-86](#ldl:F-065:scenario:F-065-86)

<a id="ldl:F-065:relationship:O-30-F-065-87"></a>

### O-30-F-065-87

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-87](#ldl:F-065:scenario:F-065-87)

<a id="ldl:F-065:relationship:O-30-F-065-88"></a>

### O-30-F-065-88

aa-sdlc/framework@1.0.0#policy/O-30 → governs → [F-065#scenario/F-065-88](#ldl:F-065:scenario:F-065-88)
