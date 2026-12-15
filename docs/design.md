# AA-SDLC SDK: Design

The [SDK trial](decisions/0023-ldl-requirements.md) and
[installed project proposal](decisions/0024-opt-in-ldl.md) scope the page workflow
below. Projects opting into LDL use one versioned authoring tree and two generated
views. The delivery system owns work state and external review evidence.

**Status:** working draft, under active brainstorming. Last updated 2026-09-21.

This document captures the design decisions made so far for the AA-SDLC SDK. It is deliberately
opinionated where a decision has been made and explicit where one has not. See
[Open questions](#12-open-questions) at the end.

## 1. What this is

AA-SDLC (Agent Assisted Software Development Life Cycle) started as a methodology published at
aasdlc.com. The SDK is the concrete implementation of that methodology as a set of agent skills
and commands. The methodology says *what* a well-run agent-assisted project produces at each step
and *why*. The SDK gives an agent the *how*.

The relationship is one-directional: the skills implement the methodology, the methodology does
not depend on the skills. The website pivots to lead with the SDK and keep the methodology as the
backing reference.

**Naming.** The brand is **AA-SDLC**, the npm package and repository are `aa-sdlc`, the CLI is
`aa`, and every in-agent command is `/aa-<code>-<step>`. The website domain stays aasdlc.com.

**Delivery.** The SDK ships as an npm package. Installing it globally provides the `aa` CLI,
which drives all framework tooling: installing skills and commands into a target, updating,
and managing plugins. `aa setup` bootstraps the machine and is the main verb; `aa init`
bootstraps a repository.

```
npm install -g aa-sdlc
aa setup                          # once per machine
cd c:\dev\myproject
aa init                           # once per repository

# or, without changing directory
aa init -path c:\dev\myproject
```

Health is deliberately not a CLI verb. It belongs to the agent alone, as `/aa-fw-health`.

Reference projects the SDK is deliberately similar to:

- **BMAD-METHOD** (bmad-code-org): whole-lifecycle coverage, installer, multi-IDE targeting,
  expansion packs.
- **superpowers** (obra): small, sharp behavioural skills, a meta skill that routes to them, and
  a plugin-style install.

## 2. Tenets and vocabulary

The principles that govern the SDK's design are the **tenets**, kept in [tenets.md](tenets.md)
and cited by ID (T-01 to T-14). The terms used throughout are defined in
[vocabulary.md](vocabulary.md). In one line: tenets govern everything; **disciplines** group
skills by kind of work; a **process** is an ordered set of **steps** toward a goal; each step is
delivered as a **skill** and invoked by a **command**; **guidance** is the specific advice
attached to a step or process; a **requirement** is what a step or its guidance needs in order
to be performed. Guidance not yet attached to a step is tracked in [guidance.md](guidance.md);
requirements are registered in [requirements.md](requirements.md). The SDK authors them
in [LDL](../ldl/README.md) and generates its feature files and review pages.

The framework is opinionated, and its **opinions** are stated up front in
[opinions.md](opinions.md), in seven groups with the ids listed there and in the README. The
three systems: source control, a ticket system, and a knowledge repository hold the state, one
ticket project per repository, one structure for every knowledge base. The shape of a repository: one layout, four root scripts, three
test tiers, everything needed to build and operate it versioned. Requirements: Gherkin is the
source of truth, goals before mock-ups, the simplest design that meets the scenarios, every
requirement checked against the product's doctrines. Tickets:
five kinds and one life cycle moved by the steps, a size is grounded in implementation thinking,
a waiting ticket is re-checked against the repository, a ticket project shared with others is
held to a minimum with merged states read from evidence (O-30). Commits and history: Conventional Commits, small, explicitly authorized by the user, traceable, with
dependencies changed through the package manager. The delivery path: every pipeline step runs
locally, end-to-end tests run against containers, one artifact is promoted, environment
settings live apart from functional ones, full-suite branch finish by default with opt-in
integration-branch checkpoints (O-29). Practice: Development proves and Testing goes
beyond, decisions are records, conventions are enforced by tools, tests are deterministic.

## 3. Architecture

### 3.1 Disciplines

Skills are grouped by discipline, the kind of work they perform. Current disciplines:

| Discipline | id | code | Kind of work |
|------------|----|------|--------------|
| Business Analysis | `business-analysis` | `ba` | discovering, capturing, and validating what the business needs; user acceptance |
| Product Management | `product-management` | `pd` | roadmap, prioritisation, feedback analysis, deciding what to build next |
| UX Design | `ux-design` | `ux` | user research, mockups, prototypes, interaction review |
| Technical Analysis | `technical-analysis` | `ta` | architecture, technology choices, decision records |
| Refinement | `refinement` | `rf` | turning requirements into a well-formed, prioritised backlog of tickets |
| Implementation Planning | `implementation-planning` | `ip` | planning how a single ticket will be built before building it |
| Development | `development` | `dev` | building, reviewing, and merging code, and proving scenarios at justified tiers with early real integration (O-08) |
| Testing | `testing` | `qa` | making the test suite as comprehensive as is reasonable: beyond the stated requirement, to find gaps in understanding and in user interaction (O-08) |
| Security | `security` | `sec` | threat modelling, security testing, dependency and secret hygiene, compliance maintenance |
| Documentation | `documentation` | `doc` | keeping the knowledge base and repo docs true |
| Release Management | `release-management` | `rel` | versioning, release notes, change coordination, go/no-go, deployment to production, rollback |
| Operations | `operations` | `ops` | infrastructure, pipelines, observability, production validation |
| Support | `support` | `sup` | incident triage, incident response, user-facing follow-up |
| Project Management | `project-management` | `pm` | coordination and retrospectives |

Every discipline has a short code, two characters where a natural one exists and three where
readability wins (`dev`, `sec`, `doc`, `rel`, `ops`, `sup`). The code is the middle segment of
every command in that discipline: `/aa-qa-generate-tests`, `/aa-dev-implement`,
`/aa-rel-release`. The framework itself has the code `fw`, so its own commands are
`/aa-fw-health`, `/aa-fw-init`, `/aa-fw-whatsnext`, and `/aa-fw-extend`. The one exception is an
internal step, run only in the aa-sdlc repository: the authoring commands are `/aa-internal-new-*`
(decision record 0017). Plugins reuse the code of the discipline they extend.

Fourteen is deliberately more than a small team has people for. A discipline is a kind of
work, not a headcount (T-13): a solo developer on a personal project and a fifteen-person team
with distinct roles run the same steps and produce the same artifacts, and differ only in who
performs which discipline. What matters is that every common kind of work has a named home, so
its steps and guidance have somewhere to live and `/aa-fw-health` has something to report coverage
against.

### 3.2 Processes and steps

A step is one self-contained unit of work in one discipline. It produces named artifacts with the
acceptance criteria from the methodology and records its outcome on the anchor ticket. Every step
has a skill and a command, and every step runs standalone (T-03).

A process is an ordered set of steps toward a goal, drawn from any disciplines. The methodology's
six phases are the core processes. Smaller processes ("deliver a ticket", "ship a release") are
expected, and plugins may add more. Processes are defined as data in `src/aa-sdlc/workflow/`.

### 3.3 Guidance

Guidance is the specific, actionable advice on how best to perform a step or process. It is
written against tool categories only (T-01) and cited by ID. A step's own guidance is written
verbatim in its skill; the guidance sets many steps share live once, one file per set, in the
`aa-guidance` folder installed beside the skills, and each skill names the sets it reads with
their path (decision record 0012). Process guidance lives in the process definition. Both the
set files and the skills' Guidance sections are generated from the workflow data and
`docs/guidance.md` by `scripts/Sync-SkillGuidance.ps1`, and the unit tier fails when either is
stale. Guidance replaces the earlier idea of separate "discipline skills" for behaviour: the
behaviour is attached where it applies rather than held in a parallel layer.

### 3.4 Meta skill

`aa-sdlc` (working name): explains the SDK to the agent, describes the disciplines and processes
at a glance, and routes to the right step for the task at hand. Modelled on superpowers'
`using-superpowers`.

### 3.5 Requirements

Guidance is written at the category level, so it can name a capability the project does not
have. Rather than leave the agent to discover that gap mid-step, anything that depends on a
capability declares it as a **requirement** (T-11). Requirements are registered in
[requirements.md](requirements.md) in four kinds:

| Kind | What it covers | Examples |
|------|----------------|----------|
| environment | what the agent can reach | source control, a ticket system, a knowledge base, code execution |
| project | what the repository contains | under source control with a remote, a documents folder, an AA-SDLC config |
| tooling | what the project supplies | a formatter per language, a build command, a test runner |
| coverage | what skills are in scope | every major technology in the stack has a skill in scope |

Each has a level (required, recommended, informational), a plain-language detection method, and
a remedy. Skills list their requirements in `SKILL.md` frontmatter; plugins add their own and may
name tools.

The framework's requirements are themselves feature files (T-12): `features/requirements/`
holds one scenario pair per requirement describing how `/aa-fw-health` detects it as met or unmet
and what the remedy is, and `features/cli/` and `features/agent/` describe each verb and
command. The registry tables index those files and defer to them.

### 3.5a Requirements as Gherkin, and the three-way link

Every project using the framework keeps its requirements as feature files in the repository,
and those files are the source of truth for what the software must do (T-12, O-01). Each
scenario is tagged with its anchor ticket, and each feature names its knowledge base page. The
tooling maintains the relationship in every direction:

| Change made in | The tooling |
|----------------|-------------|
| the feature file | updates the ticket's acceptance criteria and the knowledge base page, and records the change on the ticket |
| the ticket alone | reports a conflict with the feature file and lets the user decide; never rewrites either side |
| the knowledge base page alone | reports a conflict with the feature file and lets the user decide; never rewrites either side |

The steps that own this are `discover` and `refine-requirements` (write scenarios),
`plan-work` (link scenarios to tickets), `generate-tests` (scenarios become the business-facing
tests), and `maintain-docs` (keep the pages aligned). The ticket system stays the truth for
work state and the knowledge base for decisions; feature files are the truth for requirements.

### 3.6 Health and init

`/aa-fw-health` aggregates every requirement declared by the installed skills, plugins, and
processes, probes each one, and reports which are met, unmet, or not applicable, and what
depends on each. It also reports the install itself: scope, version, target, skills and
commands present, update available. It never blocks and never changes anything (T-10).

`/aa-fw-init` bootstraps a project. It runs health, then fixes the unmet requirements it can fix
(initialise the repository, create the documents folder, write the project config, set default
conventions) with the user's consent, lists the ones it cannot (a missing formatter, an
uncovered technology) with the available remedies, and re-runs health. It is the first thing
`aa init` tells the user to run in their agent. Helping a project get bootstrapped is a core job of the
framework, not an afterthought.

Health exists only inside the agent. The probes that matter most (can the agent actually reach
the ticket system, the knowledge base, and source control; which skills are in its scope) can
only be performed by the agent, so a CLI health verb would give a partial answer under the same
name as the real one. The CLI therefore has no `health` verb.

Init exists in both places with distinct jobs. `aa init` on the CLI lays down what needs no
agent: the project config, the documents folder, project-scope skills and commands. `/aa-fw-init`
inside the agent runs `/aa-fw-health`, then works through the unmet requirements that need
judgement, such as a language with no formatter or a technology with no skill in scope.

## 4. Methodology to step map

The methodology has six phases and 23 steps plus a quarterly meta-process (see the website's
workflow page, mirrored in `src/aa-sdlc/workflow/`). The phases become the core processes. Each
methodology step becomes an SDK step in one discipline. Some steps merge and a few the
methodology left implicit are added.

| Process (phase) | Methodology step | Discipline | Step / command | Primary artifacts |
|-----------------|------------------|------------|----------------|-------------------|
| 1 Conception | 1.1 Initial Discovery Session | Business Analysis | `discover` | Initial Requirements Document, Question Log |
| 1 Conception | 1.2 Requirement Refinement & Gap Analysis | Business Analysis | `refine-requirements` | Feature files (Gherkin scenarios, linked to tickets and pages), Technical Constraints Document |
| 1 Conception | 1.3 Design & Prototyping | UX Design | `prototype` | UI/UX Mockups, Interactive Prototype |
| 1 Conception | 1.4 Architecture & Technical Planning | Technical Analysis | `architect` | System Architecture Diagram, Technology Stack Document, decision records |
| 1 Conception | *(implicit)* Threat modelling | Security | `threat-model` | Threat model, security requirements as scenarios, mitigations on the backlog |
| 1 Conception | *(implicit)* Backlog refinement | Refinement | `plan-work` | Epics, stories, tasks with acceptance criteria in the ticket system |
| 2 Development | *(implicit)* Plan a ticket | Implementation Planning | `plan-implementation` | Implementation plan on the ticket |
| 2 Development | 2.1 Development Environment Setup | Development | `setup-environment` | Repository Structure, Development Environment Configuration |
| 2 Development | 2.2 Backend, 2.3 Frontend, 2.4 Integration | Development | `implement` | Application code, schema and migrations, integration code, and the tests that prove the requirement (happy paths, permutations, obvious negatives) at each tier touched |
| 2 Development | *(implicit)* Code review | Development | `review` | Review findings on the merge request |
| 2 Development | *(implicit)* Merge | Development | `finish-branch` | Merge request linked to ticket, ticket transitioned |
| 3 Testing | 3.1 Automated Test Suite Generation | Testing | `generate-tests` | Comprehensive Test Suite beyond the stated requirement, new scenarios for gaps found, questions on the ticket |
| 3 Testing | 3.2 Automated UI/E2E Testing | Testing | `e2e-tests` | E2E Test Suite, Visual Regression Test Suite |
| 3 Testing | 3.3 Performance & Load Testing | Testing | `performance-test` | Performance Test Suite, Performance Baseline Report |
| 3 Testing | 3.4 Security Testing | Security | `security-test` | Security Test Results, Security Compliance Report |
| 4 Deployment | 4.1 Deployment Environment Setup | Operations | `setup-infrastructure` | Infrastructure Code, Deployment Runbooks |
| 4 Deployment | 4.2 Continuous Deployment Pipeline | Operations | `setup-pipeline` | Deployment Pipeline Configuration, Deployment Strategy Documentation |
| 4 Deployment | *(implicit)* Prepare a release | Release Management | `prepare-release` | Version, release notes from tickets and commits, change record, go/no-go checklist |
| 4 Deployment | 4.3 Production Deployment | Release Management | `release` | Production Deployment Record, Deployment Verification Report |
| 4 Deployment | *(implicit)* Rollback | Release Management | `rollback` | Rollback executed and recorded, incident or ticket updated |
| 5 Verification | 5.1 Monitoring & Observability Setup | Operations | `observability` | Monitoring Dashboards, Alert Configuration |
| 5 Verification | 5.2 User Acceptance Testing | Business Analysis | `uat` | UAT Test Cases, UAT Results Report |
| 5 Verification | *(implicit)* Interaction review | UX Design | `review-ux` | Usability findings, tickets raised for interaction defects |
| 5 Verification | 5.3 Production Validation | Operations | `validate-production` | Production Validation Test Results, Production Metrics Report |
| 6 Maintenance | 6.1 Ongoing Monitoring & Support | Support | `triage` | Incident Log entries, tickets raised and prioritised |
| 6 Maintenance | *(implicit)* Incident response | Support | `respond-incident` | Incident timeline, mitigation, post-incident ticket |
| 6 Maintenance | 6.2 Performance Optimization | Development | `optimize` | Performance Optimization Backlog, Optimization Implementation Report |
| 6 Maintenance | 6.3 Feature Iteration & Enhancement | Product Management | `iterate` | Product Feedback Analysis, Feature Roadmap |
| 6 Maintenance | 6.4 Security & Compliance Maintenance | Security | `maintain-security` | Security Patch Log, Compliance Audit Reports |
| 6 Maintenance | 6.5 Documentation Maintenance | Documentation | `maintain-docs` | Up-to-Date Documentation, Documentation Health Report |
| Meta | Workflow Retrospective | Project Management | `retrospective` | Workflow Health Report, Process Improvement Backlog |
| Framework | n/a | Framework (`fw`) | `health` | Health report |
| Framework | n/a | Framework (`fw`) | `init` | Bootstrapped project: repository, documents folder, project config, conventions; health report |
| Framework | n/a | Framework (`fw`) | `whatsnext` | Next-step recommendation: the first major gap across foundation, work in flight, recent changes, knowledge, and backlog, and the one command to run |
| Framework | n/a | Framework (`fw`) | `new-opinion`, `new-tenet`, `new-discipline`, `new-process`, `new-step` | The item added with all of its plumbing: definition, commands, skill scaffold, scenarios, implied requirements and guidance, documents, decision log, regenerated review (aa-sdlc repository only) |
| Framework | n/a | Framework (`fw`) | `extend` | A valid, installable extension (tech-stack pack, process pack, project skill, target adapter, guidance, or requirement) with its manifest, declared requirements, and feature files |

The command for any discipline step is `/aa-<code>-<step>` using the code from section 3.1.

This table traces the methodology's original steps. The definitive list of disciplines, steps,
commands, artifacts, and guidance is the workflow data in `src/aa-sdlc/workflow/` and the
document generated from it, [discipline-review.md](discipline-review.md). The discipline review
(decision 35) added thirteen steps the methodology and this table did not have:

| Discipline | Added steps |
|------------|-------------|
| Product Management | `define-outcome`, `prioritise` |
| Technical Analysis | `decide`, `spike` |
| Refinement | `refine-ticket` |
| Project Management | `plan-iteration`, `status` |
| Implementation Planning | `breakdown-tasks` |
| Development | `fix-bug` |
| Testing | `test-strategy`, `explore` |
| Documentation | `document-feature` |
| Support | `postmortem` |

Notes on the merges and additions:

- Backend, frontend, and integration development collapse into `implement` because the split is a
  tech-stack concern, which belongs in plugins (T-02).
- The methodology has no explicit backlog-refinement, implementation-planning, code-review,
  merge, threat-modelling, release-preparation, rollback, interaction-review, or
  incident-response step. Those are added as `plan-work`, `plan-implementation`, `review`,
  `finish-branch`, `threat-model`, `prepare-release`, `rollback`, `review-ux`, and
  `respond-incident`, and the methodology should be updated to match.
- Human-only artifacts (meeting recordings, on-call schedules) are not step outputs.
- Discipline assignments follow decision 32. `validate-production` sits in Operations because
  it is performed against the live environment; `uat` stays in Business Analysis because it
  validates the business need.

## 5. Commands

- One command per step. Agent commands are named `/aa-<code>-<step>` on every target, where
  `<code>` is the short code of the step's discipline: `implement` in Development is
  `/aa-dev-implement`, `generate-tests` in Testing is `/aa-qa-generate-tests`. Typing `/aa-qa-`
  lists everything Testing can do.
- The framework's own commands use the code `fw`: `/aa-fw-health`, `/aa-fw-init`,
  `/aa-fw-extend`. Typing `/aa-fw-` lists everything the framework does for a project.
- A step that only works in the aa-sdlc repository is internal and uses `internal` in place of
  the code: `/aa-internal-new-step`. The website does not list internal steps.
- Every command accepts a ticket ID as its anchor. If none is given, the command asks for one or,
  when no ticket system is in scope, proceeds with a local artifact and says so.
- Commands are thin: they name the skill to load and the arguments. Behaviour lives in the skill.
- Commands are defined once, target-neutrally, in `src/aa-sdlc/commands/` and rendered per target
  by the installer.
- The `aa` CLI and the `/aa-` commands are kept distinct. `aa <verb>` runs on the developer's
  machine without an agent and only bootstraps and maintains the install; `/aa-<code>-<step>` runs
  inside the agent and does the work. CLI verbs avoid agent command names, with `init` the one
  deliberate overlap (see 3.6).

## 6. Multi-target strategy

Targets in scope: Claude Code, Codex, Gemini CLI, OpenCode, Pi, Cursor, Hermes, OpenClaw, and others
that read the `SKILL.md` format. Only Claude Code has an adapter today. A machine may have several
targets: `aa setup` installs into every one it detects, and `targets:` in the config is a list.

- Skills ship unchanged to every target.
- `src/aa-sdlc/targets/<target>/` holds adapter templates for the parts that differ: where skills
  and commands are installed, how commands are declared, and hook or subagent definitions where a
  target supports them.
- A target with no command concept still gets the skills; the meta skill covers routing.
- Every adapter installs the `aa-guidance` folder beside the skills, gives it no command, and
  rewrites the source path `src/aa-sdlc/skills/aa-guidance` in each skill to the scope's path
  (decision record 0012).

## 7. Deployment scopes and configuration

| Scope | Where files land | Typical user |
|-------|------------------|--------------|
| project | inside the repo, in the target's project-level skills location | a single repo adopting AA-SDLC |
| user | the user's home-level skills location | an individual across all their repos |
| team | a shared location or a team config repo layered on core | a team with shared plugins and conventions |
| enterprise | an org config repo the installer pulls, layering org plugins and settings on top of core | an organisation standardising on AA-SDLC |

A single `aa.config.yaml` per scope records the targets, active plugins, conventions (ticket
reference pattern, branch and commit patterns), and folder mappings for repositories that predate
the convention. Scopes merge from enterprise down to project; the format and merge rules are in
[formats.md](formats.md).

### 7.1 Installation

The primary delivery method is npm. `npm install -g aa-sdlc` provides the `aa` CLI and carries
the SDK content inside the same package, so the CLI and the skills it installs always version
together. The CLI itself is a compiled native binary, not a Node program: the package lists one
optional dependency per platform that holds the binary, and npm installs the one that matches
the machine. The CLI then places skills and rendered commands into the chosen target and scope:

| Verb | Does |
|------|------|
| `aa setup` | bootstrap the machine: detect the agent targets installed, install skills and commands for each at user scope, write the user config, and connect a team or enterprise config repository if one is given. The main verb. |
| `aa init [-path <dir>] [-targets <id,...>]` | bootstrap a repository: write the project config, create the documents folder, ask which of the harnesses found on this machine the repository gets and record them, install project-scope skills and commands for those, then point the user at `/aa-fw-init` and `/aa-fw-health` in their agent |
| `aa update` | update everything `setup` and `init` installed to the package version |
| `aa uninstall -targets <id,...> \| -all [-scope user\|project]` | remove the framework from the harnesses picked, reinstalling for the ones that remain first so a shared folder never leaves them without skills; only `aa-` files and the instruction-file block are removed |
| `aa plugin install / update / list / remove` | manage plugins at a scope; `add` is another name for `install` |

There is no `health` verb and no separate `install` verb: `setup` and `init` are the two ways
things get installed, at machine and repository level respectively.

Enterprise and team scopes point the CLI at a config repository whose plugins and settings are
layered on top of core. Flags are working names.

## 8. Plugins

Plugins add skills, commands, and workflow steps without changing core. Three kinds:

- **Tech-stack packs**: `.NET`, `Node`, `Android`, and so on. They add stack-specific guidance to
  `implement`, `generate-tests`, `setup-pipeline`, and the like: MSBuild lint commands, how to
  publish web artifacts.
- **Tool packs**: a tool the life cycle uses. A formatter with opinions per language (R-09), a
  browser-test tool for a particular kind of app (`e2e-tests`), a load tool (`performance-test`),
  a pipeline system (`setup-pipeline`).
- **Process packs**: extra steps or gates an organisation needs, such as a change-advisory step or
  a compliance review.

Every skill in a plugin attaches to the life cycle: its frontmatter names the core steps or
processes it serves (`aa.attaches_to`) or the core requirements it satisfies (`aa.satisfies`).
A skill that attaches to nothing (code generation in a language, script generation, an
organisation's general practices, media generation) is an ordinary agent skill, which the user
loads outside the framework; `aa plugin install` and `/aa-fw-extend` refuse it as a plugin.

Plugins never wrap the ticket system, wiki, or source control (T-05). A pipeline pack covers
pipeline definitions and runs, never the tickets, merge requests, or wiki of the same system.

The optional plugins this project maintains live in the `aa-sdlc-plugins` repository; the core
package ships none (decision record 0013).

### 8.1 Extensions and `/aa-fw-extend`

"Extension" is the umbrella for everything added outside core: the two plugin kinds above, a
project skill (specific to one repository, project scope only), a target adapter (support for an
agent the framework does not yet know), added guidance, and an added requirement. Every extension
declares its requirements in its own numbered range and carries its own feature files (T-11,
T-12).

`/aa-fw-extend` is the framework skill that helps the user create one. It asks what the extension
is for, picks the kind, scaffolds it, validates it against the tenets (an extension cannot change
core; core-level guidance cannot name a tool), and installs it at the chosen scope only when
validation passes. It can also share a valid extension through the organisation config repository
and add to an existing pack rather than creating a duplicate. Its behaviour is specified in
[`features/framework/extensibility.feature`](../features/framework/extensibility.feature).

## 9. Repository layout

```
aa-sdlc/
  .aitemp/              AI agent working files (gitignored)
  .build/               build outputs (gitignored)
  .dist/                distribution artifacts (gitignored)
  docs/                 design, tenets, opinions, vocabulary, guidance, requirements index
  features/             the framework's own requirements as Gherkin (source of truth, T-12)
    framework/          how the framework itself behaves
    cli/                one feature per aa verb
    agent/              one feature per agent-only command
    requirements/       the requirements registry as scenarios, one file per kind
  scripts/              build and validation helpers
  src/aa-sdlc/          the content package: everything the CLI installs
    skills/             core skills grouped by discipline: <discipline>/<step>/SKILL.md
      aa-guidance/      the shared guidance sets, one file per set under sets/ (decision 0012)
    commands/           target-neutral command definitions
    workflow/           disciplines, steps, processes, and guidance sets as data
    schemas/            JSON Schema for the workflow data and aa.config.yaml
    plugins/            empty: optional plugins live in aa-sdlc-plugins (decision 0013)
    targets/            per-target adapter templates
  src/aa-sdlc-cli/      the aa CLI: a Go module (decision record 0004)
    cmd/aa/             main package
    internal/           verbs, config merging, target adapters, embedded content
    npm/                the aa-sdlc npm package and one package per platform, built by pack.ps1
  tests/
    integration/        integration tests for the package and CLI
    e2e/                end-to-end tests driving aa and the agent commands
  initialize.ps1        bootstrap a fresh clone: tools, folders (O-06)
  build.ps1             validate the content, embed it, build the CLI for this platform, assemble .build/ (-Lint runs the analysers)
  test.ps1              run tests by tier: -Tier unit|integration|e2e|all, -Filter (O-06, O-07)
  pack.ps1              version, build, test, cross-compile, and produce the npm packages in .dist/
```

Unit tests live with each project under `src/` (Go tests in the CLI module); the unit tier
also runs the structural validators. This is the O-05 and O-06 layout applied to the
framework's own repository (decision 28). The content package is compiled into the binary
with `embed` at build time, so the CLI and the content it installs cannot drift.

`src/aa-sdlc/workflow/` is the single source of truth for the methodology. The website's
methodology page and the generated blocks of its home page are written from it by
`scripts/Build-WebsiteMethodology.ps1` and committed to the website repository;
`scripts/Test-WebsiteCurrency.ps1` fails the unit tier when the committed pages are stale, so the
site and the skills cannot drift (decision records 0007 and 0008).

The CLI and the content live in one package so they cannot drift from each other. `pack.ps1`
produces the npm tarball; publishing to npm is a release step.

## 10. Website pivot

Executed on 2026-09-22 from `plan-website-pivot.md`; the website repository is
`website-aasdlc-com`, four static files deployed by its own CI with no build step.

- The former landing page is the **Business Case** page (`business-case.html`). Content is kept
  and retitled; its headline figures sit in the cost section beside the model assumptions that
  produce them (T-07); it carries the paragraph on where the methodology ends and the SDK begins.
- The landing page (`index.html`) is the **SDK project page**: what it is, a status block and a
  discipline and command reference generated between HTML comment markers, the install steps
  labelled as planned until the package is published, the solo path and the team path side by
  side (T-13), the seven opinion groups, and the plugin model.
- The workflow page is **Methodology** (`methodology.html`), generated in full from the workflow
  data by `scripts/Build-WebsiteMethodology.ps1`; `workflow.html` redirects to it. Each step names
  its skill path and command. Actors and tooling from the old page are not rendered (decision
  record 0008).
- Navigation is Home, Methodology, Business Case, GitHub. GitHub links the mirror (section 12);
  each step on the methodology page links its skill file there.
- The unit tier checks the committed site against the workflow data, its internal links, the
  commands it names, and the ids it cites, and skips with a reason when the website repository
  is not checked out beside this one (decision record 0007).

## 11. Decision log

Rows are immutable once written (row 56, O-18). A change of mind is a new row that names the
row it supersedes; the superseded row gains only a "Superseded by" note.

| # | Date | Decision | Why |
|---|------|----------|-----|
| 1 | 2026-09-21 | Pivot AA-SDLC to skills-first SDK with the methodology as backing reference | The skills are the concrete, adoptable form of the methodology |
| 2 | 2026-09-21 | Ticket system is the state store; the SDK owns no process state | Enterprises already have ticket, wiki, and SCM systems and will not adopt a fourth state store; ticket-anchored state lets any step run at any time |
| 3 | 2026-09-21 | No wrapper skills for ticket, wiki, or source control | An MCP server or CLI already gives the agent the tools; a wrapper only restates them and must be maintained |
| 4 | 2026-09-21 | `/aa-fw-health` is the only place expectations are enumerated; it reports and never blocks | Keeps steps simple and degradation graceful |
| 5 | 2026-09-21 | `SKILL.md` is the portable unit; per-target adapters only for commands, hooks, subagents | Most targets read the Agent Skills format, so the core needs no per-target generation |
| 6 | 2026-09-21 | Skills organised by what the agent does, not by tier or team | Backend/frontend split is a tech-stack concern, which belongs in plugins |
| 7 | 2026-09-21 | Standard devpossible repo layout with the SDK content under `src/aa-sdlc/` | House convention: every project is a `src/` subfolder with root PowerShell scripts |
| 8 | 2026-09-21 | Adopt the vocabulary Tenet, Discipline, Process, Step, Guidance | Shared words keep the design, skills, website, and health command consistent |
| 9 | 2026-09-21 | Tenets are framework-level principles only; step-level practices are guidance | The first draft of tenets was too low-level; guidance attaches where it applies, tenets govern everything |
| 10 | 2026-09-21 | Drop the separate "discipline skills" behaviour layer in favour of guidance on steps | Behaviour belongs with the step it applies to, not in a parallel layer; "discipline" now means a grouping of skills |
| 11 | 2026-09-21 | Skills grouped by discipline in the source tree, flattened on install | Source stays navigable by kind of work; targets expect flat skill folders |
| 12 | 2026-09-21 | Command prefix is `aa-` on every target (`/aa-fw-health`, `/aa-dev-implement`) | Short, unambiguous, and identical everywhere; avoids depending on target namespace support |
| 13 | 2026-09-21 | Requirements are a first-class concept: declared where they arise, registered by ID, checked by health | Category-level guidance creates gaps the agent would otherwise hit mid-step; the framework owns the check (T-11) |
| 14 | 2026-09-21 | `/aa-fw-health` reports only; `/aa-fw-init` bootstraps | Keeps health side-effect free (T-10) while making bootstrapping a core job of the framework |
| 15 | 2026-09-21 | Rebrand to AA-SDLC; package and repo `aa-sdlc`; CLI `aa`; commands `/aa-<code>-<step>` | One short stem names the brand, the package, the CLI, and every command consistently |
| 16 | 2026-09-21 | Primary delivery is npm: `npm install -g aa-sdlc` provides `aa`, which drives all framework tooling | Cross-platform reach, matches the reference projects, and versions the CLI with the content it installs |
| 17 | 2026-09-21 | CLI verbs are `setup` (machine, the main verb), `init` (repository), `update`, `plugin`; no `install` verb | Two bootstrap levels cover every install; fewer verbs to learn |
| 18 | 2026-09-21 | No `health` CLI verb; health is agent-only as `/aa-fw-health` | A CLI health would collide with the agent command and could only give a partial answer, since the key probes need the agent |
| 19 | 2026-09-21 | Agent commands are written and invoked as `/aa-<code>-<step>` | Makes agent commands visibly distinct from `aa <verb>` CLI usage |
| 20 | 2026-09-21 | Requirements are Gherkin feature files in the repository and are the source of truth for them; the tooling maintains the feature-ticket-page link (T-12, O-01) | Structured natural language serves stakeholders, agents, and tests with one artifact; the repository gives it history and review |
| 21 | 2026-09-21 | The framework dogfoods T-12: its own requirements live in `features/` and the registry tables index them | If the rule is good enough for consumers it is good enough for the framework; it also makes `/aa-fw-health` a spec-driven command |
| 22 | 2026-09-21 | Opinions are a first-class, up-front document: Gherkin requirements, source control, a ticket manager, a knowledge repository | Being opinionated only works if the opinions are stated before adoption, with what they reject and what would change them |
| 23 | 2026-09-21 | One folder structure for every repository regardless of content (O-05) | Agents, people, and tooling find things without reading; stack layout lives inside each project's subfolder |
| 24 | 2026-09-21 | Root scripts `initialize`, `build`, `test`, `pack` in every repository, with general filter and switch parameters (O-06) | One contract between a repository and everything that runs it; makes R-10 and R-11 true everywhere |
| 25 | 2026-09-21 | Every repository has unit, integration, and end-to-end tiers, selectable from the root test script (O-07) | Each tier catches a class of defect the others cannot |
| 26 | 2026-09-21 | Development writes the tests that prove the requirement; Testing extends the suite beyond it and turns gaps into scenarios (O-08) | Gives each discipline a job the other cannot do and keeps "done" honest |
| 27 | 2026-09-21 | `/aa-fw-extend` is a core framework skill that scaffolds, validates, installs, and shares extensions | T-02 makes extensibility a requirement of every core skill; a skill that makes extensions easy is how the framework keeps that promise |
| 28 | 2026-09-21 | This repository adopts O-05, O-06, O-07 for itself: `initialize`, `build`, `test -Tier`, `pack`, and `tests/integration`, `tests/e2e`; the prior devpossible house convention is expected to convert to this model | The framework is forging the new path; the house convention follows it rather than the reverse |
| 29 | 2026-09-21 | Workflow data is YAML: `workflow/processes/<process>.yaml` and `workflow/steps/<step>.yaml` (see formats.md) | Human-editable with comments, read by both the CLI and the site generator |
| 30 | 2026-09-21 | The config file is `aa.config.yaml`, one per scope, merged enterprise to project, validated against a published schema | Hand-edited more than tool-edited, so comments matter; schema validation catches mistakes before merge |
| 31 | 2026-09-21 | Skills declare `aa.requires: [R-nn]` in frontmatter; definitions live once in feature files; plugins use namespaced ids and a `plugin.yaml` manifest | No duplication, cheap to declare, and `/aa-fw-health` resolves ids against the installed set |
| 32 | 2026-09-21 | Fourteen disciplines: add Product Management, UX Design, Security, Release Management, and Support; confirm Operations; move triage to Support, release to Release Management, prototype to UX Design, security steps to Security, iterate to Product Management | Common roles must have a named home; a discipline is a kind of work, not a headcount |
| 33 | 2026-09-21 | Tenet T-13: one person or fifteen, the same framework; the website leads with it | The framework must never assume a team size, a hand-off, or a large-organisation role; a solo developer and a full team are both first-class audiences |
| 34 | 2026-09-21 | Every discipline has a 2 or 3 character code; discipline commands are `/aa-<code>-<step>`; framework commands use the code `fw` (`/aa-fw-health`, `/aa-fw-init`, `/aa-fw-extend`) | Commands group by discipline in the agent's command list, and the rule has no exceptions |
| 35 | 2026-09-21 | All fifteen disciplines defined as workflow data (`disciplines/<id>.yaml`) with bounded responsibilities, 47 steps with artifacts and guidance, six processes; `docs/discipline-review.md` is generated from them and validated in the unit tier | The workflow data is the source of truth; a generated review document keeps it readable without letting it drift |
| 36 | 2026-09-21 | Framework authoring commands `/aa-fw-new-opinion`, `-tenet`, `-discipline`, `-process`, `-step`, each responsible for all the plumbing of the item it adds | Adding to the framework by hand misses pieces; a command that owns the whole checklist keeps the framework consistent with itself |
| 37 | 2026-09-21 | Opinion O-09: one repository maps to exactly one ticket project; many repositories may share one; the mapping lives in the project config (R-22, G-27) | A state store split across projects has two truths; one mapping keeps ids, branches, commits, init, and health unambiguous |
| 38 | 2026-09-21 | The five framework authoring commands are implemented as skills under `skills/fw/` with Claude Code command wrappers in `.claude/commands/`; the validator checks a skill's `aa.requires` and `aa.guidance` against its step | The first real skills; a specification without a skill is not a command, and the wrappers make them runnable in this repository today |
| 39 | 2026-09-21 | Opinion O-10: a ticket is sized and estimated only from its implementation plan; `plan-implementation` now precedes the size, and sizing is the last act of `refine-ticket` (R-23, G-28). Superseded by 55 | A number given before the plan exists measures how the work sounds, not what it involves; sizing from the plan makes every size traceable and keeps capacity computed from evidence |
| 40 | 2026-09-21 | Opinion O-11: every pipeline step is reproducible exactly and locally from a script or command in the repository; a step that exists only in the pipeline is a defect (R-24, G-29) | A failure that can only be reproduced by pushing and waiting turns every pipeline failure into a queue and a dependency on whoever holds pipeline access, which T-13 does not allow; local steps are also steps an agent can run and quote (T-07) |
| 41 | 2026-09-21 | Opinion O-12: the end-to-end tier runs against the system and its dependencies in containers, from definitions committed to the repository, wherever the stack allows (R-25, R-26, G-30) | A shared test environment is owned and changed by someone else; containers make the e2e environment a reproducible, disposable build artifact that is identical on a developer machine and in the pipeline |
| 42 | 2026-09-21 | Opinion O-13: a ticket records the repository revision it was refined and planned against, and the step that picks it up first checks what changed in the feature files and code it touches, sending any conflict back to refinement (R-27, G-31, G-32) | Refinement has a shelf life; a plan executed faithfully against a repository that has moved fails mid-change or in review. Recording the revision makes the check a cheap, filtered diff, and it is T-12 applied over time |
| 43 | 2026-09-21 | Opinion O-14: every commit is a Conventional Commit with a type from the project config; release notes and the version bump are derived from the history (R-28, G-33, G-34); promoted from the candidates list | The history becomes data that release tooling and agents can read; the cost is a prefix, and one concern per commit (G-08) already makes the type honest |
| 44 | 2026-09-21 | Opinion O-15: a requirement starts with written goals and refined scenarios; the mock-up is generated from them and names the scenarios it renders; a screenshot that arrives first is evidence for discovery, not a requirement (R-29, G-35, G-36) | A picture shows one state of one screen and is silent on why and on failure; requirements written from it inherit its silences. Goals first keeps the feature file the source of truth (O-01, T-12) and gives the mock-up something to be checked against |
| 45 | 2026-09-21 | Opinion O-16: the repository holds everything needed to build, deploy, and operate the software: configuration templates without secret values, migrations, automation, and operating documentation; the test is a fresh clone plus the documented secrets (R-30, G-37, G-38) | A repository that builds but cannot be deployed or operated without a file on someone's machine or a wiki page is an output that cannot be reproduced; versioning it all gives every change to how the system runs a history, a review, and a way back |
| 46 | 2026-09-21 | Opinion O-17: commits are small and cohesive, and the agent never commits unless the user asked for that commit; it stages, writes the message, presents, and stops. The framework's own authoring skills now end by staging, not committing (R-31, G-39, G-40); promoted from the candidates list | Review before the commit is the primary point at which a person directs the work; an agent that commits unasked moves review to after the fact and makes the history a record of what it did rather than what the user accepted (T-06) |
| 47 | 2026-09-21 | Opinion O-18: every significant decision, technical, product, or process, is a decision record: one screen, numbered in one sequence per repository, dated, with context, options, decision, and consequences, immutable once accepted and superseded by a new record rather than edited (R-32, G-41); promoted from the candidates list, which is now empty | A record is the smallest unit of "why" that can be found, cited, and trusted; recording the rejected options stops them being re-litigated, and extending the form beyond architecture gives product and process decisions the same standing |
| 48 | 2026-09-21 | Opinion O-19: every change traces back to its purpose through a chain that runs both ways: commit to ticket, ticket to scenario or decision record or page, scenario to ticket; a change that cannot name its purpose is a ticket to create first or work not to do (R-33, G-42) | The links already existed in G-09, G-19, G-26, and T-12; stating the chain as an opinion makes it checkable end to end and stops "while I was in there" changes, which agents produce readily unless every hunk is asked what it is for |
| 49 | 2026-09-21 | Opinion O-20: the design is the simplest one that meets the scenarios that exist; no speculative feature, abstraction, extension point, or option; every component and boundary names the scenario that requires it or the decision record that justifies it (R-34, G-43) | A design built for requirements that do not exist yet is built with the least information and paid for now; agents in particular generalise unasked, and a design beyond the scenarios has no truth to be checked against (T-07, O-19) |
| 50 | 2026-09-21 | Opinion O-21: conventions live as formatter and linter configuration in the repository; formatting runs on changed files, linting runs from the root build and the pipeline; a formatter is required (R-09), a linter recommended (R-12) with health warning where none is known (R-35, G-44) | Conventions in a document are followed by whoever read it; conventions in tool configuration are followed by everyone, including agents, and free review for correctness and the requirement |
| 51 | 2026-09-21 | Opinion O-22: dependencies are added, updated, and removed only through the ecosystem's package manager; a version in a manifest or lock file is never edited by hand, a tool refusal is a finding on the ticket, and manifest and lock changes are committed together (R-36, G-45) | A hand edit breaks the manifest-to-lock relationship silently and skips conflict resolution, warnings, and transitive re-resolution; agents do it readily because it looks like the smallest change, and it is the largest one made blind |
| 52 | 2026-09-21 | Opinion O-23: every test is deterministic and independent; time, randomness, shared state, and external dependencies are controlled; a test runs alone or in any order with the same result; a flaky test is quarantined with a ticket, never retried (R-37, G-46) | A suite is evidence only while its results mean something; one flaky test teaches everyone to re-run, after which a real failure looks like noise. The four sources of variance each have a known control, and agents reach for sleeps, live calls, and retries unless told not to |
| 53 | 2026-09-21 | Opinion O-24: a release artifact is built once per commit with an immutable identity, and every environment deploys that identity; configuration is supplied at deploy time from committed templates, nothing is rebuilt for a later environment, and validation confirms the running identity (R-38, G-47); promoted from an inline rule in `setup-pipeline` | Testing an artifact in one environment tells you about the next only if it is the same artifact; a rebuild breaks that inference however reproducible the build claims to be, and one identity makes rollback exact and "what is running" checkable |
| 54 | 2026-09-21 | Opinion O-25: configuration is split by what varies; environment-specific settings (endpoints, connection strings, resource names, credentials) live in an environment file or the platform's equivalent, one per environment, supplied at deploy time; functional settings (timeouts, limits, behaviour) live in the application configuration committed once; no key in both (R-39, G-48) | The two kinds change for different reasons at different times; mixing them means every functional change is made per environment and missed in one, and the diff between environments is buried in identical lines |
| 55 | 2026-09-21 | Supersedes 39. Opinion O-10 is reframed: a size is grounded in implementation thinking recorded on the ticket, at a depth that matches the stakes; this is a condition on the ticket's content, not an ordering of steps, and the step reordering in 39 is undone (R-23, G-28) | You cannot size what you have not thought about building, but stating that as a workflow cut against T-03; stating it as ticket content keeps T-03 intact and lets a sentence suffice for a small change. Row 39 was first edited in place, which O-18 forbids; it is restored and superseded here instead |
| 56 | 2026-09-22 | Rows in this log are immutable once written; a change of mind is a new row that names the row it supersedes, and the superseded row gains only a "Superseded by" note (O-18 applied to the design's own history) | The log had been edited in place once (row 39); a record that can be edited after the fact tells you what someone now wishes had been decided |
| 57 | 2026-09-26 | Plugins have three kinds (tech-stack, tool, process), every plugin skill attaches to a core step, process, or requirement, the verb is `aa plugin install / update / list / remove`, and the project's optional plugins live in `aa-sdlc-plugins` (decision record 0013) | Most wanted plugins are tools, not stacks; without an admission rule any skill becomes a plugin and the guarantee that a plugin serves the life cycle is lost |
| 58 | 2026-09-27 | Install into every harness the user picks, from one table of targets as data: skills into the fewest folders that reach every chosen target, command files only where a target needs them, a marked block in the project instruction file, harness hooks opt-in (decision record 0014) | Most harnesses now read `SKILL.md` skills, many from `.agents/skills`; per-harness Go adapters would differ mostly in paths, and writing every folder shows dual-reading harnesses each skill twice |
| 59 | 2026-09-27 | One subagent per discipline, generated from the workflow data and guidance sets and rendered per harness; each skill hands a named part to it and does that part itself where no subagent exists (decision record 0015) | Independence between disciplines (review, testing, security) is worth a separate context; generating the agents keeps them from drifting from the guidance, and the inline fallback keeps every step complete on every harness |
| 60 | 2026-09-27 | The CLI gains `aa uninstall`, the reverse of setup and init: the user picks the harnesses (by `-targets`, `-all`, or a checklist), the remaining ones are reinstalled first, and only the framework's files and the instruction-file block are removed; `aa setup` with fewer harnesses removes the framework from the ones dropped (decision record 0014) | Installing into many harnesses needs a way back that is as selective as the way in, and that never leaves a remaining harness without skills because it shared a folder with one removed |
| 61 | 2026-09-27 | Opinion O-26: tickets are one of five kinds (epic, story, task, bug, spike) and move through one life cycle (New, Refined, Planned, In progress, In review, Accepted, Done), each move made by the step that produces its evidence; the project config maps kinds and states to the ticket system's names (R-41, G-51, G-52) | A state that means the same everywhere can be read by steps and reports without guessing, and a state only a step can set is evidence, not an impression; the mapping keeps the tool's own words (T-01) |
| 62 | 2026-09-27 | Opinion O-27: every knowledge base has six top-level sections (Overview, Requirements, Architecture, Operations, Releases, Guides); pages explain and index while feature files and decision records stay the truth; superseded pages are marked and linked, never deleted (R-42, G-53) | Anyone arriving knows where to look; maintain-docs and whatsnext can find what a change should have updated; kept pages keep history |
| 63 | 2026-09-27 | Releases publish from GitHub Actions on the mirror when `version.json` changes on `main`: tests on three operating systems, Windows binaries signed by Azure Trusted Signing through an OIDC-federated app, npm trusted publishing with provenance, platform packages under `@devpossible`, prereleases on their own dist-tag (decision record 0016) | The origin's runners do not run; long-lived npm tokens are revoked; OIDC on both sides leaves no secret to leak or expire |
| 64 | 2026-09-28 | Steps that author the framework (`new-opinion`, `new-tenet`, `new-discipline`, `new-process`, `new-step`) are internal: `internal: true` in the step data makes the command `/aa-internal-<step>`, and the website neither lists nor counts them; `extend` stays `/aa-fw-extend` (decision record 0017) | They only work in the aa-sdlc repository, so consumers should not see them beside the framework's own commands |
| 65 | 2026-09-28 | `aa init` asks which harnesses the repository gets: a checklist of those found on this machine or already in the repository, ticking only the repository's own; `-targets` names them instead; a new project config records the choice, and without anyone to ask only the repository's own are kept. `aa update` refreshes a repository's recorded harnesses, or else the ones it has folders for | The harnesses on one developer's machine are not the team's; installing into all of them filled repositories with `.gemini`, `.qwen`, and `.windsurf` folders nobody asked for |
| 66 | 2026-09-28 | R-43: the ticket project must be able to carry the life cycle, not only name its states: seven distinct workflow states, a move for each step's transition and from In review back to In progress, epic to story to task parent links, and a board place for every state. `/aa-fw-health` probes it; `/aa-fw-init` checks R-41 and R-43 the moment the ticket project is confirmed, configures it with consent or lists the changes for its administrator, and configures a project it creates before calling it ready | A new project's default workflow has three states; checking only that mapped names exist let a project that could not carry the life cycle pass, and the gap surfaced hours into business analysis |
| 67 | 2026-09-28 | The project config records `stack` and `tools` (category, minimum version, check command, install command per platform); `aa setup` checks Git and PowerShell 7+ and installs them with consent; `aa init` checks those and every listed tool, running a project's install command only when the user agrees to it; `/aa-fw-init` surveys the user when the stack cannot be inferred, chooses tools per category with the user, writes them into `initialize`, and installs or connects the ticket and knowledge connectors; R-44 and R-45 are probed by health (decision record 0018) | A blank repository and a new machine found missing tools only when a step failed, hours into the work |
| 68 | 2026-09-28 | T-12 rewritten: the knowledge base holds the requirements as feature pages of structured Gherkin tables under the project's own root; feature files are pulled per ticket with the Approved scenarios only and a provenance header, never edited by hand, and checked before a commit and in the pipeline (R-46, R-47, G-54, G-56); the documents folder is the knowledge base where none is in scope, in the same format; the framework's own requirements move to docs/knowledge/Requirements. T-14: the ticket system and knowledge base may be shared, so every step works only on the project's tickets (`conventions.ticket.filter`) and pages (`conventions.knowledge.root`) and never changes shared configuration without its owner (G-55). R-03 becomes required (decision record 0019) | Discovery ended up only in the repository, where business analysts and product owners could not reach it; the ticket system and knowledge base stayed empty; and steps assumed the project owned the whole ticket project and space |
| 69 | 2026-09-29 | Every release, prereleases included, is published to npm as `latest`; `npm install -g aa-sdlc` installs the newest release (decision record 0020, superseding the dist-tag part of 0016) | Every release is a prerelease while the framework is in alpha, so `latest` stayed on the first one; trusted publishing can publish but not move a tag afterwards |
| 70 | 2026-09-29 | A release's tag is created on origin with the release commit and pushed with it; the mirror carries it to GitHub, where the workflow creates the release on the existing tag | The push mirror makes GitHub's refs match origin's, so a tag the workflow created only on GitHub was deleted by the next push and its release reverted to an untagged draft |
| 71 | 2026-10-23 | Opinion O-28: every product has one set of doctrines (a mission, who it is for, doctrines with permanent `D-nn` ids, and non-goals) on a page in the knowledge base's Overview; `/aa-fw-init` drafts the first set from an existing project's code, documents, decision records, and tickets, or asks for it in a new one, and writes only what the user confirms; `define-outcome`, `discover`, `refine-requirements`, `architect`, `decide`, `prioritise`, and `review` check their work against them and cite the doctrine (G-57); a conflict changes the work or amends the doctrines from evidence with a decision record, never silently (G-58); R-48 is required, probed by health and named by `/aa-fw-whatsnext`. Tenet stays the word for the framework's own principles, which are aa-sdlc's doctrines | Requirements were checked for completeness and traced to their tickets, but nothing checked them against what the product is for, so a product could drift one sound requirement at a time |
| 72 | 2026-10-24 | Product Management gains four steps for the doctrines (O-28), one command per operation: `/aa-pd-discover-doctrines` proposes them from the project's code, documents, decision records, and tickets with the evidence for each and writes nothing; `/aa-pd-define-doctrines` writes the first set with the user and records the adoption; `/aa-pd-amend-doctrines` adds, changes, or retires one doctrine from evidence with a decision record and raises what it invalidates; `/aa-pd-check-doctrines` reports what conflicts with them and what nothing cites, and changes nothing. `/aa-fw-init` hands off to discover and define | O-28 shipped in 0.5.0 with no command to keep the doctrines after bootstrap; one command per operation keeps each one obvious, and separating discovery from definition keeps a proposal from being written as if it were agreed |
| 73 | 2026-10-26 | Adopt proportionate briefs, scoped persistent commit permission, justified test tiers, early real collaborators, reusable independent evidence, actionable authorized handoffs and a continuous runnable-delivery lane (decision record 0021); revise O-08, O-17, O-23 and O-26 | Agent Possible field evidence exposed approval churn, duplicate proof and late integration despite component progress; this supersedes the per-commit-stop policy in decision 46 and the automatic-delegation wording of 0015 while retaining acceptance and release gates |
| 74 | 2026-11-10 | O-29 keeps per-branch full-suite verification as the default and permits explicit integration-branch checkpoint policies with mandatory scoped merge gates, named events and optional backstops (R-49, G-04, G-59; decision record 0022, AP-413) | Long suites should not force projects to hide local overrides; deferred full proof is explicit, health-checkable and separate from unchanged release and exposure gates |
| 75 | 2026-12-14 | Opinion O-30: where the ticket project, its workflow, or its board serve others, the framework requires a minimum (a ticket filter plus a ticket mark every created ticket carries; New, In progress and Done on distinct workflow states with merged states contiguous; epic to story) and reads the states a shared workflow merges from the evidence O-26 names; R-43 stays required for a workflow of the project's own and is recommended in a shared one, its board clause applying only to the project's own board (R-50, R-51, G-51, G-55; decision record 0025) | Teams that share a ticket project already have a process whose owner is not the framework; refusing them excludes the organisations most likely to share one, and letting steps guess at merged states would invent per-team meanings |

## 12. Open questions

- **CLI flags and target detection.** The verb set is decided (section 7.1); flags, and how
  `aa setup` detects installed targets, are not.
- **CLI language.** Closed: Go, with the content package embedded in the binary and npm
  delivery through one optional dependency per platform (decision record
  [0004](decisions/0004-cli-in-go-delivered-by-npm.md)).
- **Public hosting and licence.** Closed 2026-09-22. GitLab is the origin and runs the
  pipeline; GitLab push mirrors copy protected branches to the public
  `github.com/DevPossible/aa-sdlc` and every branch to the Azure DevOps `OpenSource` project
  as a backup, the same arrangement as the other open-source repositories. The licence is
  FSL-1.1-ALv2 with AA-SDLC as a DevPossible trademark (decision record
  [0009](decisions/0009-functional-source-license.md)).
- **Exact step and command names.** The names in section 4 are working names.
- **Skills for every step.** Closed 2026-09-22: all 52 steps have a skill scaffolded from
  their workflow data by `scripts/New-SkillScaffold.ps1` and completed by hand, a command
  wrapper, and a feature file; see [plan-framework-gaps.md](plan-framework-gaps.md). The
  skills have not yet been exercised against a real project; expect the procedures to change
  as they are.
- **Review of the generated discipline definitions.** `docs/discipline-review.md` is a first
  draft awaiting the user's adjustments (see `plan-discipline-review.md`).
- **Schema files** for workflow data and `aa.config.yaml`, to be written alongside the CLI
  (formats are decided in [formats.md](formats.md)).
- **Stack detection for R-13.** How `/aa-fw-health` identifies the major technologies in a project
  and matches them to skills in scope, without naming tools in core.
- **Methodology updates** to add the implicit backlog-refinement, implementation-planning,
  review, and merge steps.
- **Feature-ticket-page link mechanics.** Tag format for the ticket, where the page link lives,
  how conflicts are detected (hashes, timestamps, or content diff), and which steps run the sync.
- **Executable feature files for the framework.** Whether and when `features/` gets step
  definitions that drive the CLI and agent tests, or stays a readable contract.
- **Exact conventional folder names** for O-05 (`docs` versus `documents`, `tests` layout per
  tier) and how the project config maps an existing repository's equivalents.
