@requirements @health @project @F-065
Feature: Project requirements
  What the repository must contain. aa init lays most of these down; /aa-fw-health reports them.

  Background:
    Given I am in a project directory

  @R-05 @required @F-065-01
  Scenario: The project is under source control with a remote
    Given a repository is initialised at the project root
    And it has at least one remote
    When "/aa-fw-health" probes R-05
    Then R-05 is reported as met

  @R-05 @required @F-065-02
  Scenario: The project is not under source control
    Given no repository is initialised at the project root
    When "/aa-fw-health" probes R-05
    Then R-05 is reported as unmet
    And the remedy is for "aa init" or "/aa-fw-init" to initialise a repository with consent
    And the user supplies the remote

  @R-06 @required @F-065-03
  Scenario: A documents folder exists
    Given a documents folder exists at the conventional location or the project config names one
    When "/aa-fw-health" probes R-06
    Then R-06 is reported as met

  @R-06 @required @F-065-04
  Scenario: No documents folder exists
    Given no documents folder exists
    When "/aa-fw-health" probes R-06
    Then R-06 is reported as unmet
    And the remedy is for "aa init" or "/aa-fw-init" to create it

  @R-07 @required @F-065-05
  Scenario: A project config exists
    Given the config file exists at the project root and parses
    When "/aa-fw-health" probes R-07
    Then R-07 is reported as met

  @R-07 @required @F-065-06
  Scenario: No project config exists
    Given no config file exists at the project root
    When "/aa-fw-health" probes R-07
    Then R-07 is reported as unmet
    And the remedy is for "aa init" to create it from the merged scopes

  @R-08 @recommended @F-065-07
  Scenario: Ticket reference conventions are defined
    Given the project config or the ticket system defines a ticket reference pattern
    When "/aa-fw-health" probes R-08
    Then R-08 is reported as met

  @R-08 @recommended @F-065-08
  Scenario: No ticket reference convention is defined
    Given neither the project config nor the ticket system defines a pattern
    When "/aa-fw-health" probes R-08
    Then R-08 is reported as unmet
    And the remedy is for "aa init" to write a default pattern into the project config

  @R-16 @required @T-12 @F-065-09
  Scenario: A features folder exists
    Given a features folder exists at the conventional location or the project config names one
    When "/aa-fw-health" probes R-16
    Then R-16 is reported as met

  @R-16 @required @T-12 @F-065-10
  Scenario: No features folder exists
    Given no features folder exists
    When "/aa-fw-health" probes R-16
    Then R-16 is reported as unmet
    And the report says requirements cannot be captured as the source of truth until it exists
    And the remedy is for "aa init" or "/aa-fw-init" to create it

  @R-22 @required @O-09 @F-065-11
  Scenario: The repository maps to one ticket project
    Given the merged config names exactly one ticket project
    And the tickets referenced in recent branches and commits resolve within it
    When "/aa-fw-health" probes R-22
    Then R-22 is reported as met

  @R-22 @required @O-09 @F-065-12
  Scenario: The repository names no ticket project
    Given the merged config has no ticket project
    When "/aa-fw-health" probes R-22
    Then R-22 is reported as unmet
    And the remedy is for "aa init" to ask for the project and write it

  @R-22 @required @O-09 @F-065-13
  Scenario: The repository references tickets in more than one project
    Given the config names one ticket project
    And branches or commits reference tickets in a different project
    When "/aa-fw-health" probes R-22
    Then R-22 is reported as unmet
    And the report lists the foreign references
    And the remedy is for "/aa-fw-init" to help relink them to tickets in the configured project

  @R-23 @required @O-10 @F-065-14
  Scenario: Every sized ticket carries the thinking behind its size
    Given a sample of sized tickets in the configured project
    And each has written implementation thinking on the ticket at a depth that matches its stakes
    And each size cites that reasoning as its basis
    When "/aa-fw-health" probes R-23
    Then R-23 is reported as met

  @R-23 @required @O-10 @F-065-15
  Scenario: A ticket carries a size but no implementation thinking
    Given a sized ticket in the configured project has no written thought about how it will be built
    When "/aa-fw-health" probes R-23
    Then R-23 is reported as unmet
    And the report lists the ticket
    And the remedy is for the user to write down how it will be built and re-size it, or clear the size

  @R-23 @required @O-10 @F-065-16
  Scenario: A size does not cite its reasoning
    Given a sized ticket in the configured project has implementation thinking on it
    But the size does not cite it
    When "/aa-fw-health" probes R-23
    Then R-23 is reported as unmet
    And the report says the size is not linked to its basis
    And the remedy is for the user to cite the reasoning from the size, or re-size from it

  @R-26 @recommended @O-12 @F-065-17
  Scenario: The local end-to-end environment is defined as code
    Given a container definition or composition for the system and its dependencies exists in the repository
    And "test" with the e2e tier starts it
    And the development environment configuration names any dependency reached outside it
    When "/aa-fw-health" probes R-26
    Then R-26 is reported as met

  @R-26 @recommended @O-12 @F-065-18
  Scenario: No local end-to-end environment is defined
    Given no container definition for the system and its dependencies exists in the repository
    When "/aa-fw-health" probes R-26
    Then R-26 is reported as unmet
    And the report says the e2e tier depends on an environment the repository does not describe
    And the remedy is for "/aa-dev-setup-environment" to write one

  @R-26 @recommended @O-12 @F-065-19
  Scenario: A dependency is reached outside the containers without being recorded
    Given the e2e tier reaches a dependency that is not in the container definitions
    And the development environment configuration does not name it
    When "/aa-fw-health" probes R-26
    Then R-26 is reported as unmet
    And the report names the dependency
    And the remedy is for the user to containerise it or record it as reached in a shared environment

  @R-27 @required @O-13 @F-065-20
  Scenario: Refined tickets record their revision and started tickets record their check
    Given a sample of ready tickets in the configured project each record a repository revision
    And a sample of in-progress tickets each record a currency check made at or after work started
    And each check names what changed and whether the scenarios and plan still hold
    When "/aa-fw-health" probes R-27
    Then R-27 is reported as met

  @R-27 @required @O-13 @F-065-21
  Scenario: A ready ticket records no revision
    Given a ready ticket in the configured project records no repository revision
    When "/aa-fw-health" probes R-27
    Then R-27 is reported as unmet
    And the report lists the ticket
    And the remedy is for "/aa-rf-refine-ticket" or "/aa-ip-plan-implementation" to record the revision the next time it runs

  @R-27 @required @O-13 @F-065-22
  Scenario: Work started on a ticket with no currency check
    Given an in-progress ticket in the configured project records a revision
    But it records no check of that revision against the head at the time work started
    When "/aa-fw-health" probes R-27
    Then R-27 is reported as unmet
    And the report says the ticket may be building against a repository that has moved
    And the remedy is for the user to run the check now and record it

  @R-28 @required @O-14 @F-065-23
  Scenario: Commits follow the configured Conventional Commits format
    Given the merged config has a commit pattern and a list of allowed types
    And a sample of recent commits on the default branch parse against them
    When "/aa-fw-health" probes R-28
    Then R-28 is reported as met

  @R-28 @required @O-14 @F-065-24
  Scenario: The config names no commit format
    Given the merged config has no commit pattern or no list of types
    When "/aa-fw-health" probes R-28
    Then R-28 is reported as unmet
    And the remedy is for "aa init" to write the default pattern and types

  @R-28 @required @O-14 @F-065-25
  Scenario: Commits on the default branch do not conform
    Given the merged config names the commit format
    And recent commits on the default branch do not parse against it
    When "/aa-fw-health" probes R-28
    Then R-28 is reported as unmet
    And the report lists the non-conforming commits
    And the report says prepare-release cannot derive notes or a version from them
    And the remedy names a commit-message hook where the target supports hooks

  @R-29 @required @O-15 @F-065-26
  Scenario: Every mock-up names the scenarios it renders
    Given a sample of mock-ups linked from tickets and pages each name the scenarios they render
    And those scenarios exist in the features folder
    And no scenario in the feature files cites an image or design file as its source
    When "/aa-fw-health" probes R-29
    Then R-29 is reported as met

  @R-29 @required @O-15 @F-065-27
  Scenario: A mock-up names no scenario
    Given a mock-up linked from a ticket names no scenario
    When "/aa-fw-health" probes R-29
    Then R-29 is reported as unmet
    And the report lists the mock-up and the ticket
    And the remedy is for "/aa-ux-prototype" to regenerate it from the ticket's scenarios or record the scenarios it renders

  @R-29 @required @O-15 @F-065-28
  Scenario: A scenario was written from a picture
    Given a scenario in the feature files cites a screenshot or design file as its source
    When "/aa-fw-health" probes R-29
    Then R-29 is reported as unmet
    And the report names the scenario
    And the remedy is for "/aa-ba-discover" to write the goals the picture implies and record what it does not show as questions

  @R-29 @required @O-15 @F-065-29
  Scenario: The project has no user interface
    Given the project has no user interface and no mock-ups
    When "/aa-fw-health" probes R-29
    Then R-29 is reported as not applicable

  @R-30 @required @O-16 @F-065-30
  Scenario: The repository holds everything needed to build and operate the software
    Given a configuration template exists for each environment the infrastructure names
    And no template contains a secret value
    And the migrations live in the repository and a script in it applies them
    And the pipeline, infrastructure, container, and alert definitions are in the repository
    And the documents folder holds a runbook for every manual operation
    And the development environment configuration names how each secret is obtained
    When "/aa-fw-health" probes R-30
    Then R-30 is reported as met

  @R-30 @required @O-16 @F-065-31
  Scenario: An environment has no configuration template
    Given the infrastructure names an environment that has no configuration template in the repository
    When "/aa-fw-health" probes R-30
    Then R-30 is reported as unmet
    And the report names the environment
    And the remedy is for the user to commit a template with every key named and no secret values

  @R-30 @required @O-16 @F-065-32
  Scenario: Migrations are applied from outside the repository
    Given the schema is changed by scripts that are not in the repository
    When "/aa-fw-health" probes R-30
    Then R-30 is reported as unmet
    And the report says the schema cannot be reproduced from a fresh clone
    And the remedy is for the user to commit the migrations and a script that applies them

  @R-30 @required @O-16 @F-065-33
  Scenario: A manual operation has no runbook in the repository
    Given a manual operation is documented only in the knowledge base or nowhere
    When "/aa-fw-health" probes R-30
    Then R-30 is reported as unmet
    And the report names the operation
    And the remedy is for "/aa-ops-setup-infrastructure" to write the runbook in the documents folder

  @R-30 @required @O-16 @F-065-34
  Scenario: A secret value is committed
    Given a file in the repository contains a secret value rather than a placeholder
    When "/aa-fw-health" probes R-30
    Then R-30 is reported as unmet
    And the report names the file but never the value
    And the remedy is for "/aa-sec-maintain-security" to rotate the secret and replace it with a placeholder

  @R-31 @required @O-17 @F-065-35
  Scenario: Commits are the user's, one change each
    Given no commit on the default branch has an agent identity as author or committer
    And no commit carries a trailer or body line attributing it to an agent
    And a sample of recent commits each touch one concern and reference one ticket
    When "/aa-fw-health" probes R-31
    Then R-31 is reported as met

  @R-31 @required @O-17 @F-065-36
  Scenario: A commit was made under an agent identity
    Given a commit on the default branch has an agent as author or committer
    When "/aa-fw-health" probes R-31
    Then R-31 is reported as unmet
    And the report lists the commit
    And the remedy is for "aa setup" to configure the target to use the user's identity and never commit unasked

  @R-31 @required @O-17 @F-065-37
  Scenario: A commit carries an agent attribution
    Given a commit on the default branch has a trailer or body line naming an agent as author or generator
    When "/aa-fw-health" probes R-31
    Then R-31 is reported as unmet
    And the report lists the commit
    And the remedy names a commit-message hook where the target supports hooks

  @R-31 @required @O-17 @F-065-38
  Scenario: A commit bundles several concerns
    Given a recent commit touches two unrelated concerns or references two tickets
    When "/aa-fw-health" probes R-31
    Then R-31 is reported as unmet
    And the report lists the commit and names guidance G-39

  @R-32 @required @O-18 @F-065-39
  Scenario: Decision records form one numbered, immutable sequence
    Given the decision record location the project config names exists
    And it holds a contiguous numbered sequence of dated records
    And a sample of records each state context, options, decision, and consequences
    And history shows no content change to an accepted record other than a superseded-by link
    When "/aa-fw-health" probes R-32
    Then R-32 is reported as met

  @R-32 @required @O-18 @F-065-40
  Scenario: No decision record location exists
    Given neither the documents folder nor the project config provides a decision record location
    When "/aa-fw-health" probes R-32
    Then R-32 is reported as unmet
    And the remedy is for "aa init" to create the folder with a template and record 0001

  @R-32 @required @O-18 @F-065-41
  Scenario: A record is missing a section or a number
    Given a decision record has no options section or no number in the sequence
    When "/aa-fw-health" probes R-32
    Then R-32 is reported as unmet
    And the report names the record and what it lacks

  @R-32 @required @O-18 @F-065-42
  Scenario: An accepted record was edited
    Given history shows the content of an accepted decision record changed after acceptance
    And the change is not a superseded-by link
    When "/aa-fw-health" probes R-32
    Then R-32 is reported as unmet
    And the report names the record and the change
    And the remedy is to restore the record and write a new one that supersedes it

  @R-33 @required @O-19 @F-065-43
  Scenario: Every change traces to its purpose in both directions
    Given a sample of recent commits each reference a ticket that resolves in the configured project
    And each such ticket links to at least one scenario, decision record, or page
    And each linked scenario carries the ticket tag
    And each ticket links back to its commits or merge request
    When "/aa-fw-health" probes R-33
    Then R-33 is reported as met

  @R-33 @required @O-19 @F-065-44
  Scenario: A commit references no ticket
    Given a recent commit on the default branch references no ticket
    When "/aa-fw-health" probes R-33
    Then R-33 is reported as unmet
    And the report lists the commit
    And the remedy is for the user to create or name the ticket, and names a commit-message hook where the target supports hooks

  @R-33 @required @O-19 @F-065-45
  Scenario: A ticket has no purpose behind it
    Given a ticket referenced by recent commits links to no scenario, decision record, or page
    When "/aa-fw-health" probes R-33
    Then R-33 is reported as unmet
    And the report lists the ticket
    And the remedy is for the user to link the scenario it satisfies or write the decision record that explains it

  @R-33 @required @O-19 @F-065-46
  Scenario: The chain is broken on the way back
    Given a scenario is linked from a ticket but carries no ticket tag
    When "/aa-fw-health" probes R-33
    Then R-33 is reported as unmet
    And the report names the scenario and cites guidance G-19

  @R-34 @required @O-20 @F-065-47
  Scenario: Every component in the architecture is required by something
    Given the system architecture document maps each component, boundary, and extension point to a scenario or a decision record
    And no entry is unmapped
    When "/aa-fw-health" probes R-34
    Then R-34 is reported as met

  @R-34 @required @O-20 @F-065-48
  Scenario: A component serves no scenario
    Given the architecture names an extension point that maps to no scenario and no decision record
    When "/aa-fw-health" probes R-34
    Then R-34 is reported as unmet
    And the report names the entry
    And the remedy is for "/aa-ta-architect" to remove it or for "/aa-ta-decide" to record why it stays

  @R-34 @required @O-20 @F-065-49
  Scenario: The architecture has not been written yet
    Given "/aa-ta-architect" has not run and no architecture document exists
    When "/aa-fw-health" probes R-34
    Then R-34 is reported as not applicable

  @R-39 @required @O-25 @F-065-50
  Scenario: Environment and functional settings are kept apart
    Given an environment template exists for each named environment and they share one key set
    And every environment key differs in value between at least two environments or is a credential placeholder
    And the application configuration contains no endpoint, connection string, resource name, or credential key
    And no key appears in both places
    When "/aa-fw-health" probes R-39
    Then R-39 is reported as met

  @R-39 @required @O-25 @F-065-51
  Scenario: A functional setting is in an environment file
    Given a timeout or limit appears in the environment templates with the same value in every environment
    And no decision record explains it
    When "/aa-fw-health" probes R-39
    Then R-39 is reported as unmet
    And the report names the key and says it belongs in the application configuration
    And the remedy is for "/aa-dev-setup-environment" to move it

  @R-39 @required @O-25 @F-065-52
  Scenario: An environment setting is in the application configuration
    Given a connection string or endpoint appears in the committed application configuration
    When "/aa-fw-health" probes R-39
    Then R-39 is reported as unmet
    And the report names the key and says it belongs in the environment file for each environment
    And the remedy is to move it to the environment templates as a key with a placeholder

  @R-39 @required @O-25 @F-065-53
  Scenario: A key lives in both places
    Given the same key appears in the application configuration and in an environment template
    When "/aa-fw-health" probes R-39
    Then R-39 is reported as unmet
    And the report names the key and asks which kind of setting it is

  @R-18 @required @O-05 @F-065-54
  Scenario: The repository follows the conventional structure
    Given the documents, features, scripts, source, and tests folders exist at the root
    And the source folder has one subfolder per project
    When "/aa-fw-health" probes R-18
    Then R-18 is reported as met

  @R-18 @required @O-05 @F-065-55
  Scenario: The repository maps an existing layout to the convention
    Given the repository predates the framework and uses different folder names
    And the project config maps each conventional folder to its equivalent
    When "/aa-fw-health" probes R-18
    Then R-18 is reported as met
    And the report shows the mapping

  @R-18 @required @O-05 @F-065-56
  Scenario: The repository does not follow the conventional structure
    Given a conventional folder is missing and the project config does not map it
    When "/aa-fw-health" probes R-18
    Then R-18 is reported as unmet
    And the report names the missing folders
    And the remedy is for "aa init" to create them or "/aa-fw-init" to propose a mapping

  @R-40 @recommended @O-01 @O-07 @F-065-57
  Scenario: Every scenario is named by a test
    Given every scenario id in the features folder appears in at least one automated test
    When "/aa-fw-health" probes R-40
    Then R-40 is reported as met
    And the report gives the count of scenarios covered and the total

  @R-40 @recommended @O-01 @O-07 @F-065-58
  Scenario: Some scenarios are named by no test
    Given a scenario id in the features folder appears in no automated test
    When "/aa-fw-health" probes R-40
    Then R-40 is reported as unmet
    And the report lists the uncovered scenario ids with their features
    And the remedy is "/aa-qa-generate-tests" with those ids

  @R-40 @recommended @F-065-59
  Scenario: Scenarios proven another way are not counted as gaps
    Given the development environment configuration records that some features are executed directly or reviewed as contracts
    When "/aa-fw-health" probes R-40
    Then those scenarios are reported as not applicable, citing the configuration
    And the remaining scenarios are counted as usual

  @R-41 @required @O-26 @F-065-60
  Scenario: The ticket kinds and states are mapped to the ticket system
    Given the project config maps every ticket kind and life-cycle state
    And reading the ticket project finds each mapped issue type and workflow state
    When "/aa-fw-health" probes R-41
    Then R-41 is reported as met

  @R-41 @required @O-26 @F-065-61
  Scenario: A mapped state does not exist in the ticket system
    Given the project config maps the state In review to a name the ticket project's workflow does not have
    When "/aa-fw-health" probes R-41
    Then R-41 is reported as unmet
    And the report names the state and the missing name
    And the remedy is "/aa-fw-init", which matches the mapping to the ticket system with the user

  @R-43 @required @O-26 @AA-1 @F-065-64
  Scenario: The ticket project can carry the life cycle
    Given the project config maps every ticket kind and life-cycle state (R-41)
    And the ticket project's workflow and board are this project's alone
    And reading the ticket project's workflow finds seven distinct states for the seven life-cycle states
    And the workflow lets a ticket move from each state to the next, and back from In review to In progress
    And an epic can be the parent of a story and a story the parent of a task
    And where the project has a board of its own, every mapped state has a place on it
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as met

  @R-43 @required @O-26 @AA-1 @F-065-65
  Scenario: Two life-cycle states share one workflow state
    Given the ticket project's workflow has only three states, such as a new board's default
    And the workflow is this project's alone
    And the project config maps Refined and Planned to the same state
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as unmet
    And the report names the life-cycle states that share a workflow state
    And the remedy is "/aa-fw-init", which proposes the missing states for the ticket project

  @R-43 @required @O-26 @F-065-66
  Scenario: The workflow cannot make a move a step makes
    Given the ticket project's workflow has no way to move a ticket from Planned to In progress
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as unmet
    And the report names the move and the step that makes it
    And the remedy is "/aa-fw-init"

  @R-43 @required @O-26 @F-065-67
  Scenario: A ticket kind cannot hold its children
    Given the ticket project cannot make a story the child of an epic
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as unmet
    And the report names the kinds and the missing parent link

  @R-43 @required @O-26 @F-065-68
  Scenario: The board hides a state
    Given the ticket project's board has no place for the state In review is mapped to
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as unmet
    And the report names the state a ticket would disappear into

  @R-43 @required @O-26 @T-10 @F-065-69
  Scenario: The configuration can be read but not changed by this user
    Given the ticket project is misconfigured and the user cannot administer it
    When "/aa-fw-health" probes R-43
    Then R-43 is reported as unmet
    And the remedy lists each change for the ticket project's administrator to make

  @R-44 @required @O-21 @F-065-70
  Scenario: The project names a tool for every category it needs
    Given the project config lists its tools, each with a category, a minimum version, and a command that checks it
    And there is a shell for the root scripts, a source control client, and a connector for the ticket system and the knowledge base
    And for each language in the project there is a build toolchain, a package manager, a formatter, and a static analyser
    And there is a tool that runs the feature files
    When "/aa-fw-health" probes R-44
    Then R-44 is reported as met

  @R-44 @required @O-21 @F-065-71
  Scenario: A category has no tool
    Given the project has C# code and the project config lists no formatter for C#
    When "/aa-fw-health" probes R-44
    Then R-44 is reported as unmet
    And the report names the language and the category
    And the remedy is "/aa-fw-init", which proposes tools for the user to choose from

  @R-42 @recommended @O-27 @T-14 @F-065-72
  Scenario: The project's root page has the six sections
    Given the project config names the project's root page in the knowledge base
    And each of the six sections is a page under it, by its own name or its mapped name
    When "/aa-fw-health" probes R-42
    Then R-42 is reported as met
    And no page outside the project's root is read

  @R-42 @recommended @O-27 @T-14 @F-065-73
  Scenario: A section is missing under the project's root
    Given the project's root page has no Operations section under any mapped name
    When "/aa-fw-health" probes R-42
    Then R-42 is reported as unmet
    And the remedy is "/aa-fw-init", which offers to create the missing sections under the project's root and never restructures a shared space

  @R-46 @required @T-12 @F-065-74
  Scenario: Every feature file was pulled from its page
    Given every feature file carries a provenance header, matches its checksum, and is generated by a page
    When "/aa-fw-health" probes R-46
    Then R-46 is reported as met

  @R-46 @required @T-12 @F-065-75
  Scenario: A feature file was edited in the repository
    Given a feature file whose body no longer matches its checksum, or that has no provenance header
    When "/aa-fw-health" probes R-46
    Then R-46 is reported as unmet
    And the report names each file
    And the remedy is to change the page and pull it, or to seed pages from feature files that predate the knowledge base

  @R-43 @required @T-14 @F-065-76
  Scenario: A shared ticket workflow is changed only by its owner
    Given the ticket project's workflow is shared with other projects
    And it cannot carry the life cycle
    When "/aa-fw-init" continues
    Then it names each change for the workflow's owner and makes none of them itself unless the owner has consented

  @R-48 @required @O-28 @F-065-77
  Scenario: The product has doctrines
    Given the Overview section under the project's knowledge root has a doctrines page
    And the page holds a mission, who the product is for, at least one D-nn doctrine, and a list of non-goals
    When "/aa-fw-health" probes R-48
    Then R-48 is reported as met

  @R-48 @required @O-28 @F-065-78
  Scenario: The product has no doctrines
    Given the Overview section under the project's knowledge root has no doctrines page, or one with no D-nn doctrine
    When "/aa-fw-health" probes R-48
    Then R-48 is reported as unmet
    And the steps that check against the doctrines are listed as depending on it
    And the remedy is "/aa-fw-init", which drafts the doctrines with the user

  @R-49 @required @O-29 @AP-413 @F-065-79
  Scenario: The default full-suite policy is met
    Given testing.fullSuite or its mode is absent, or mode is per-branch
    When "/aa-fw-health" probes R-49
    Then R-49 is reported as met with the per-branch default named

  @R-49 @required @O-29 @AP-413 @F-065-80
  Scenario: A complete checkpoint policy is met
    Given testing.fullSuite.mode is checkpoint
    And the policy names an integration branch and at least one checkpointBefore event
    And perMerge includes build, lint, smoke and changed-components and any backstop has positive integer bounds
    When "/aa-fw-health" probes R-49
    Then R-49 is reported as met with the configured policy named

  @R-49 @required @O-29 @AP-413 @F-065-81
  Scenario: A checkpoint policy without events is unmet
    Given testing.fullSuite.mode is checkpoint but checkpointBefore is missing or empty
    When "/aa-fw-health" probes R-49
    Then R-49 is reported as unmet with testing.fullSuite.checkpointBefore named
    And the remedy is "/aa-fw-init", which offers to name the events with the user or restore per-branch
    And health changes nothing and never silently treats the policy as per-branch

  @R-49 @required @O-29 @AP-413 @F-065-82
  Scenario: A malformed checkpoint policy is unmet
    Given a full-suite policy has an unknown mode, no integration branch, a missing mandatory perMerge gate or an invalid backstop
    When "/aa-fw-health" probes R-49
    Then R-49 is reported as unmet with the invalid keys named
    And the remedy is "/aa-fw-init", which offers to correct the policy with the user

  @R-50 @required @O-30 @AA-1 @F-065-83
  Scenario: The shared ticket project's mark is selected by its filter
    Given the merged config sets conventions.ticket.filter to select this project's tickets
    And conventions.ticket.mark names fields that every one of the filter's conditions covers
    And every ticket referenced in recent branches and commits is among those the filter selects
    When "/aa-fw-health" probes R-50
    Then R-50 is reported as met

  @R-50 @required @O-30 @AA-1 @F-065-84
  Scenario: A shared ticket project has a filter but no mark
    Given the merged config sets conventions.ticket.filter
    And it has no conventions.ticket.mark
    When "/aa-fw-health" probes R-50
    Then R-50 is reported as unmet
    And the remedy is "/aa-fw-init", which agrees the mark with the user and checks it against the filter

  @R-50 @required @O-30 @AA-1 @F-065-85
  Scenario: The filter does not select what the mark sets
    Given the filter selects tickets by one component
    And the mark sets only a label
    When "/aa-fw-health" probes R-50
    Then R-50 is reported as unmet
    And the report names the field the filter does not select on
    And health creates no ticket to test the mark

  @R-51 @R-43 @required @O-30 @AA-1 @F-065-86
  Scenario: A shared workflow that merges states meets the minimum
    Given the ticket project is shared with others and its owner keeps a workflow with To Do, In Progress and Done
    And the project config maps New, Refined and Planned to To Do, In progress, In review and Accepted to In Progress, and Done to Done
    And the workflow can move a ticket from To Do to In Progress and from In Progress to Done
    And an epic can be the parent of a story
    When "/aa-fw-health" probes R-43 and R-51
    Then R-51 is reported as met
    And R-43 is reported as unmet at the recommended level, naming the states that share a workflow state
    And the shared board is not checked

  @R-51 @required @O-30 @AA-1 @F-065-87
  Scenario: New and In progress share one workflow state
    Given the project config maps New and In progress to the same workflow state
    When "/aa-fw-health" probes R-51
    Then R-51 is reported as unmet
    And the report says no step can tell whether work on a ticket has started

  @R-51 @required @O-30 @AA-1 @F-065-88
  Scenario: Merged life-cycle states are not next to each other
    Given the project config maps Refined and In review to one workflow state and Planned to another
    When "/aa-fw-health" probes R-51
    Then R-51 is reported as unmet
    And the report names the life-cycle states that break the order
