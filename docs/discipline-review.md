# Discipline Review

**Generated from `src/aa-sdlc/workflow/` by `scripts/Build-DisciplineReview.ps1`. Do not edit by hand; edit the YAML and regenerate.**

Every discipline in SDLC order: its role and bounded responsibilities, its commands, and the guidance the agent follows for each command. Shared guidance is cited by id and expanded inline; step-specific guidance follows it.

## Contents

- 0. [Framework](#0-framework) (`fw`): 9 commands
- 1. [Product Management](#1-product-management) (`pd`): 7 commands
- 2. [Business Analysis](#2-business-analysis) (`ba`): 3 commands
- 3. [UX Design](#3-ux-design) (`ux`): 2 commands
- 4. [Technical Analysis](#4-technical-analysis) (`ta`): 3 commands
- 5. [Security](#5-security) (`sec`): 3 commands
- 6. [Refinement](#6-refinement) (`rf`): 2 commands
- 7. [Project Management](#7-project-management) (`pm`): 3 commands
- 8. [Implementation Planning](#8-implementation-planning) (`ip`): 2 commands
- 9. [Development](#9-development) (`dev`): 6 commands
- 10. [Testing](#10-testing) (`qa`): 5 commands
- 11. [Documentation](#11-documentation) (`doc`): 2 commands
- 12. [Release Management](#12-release-management) (`rel`): 3 commands
- 13. [Operations](#13-operations) (`ops`): 4 commands
- 14. [Support](#14-support) (`sup`): 3 commands

## 0. Framework

**Code:** `fw` | **Id:** `framework` | **Commands:** `/aa-fw-health`, `/aa-fw-init`, `/aa-fw-whatsnext`, `/aa-fw-extend`, `/aa-internal-new-opinion`, `/aa-internal-new-tenet`, `/aa-internal-new-discipline`, `/aa-internal-new-process`, `/aa-internal-new-step`

### Role

The framework's own work: bootstrapping a project, checking that the environment and repository meet the declared requirements, and growing the framework through extensions. It is not a software delivery discipline; it is what makes the other fourteen runnable.

**Owns**

- Aggregating and probing every declared requirement and reporting the result (T-10, T-11)
- Bringing a repository up to the framework's requirements with the user's consent
- Scaffolding, validating, installing, and sharing extensions (T-02)
- Routing the agent to the right discipline and step for the task at hand
- Authoring the framework itself: adding opinions, tenets, disciplines, processes, and steps with all of their plumbing (in the aa-sdlc repository only)

**Does not own**

- Any project artifact; it produces reports, config, folders, and extensions only
- Machine-level installation, which belongs to the aa CLI (aa setup, aa init)
- Fixing a missing tool by choosing one; it names the gap and the project chooses (T-01)

**Hands off to**

- **Business Analysis** when a project is bootstrapped and real work begins with discovery
- **Development** when init has created stub root scripts that a developer must fill in

*Tenets: T-02, T-10, T-11*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-fw-health` | Report health | none | Health report |
| `/aa-fw-init` | Bootstrap a project | none | Bootstrapped project |
| `/aa-fw-whatsnext` | Find what is next | none | Next-step recommendation |
| `/aa-fw-extend` | Create an extension | optional | Extension |
| `/aa-internal-new-opinion` | Add an opinion | none | Opinion entry |
| `/aa-internal-new-tenet` | Add a tenet | none | Tenet entry |
| `/aa-internal-new-discipline` | Add a discipline | none | Discipline definition |
| `/aa-internal-new-process` | Add a process | none | Process definition |
| `/aa-internal-new-step` | Add a step | none | Step definition |

### `/aa-fw-health`

Aggregate every requirement declared by the installed skills, plugins, and processes, probe each one, and report what is met, unmet, or not applicable, and what depends on each. Report the install itself. Never block, never change anything.

**Inputs**

- The installed skills and plugins and the requirements they declare
- The merged aa.config.yaml, if a project is in scope
- The agent's own tools: which systems it can actually reach

**Artifacts**

- **Health report** in returned to the user; written to the documents folder only if asked
  - Every declared requirement appears with a status and, if unmet, what depends on it and the remedy
  - The install (scope, version, target, skills, commands, update available) is reported
  - Coverage is reported per discipline and technology, never headcount (T-13)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- Probe by doing, not by looking. To check the ticket system, read a ticket; to check source control, read the remote; to check the build, run the build script. A configuration file that exists proves nothing.
- Probe the ticket project's configuration, not only its names. Read its workflow states, the moves between them, the parent links it allows, and its board; a mapping whose names all exist can still leave two life-cycle states on one workflow state or a step with no move to make (R-43). Where the ticket filter is set and the workflow serves others, hold it to the minimum (R-51), report an unmet R-43 as recommended, check the board only if it is the project's own, and check the ticket mark against the filter (R-50, O-30).
- Report not-applicable as its own status. A requirement that cannot apply here (hooks on a target with no hooks) is not a failure and must not look like one.
- Change nothing. If a probe would need to create, write, or install anything to succeed, report it as unmet and name /aa-fw-init as the remedy.
- Group the report by kind (environment, project, tooling, coverage) and lead with required-and-unmet.

*Requires: R-04, R-50, R-07, R-14, R-15, R-49 | Tenets: T-10, T-11, T-13*

### `/aa-fw-init`

Run health, then work through the unmet requirements that need judgement, fixing each with the user's consent, listing what cannot be fixed with its remedy, and running health again.

**Inputs**

- The health report
- The merged aa.config.yaml written by aa init
- The project's detected stack
- Any feature files the repository already has

**Artifacts**

- **Bootstrapped project** in the repository root and the project config
  - The ticket project was checked against R-41, R-43 and R-51 as soon as it was confirmed, before any other fix
  - Where the ticket project is shared, conventions.ticket.filter selects this project's tickets, conventions.ticket.mark names what every created ticket carries and the filter selects it (R-50), and no shared workflow or board was changed without its owner's consent (T-14)
  - Where a shared workflow merges life-cycle states, the merge is recorded in the state mapping and meets R-51, and the R-43 changes are listed for the workflow's owner (O-30)
  - The project's own root page is recorded as conventions.knowledge.root, or the documents folder's knowledge folder is recorded as the knowledge base (R-03)
  - Existing behavior is reconciled against the configured authoring source or R-46 is listed as unmet
  - The product's doctrines are linked from a page in the Overview section, drafted from the project's code, documents, decision records, and tickets or asked for where there was nothing to read, holding only what the user confirmed; or R-48 is listed as unmet
  - The stack is recorded in the project config, inferred from the repository or answered by the user in a survey
  - Every category the framework and the stack prescribe has a tool recorded under tools, chosen by the user, or is recorded as having none
  - Every recorded tool is installed on this machine at its minimum version, or its install was declined and is listed
  - Every fixable unmet requirement was proposed and, if agreed, fixed
  - Every unfixable unmet requirement is listed with its remedy
  - A second health report shows what changed and what remains

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-50** Start each language's static analyser rule set from a published best-practice baseline for the language, framework version, and kind of application, or from a widely used alternative the user picks, or from the user's stated preferences; tailor it in the rule set file rather than with suppressions in code, and record the baseline, its version, and every departure with its reason in a decision record.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- Propose, then act. State each fix as a one-line proposal with what it creates or changes, and perform it only after the user agrees. Batch trivial fixes (folders, stubs) into one proposal.
- Never choose a tool for the project. When a language has no formatter or a technology has no skill, name the gap and list what is available in the project's scope or as plugins; the user chooses (T-01).
- Map before you create. If the repository already has an equivalent of a conventional folder, propose the mapping in the project config rather than a second folder.
- Leave stubs honest. A stub root script must say, in its first lines, exactly what it must do when filled in and must exit non-zero until it is.
- The ticket project and knowledge base are a conversation, not a lookup. Ask the user; when they name a system and paste a URL, search the agent's own scope for a skill, MCP server, or CLI for that system (T-05), confirm the project through it, and record the mapping. If the connector is absent or unauthorised, say exactly that, record the mapping anyway, and let health report R-02 or R-03. Never name a system the user did not name (T-01). Record this project's ticket filter and ticket mark where the ticket project is shared and its own root page in the knowledge base (T-14); with no knowledge base in scope, offer the documents folder's knowledge folder in the same page format.
- Ask for the doctrines once the knowledge base is known (O-28). In a project that already has code, documents, decision records, or tickets, follow /aa-pd-discover-doctrines to propose a mission, who the product is for, candidate doctrines, and non-goals, each with the evidence it was drawn from; then follow /aa-pd-define-doctrines, which asks where there is nothing to read. Write only what the user confirms, numbered from D-01. A user who is not ready may skip it; R-48 is then listed as unmet, never guessed.
- Survey only what the repository cannot answer. Infer the stack from what is there; when the repository is blank or leaves it open, ask what is being built, in which languages and frameworks at which versions, for which platforms, deployed where, and built by which pipeline, and record the answers so no one is asked twice.
- Record every tool with the command that checks it and the command that installs it on each platform, and put the install in the root initialize script, so the next machine gets the same tools without this conversation.
- Check the ticket project the moment it is confirmed, before anything else. Read its workflow, the moves between states, the parent links, and the board, and hold them to R-41 and R-43; propose each missing piece with the step that would stumble on it, make it with consent where the user may administer the project and the workflow is this project's alone, and otherwise list it for the administrator or the shared workflow's owner (T-14). A shared workflow the owner keeps is held to R-51 instead, its merged states recorded in the mapping, and steps read them from evidence (O-30). A project that cannot carry the life cycle is found hours later, in the middle of other work, when it is not checked first.

*Requires: R-04, R-50, R-07, R-14, R-15, R-41, R-42, R-43, R-51, R-44, R-45, R-48 | Tenets: T-06, T-11 | Opinions: O-28, O-30*

### `/aa-fw-whatsnext`

Review the working folder, and the ticket system and knowledge base it links to, against the framework's requirements, opinions, and processes in a fixed order of layers, stop at the first major gap, and name the one thing to do next, usually a command with its arguments. Change nothing.

**Inputs**

- The working folder, whether or not it is a repository yet
- The merged aa.config.yaml, if a project is in scope
- The health report: the requirements that are required and unmet
- The working tree, the current branch, open merge requests, and the recent commits on the default branch
- The decision records, feature files, and tests the recent commits touched
- The knowledge base pages under the project's root linked to recent tickets and feature files
- The current iteration and the ordered backlog in the ticket system, through the project's ticket filter

**Artifacts**

- **Next-step recommendation** in returned to the user; nothing is written
  - Names exactly one gap, the first major one in the layer order, with the evidence that shows it
  - Names the one thing to do about it, as a command with its arguments where a command fits
  - Lists the layers checked before it and that each passed, so the user knows what was not found wrong
  - Says when a layer could not be checked because a system was out of reach, and moves on to the next layer
  - Ends with the remaining planned work: the open tickets in the current iteration counted by state, or says it could not be read

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- Check the layers in order and stop at the first major gap: foundation (a repository, the project config, the linked ticket project able to carry the life cycle, the knowledge base, the product's doctrines, and feature files all pulled from their pages), work in flight (uncommitted changes, an unfinished branch, a merge request awaiting review), recent changes held to the opinions (each commit traces to a ticket, code changes carry tests, significant decisions have records, behaviour changes have scenarios on their requirement sources, no feature file changed by hand), the knowledge base in step with recent changes, then the next ticket. A later layer cannot be trusted while an earlier one has a gap.
- A gap is major when it breaks a required requirement, an opinion on the default branch, or work already started. Anything smaller is not reported; the command answers one question, what to do next, not what could be better.
- Take the foundation layer from /aa-fw-health's required-and-unmet findings rather than probing requirements again; health owns requirement checks, and this step owns choosing among them.
- Recommend the step that closes the gap, named as its command with its arguments, such as /aa-qa-generate-tests with the ticket id. Where no command fits, say plainly what to do.
- Choose the next ticket from the current iteration in priority order using state and evidence (O-26); where several life-cycle states share the ticket's workflow state, the evidence alone decides which it is in (O-30). New is /aa-rf-refine-ticket; Refined is /aa-ip-plan-implementation; Planned or active In progress is /aa-dev-implement; In review awaiting review is /aa-dev-review, reviewed but unmerged is /aa-dev-finish-branch, merged is /aa-ba-uat; Accepted is /aa-rel-prepare-release. No iteration is /aa-pm-plan-iteration; an empty backlog is /aa-pd-prioritise.
- Change nothing. Read the folder, the tickets, and the pages; do not create, edit, commit, transition, or install anything, even to make a check possible.
- Read only what is this project's (T-14). Take its tickets through the ticket filter in the project config and its pages from under its knowledge root; in a shared ticket system or knowledge base, nothing outside them is this project's gap.
- When a system is out of reach, say which layer could not be checked and why, and continue with the layers that can be; never report a layer as passed that was not checked.

*Requires: R-04, R-50, R-01, R-02, R-03, R-07, R-40, R-41, R-43, R-51, R-48 | Tenets: T-03, T-04, T-10 | Opinions: O-01, O-02, O-03, O-04, O-07, O-17, O-18, O-19, O-28, O-30*

### `/aa-fw-extend`

Walk the user from a need the framework does not cover to a valid, installable extension: choose the kind, scaffold it, declare its requirements, write its feature files, validate it against the tenets, and install or share it.

**Inputs**

- What the user needs the framework to know about
- The installed extensions, to add to rather than duplicate
- The organisation config repository, if sharing

**Artifacts**

- **Extension** in plugins/<name>/ for packs; the project's skills location for a project skill; targets/<name>/ for an adapter
  - Has a manifest, declared requirements in its own id range, and feature files
  - Passes validation: changes nothing in core, and core-level guidance names no tool
  - Installed at the chosen scope, or added to the organisation config repository

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- Fit the kind to the need before scaffolding. A stack-specific practice is a tech-stack pack; a tool the life cycle uses is a tool pack; an organisational gate is a process pack; something only this repository needs is a project skill; a new agent is a target adapter. Explain the choice in one sentence.
- A plugin skill attaches to the life cycle. It names the core step or process it serves, or the core requirement it satisfies; a skill that attaches to nothing, such as code generation, script generation, organisation-wide practice, or media generation, is an ordinary agent skill and stays outside the framework.
- Write the feature file first. The extension's behaviour is captured as scenarios before any skill text is written, so the skill has something to be checked against.
- Refuse politely and specifically. When an extension would change core, name the exact core item and offer the nearest allowed alternative.
- Prefer adding to an existing pack over creating a second pack for the same technology or process.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-05 | Tenets: T-01, T-02, T-11, T-12*

### `/aa-internal-new-opinion`

Add a new opinion to the framework and put every piece of plumbing in place for it: the opinion entry, the requirements and guidance it implies, the scenarios that make it checkable, the documents that list it, and the decision that records it. Runs only in the aa-sdlc repository.

**Inputs**

- The stance, in one sentence, and why the framework holds it
- The alternatives it rejects and what would change the framework's mind
- Any requirement or guidance the stance implies

**Artifacts**

- **Opinion entry** in ldl/framework.governance.ldl and ldl/opinions.template.md, with the next O-nn id
  - Has stance, why, rejected, would-change-our-mind, and the requirements it cites
  - Listed in the README's up-front opinions list and in the design's opinions sentence
- **Implied requirements and guidance** in docs/requirements.md, ldl/requirements/requirements/, docs/guidance.md
  - Every capability the opinion assumes is a requirement with met and unmet scenarios
  - Every practice the opinion demands is guidance attached to the steps it applies to
- **Decision and scenarios** in docs/design.md decision log; ldl/requirements/framework/ where the opinion changes framework behaviour
  - The decision log has a row citing the opinion id
  - The unit test tier passes and the discipline review regenerates

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `framework-authoring` set:* What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
- Check the opinion against the tenets before writing it. An opinion that names a tool violates T-01; an opinion that assumes a team size violates T-13. Rewrite until it does not.
- Ids are permanent. Take the next O-nn; never reuse or renumber, even if an earlier opinion was withdrawn.
- Trace forward, all of it. List what the opinion implies for requirements, guidance, disciplines, steps, and the health command, and stage each change in the same change set for the user to commit (O-17). An opinion nothing depends on is a slogan.
- Say what it rejects with the same care as what it holds. The rejected alternatives are what make the opinion reviewable.
- Finish by running the unit tier and regenerating docs/discipline-review.md. Report what changed, file by file.

*Requires: R-04, R-50, R-05, R-16, R-31, R-49 | Tenets: T-01, T-08, T-11, T-12, T-13*

### `/aa-internal-new-tenet`

Add a new tenet to the framework: the principle itself, the scenarios that show it in action, the citations from every discipline and step it governs, and a consistency pass over the opinions and guidance that must now agree with it. Runs only in the aa-sdlc repository.

**Inputs**

- The principle, in one sentence, and the reasoning behind it
- What existing content it governs or contradicts

**Artifacts**

- **Tenet entry** in ldl/framework.governance.ldl and ldl/tenets.template.md, with the next T-nn id
  - A one-line statement in bold followed by a short paragraph of reasoning
  - The introductory sentence that groups tenets by purpose is updated to include it
  - The design's tenet range and any list of tenets elsewhere are updated
- **Scenarios** in ldl/requirements/framework/<tenet-slug>.requirements.ldl
  - Tagged with the tenet id; shows the principle applied in at least three concrete situations
- **Citations and consistency** in workflow disciplines and steps; ldl/framework.governance.ldl; docs/guidance.md
  - Every discipline or step the tenet governs cites it in its tenets list
  - No existing opinion or guidance contradicts it, or the contradiction is resolved in the same change
  - The decision log records it; the unit tier passes; the discipline review regenerates

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `framework-authoring` set:* What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
- A tenet is framework-level or it is not a tenet. If the statement is about how to do a step, it is guidance; if it is a choice among alternatives, it is an opinion. Redirect it to /aa-internal-new-opinion or docs/guidance.md and stop.
- Tenets are few. Before adding one, check whether an existing tenet already covers it; if so, strengthen that tenet's text instead.
- Draft scenarios before the tenet text. If you cannot show the principle applied in three situations, it is too abstract to govern anything.
- Read every opinion and every guidance item against the new tenet and fix what conflicts. A tenet that existing content contradicts is not yet true.
- Ids are permanent. Take the next T-nn; never renumber.

*Requires: R-04, R-50, R-05, R-16, R-31, R-49 | Tenets: T-08, T-12*

### `/aa-internal-new-discipline`

Add a new discipline with everything it needs to be real: its definition with bounded responsibilities and a unique code, at least one step with its command, skill scaffold, and scenarios, its place in the design and vocabulary, and a regenerated discipline review. Runs only in the aa-sdlc repository.

**Inputs**

- The kind of work the discipline owns, and what it does not own
- A proposed 2 or 3 character code and its position in SDLC order
- The steps it starts with

**Artifacts**

- **Discipline definition** in src/aa-sdlc/workflow/disciplines/<id>.yaml
  - Has purpose, owns, does_not_own, hands_off_to, steps, tenets, and a code no other discipline uses
  - Every neighbouring discipline whose boundary changed has its own does_not_own or hands_off_to updated
- **Steps, skills, and scenarios** in workflow/steps/, src/aa-sdlc/skills/<id>/, ldl/requirements/<id>/
  - At least one step, each created as /aa-internal-new-step would create it
  - A skills subfolder with a README naming the discipline and its code
- **Documents and review** in docs/design.md 3.1 table and decision log; docs/vocabulary.md; docs/plan-discipline-review.md; docs/discipline-review.md
  - Listed in the disciplines table with id, code, and kind of work, and in the vocabulary's discipline list
  - Has a row in the review plan; the review document regenerates; the unit tier passes

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `framework-authoring` set:* What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
- A discipline is a kind of work, not a headcount (T-13). If the proposal is really a role in one organisation's chart, it is a process pack, not a core discipline; say so and redirect to /aa-fw-extend.
- Check the boundaries both ways. Every 'owns' in the new discipline must be a 'does not own' or an absence in the disciplines that used to cover it; update them in the same change.
- Pick the code before anything else and check it is unused. Two characters if a natural one exists, three if readability wins; never a code that reads as a common word or command.
- Create each step with the full step plumbing, not a stub. A discipline with an empty steps list cannot be reviewed.
- Ids are permanent; the review plan gets a new row at the right SDLC position, not at the end.

*Requires: R-04, R-50, R-05, R-16, R-31, R-49 | Tenets: T-08, T-13*

### `/aa-internal-new-process`

Add a new process: an ordered set of existing or new steps toward a goal, with its process-level guidance and exit condition, its scenarios, and its place in the design. Runs only in the aa-sdlc repository.

**Inputs**

- The goal the process serves and where it starts and ends
- The steps in order, from any disciplines; any step that does not yet exist

**Artifacts**

- **Process definition** in src/aa-sdlc/workflow/processes/<id>.yaml
  - Has id, name, summary, ordered steps that all exist, process guidance ids, and an exit condition
  - Steps that did not exist were created with /aa-internal-new-step first
- **Scenarios and documents** in ldl/requirements/framework/<process>.requirements.ldl; docs/design.md 3.2 and decision log; docs/discipline-review.md
  - The feature shows the process run end to end and shows any single step run alone (T-03)
  - The design names it if it is a core process; the decision log records it; the review regenerates; the unit tier passes

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `framework-authoring` set:* What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
- A process is described, not enforced (T-03). Never add a step that exists only to check that an earlier step ran; the exit condition says what done looks like, and every step still runs alone.
- Reuse steps before inventing them. If a needed step exists in another process or discipline, list it; a process is an ordering, not an owner.
- Write the exit condition as something /aa-fw-health or a person could check, not as a feeling.
- If the process only makes sense for one organisation, it is a process pack; redirect to /aa-fw-extend.

*Requires: R-04, R-50, R-05, R-16, R-31, R-49 | Tenets: T-03, T-08*

### `/aa-internal-new-step`

Add a new step to an existing discipline with all of its plumbing: the step definition, the command, the skill scaffold, the scenarios, its guidance and requirements, its place in any process, and the documents that list it. Runs only in the aa-sdlc repository.

**Inputs**

- The discipline it belongs to and the unit of work it performs
- The artifacts it produces and the acceptance criteria for each
- The guidance it needs and the requirements that guidance implies

**Artifacts**

- **Step definition** in src/aa-sdlc/workflow/steps/<step>.yaml
  - Has id, name, discipline, command equal to /aa-<code>-<id>, summary, anchor, inputs, artifacts with acceptance, guidance, requires, tenets
  - Listed in its discipline's steps and in any process it belongs to
- **Skill scaffold** in src/aa-sdlc/skills/<discipline>/<step>/SKILL.md
  - Frontmatter name equals the step id, description is present, and aa.requires equals the step's requires
  - Body cites the step's guidance by id and states the artifacts and their locations
- **Scenarios** in ldl/requirements/<discipline>/<step>.requirements.ldl
  - Tagged with the discipline and step; shows the command run with an anchor, without one where anchor is optional, and reporting a failure faithfully
- **Documents and review** in docs/guidance.md for promoted guidance; docs/requirements.md and ldl/requirements/requirements/ for new requirements; docs/design.md; docs/discipline-review.md
  - New shared guidance has an id; new requirements have scenarios; the design's step map is updated if the step traces to the methodology
  - The review regenerates and the unit tier passes

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `framework-authoring` set:* What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
- Name the step by the work, in the imperative, unique across all disciplines: implement, not development-work; fix-bug, not bugfix. The id is the last segment of the command and the skill folder name, so it cannot change later.
- Guidance names categories, never tools (T-01). If the step needs a tool category, declare the requirement and cite it; if it needs a specific tool, the step belongs in a plugin.
- Promote guidance to an id only when a second step shares it; otherwise keep it inline on the step. Do not create G-nn ids speculatively.
- Check every anchor: a step with anchor required must read the ticket and verify the requirement sources it links to first (G-22, G-54) and update it last (G-12); write both into the skill body.
- Run the validator before regenerating the review; a step the validator rejects is not added.

*Requires: R-04, R-50, R-05, R-16, R-31, R-49 | Tenets: T-01, T-08, T-11, T-12*

## 1. Product Management

**Code:** `pd` | **Id:** `product-management` | **Commands:** `/aa-pd-discover-doctrines`, `/aa-pd-define-doctrines`, `/aa-pd-amend-doctrines`, `/aa-pd-check-doctrines`, `/aa-pd-define-outcome`, `/aa-pd-prioritise`, `/aa-pd-iterate`

### Role

Decides what to build and why, and in what order. Owns the outcome the software is meant to achieve, the measure of whether it did, and the roadmap that sequences the work. Product Management answers "should we", Business Analysis answers "what exactly".

**Owns**

- The product's doctrines (O-28), meaning its mission, who it is for, its doctrines, its non-goals, and every amendment to them
- The product outcome and success metrics for each initiative, recorded as the anchor epic
- Prioritisation of the backlog by value, risk, and dependency
- Feedback analysis from users, support, and production data, and the roadmap it produces
- The decision to start, pause, or stop an initiative

**Does not own**

- Detailed requirements and scenarios, which belong to Business Analysis
- Breaking work into tickets, which belongs to Refinement
- Estimation and capacity, which belong to Project Management and Implementation Planning

**Hands off to**

- **Business Analysis** when an initiative has an approved outcome and needs its requirements discovered
- **Refinement** when priorities are set and epics must become a well-formed backlog

*Tenets: T-04, T-13 | Opinions: O-03, O-15, O-18, O-28*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-pd-discover-doctrines` | Discover the doctrines | optional | Doctrine proposal |
| `/aa-pd-define-doctrines` | Define the doctrines | optional | Doctrines page |
| `/aa-pd-amend-doctrines` | Amend the doctrines | optional | Amended doctrine source |
| `/aa-pd-check-doctrines` | Check against the doctrines | none | Doctrine conflict report |
| `/aa-pd-define-outcome` | Define the outcome | optional | Anchor epic |
| `/aa-pd-prioritise` | Prioritise the backlog | optional | Ordered backlog |
| `/aa-pd-iterate` | Analyse feedback and update the roadmap | optional | Product feedback analysis |

### `/aa-pd-discover-doctrines`

Read what an existing product already shows about what it is for, in its code, documents, decision records, and tickets, and propose a mission, who it is for, candidate doctrines, and non-goals, each with the evidence it was drawn from. It proposes; it writes no doctrine.

**Inputs**

- The repository's README, documents folder, and decision records
- The code, for what it does and what it conspicuously does not do
- The knowledge base pages under the project's root, including any doctrines page that already exists
- The epics and recent tickets in the ticket project, through the project's ticket filter

**Artifacts**

- **Doctrine proposal** in returned to the user, and written on the anchor ticket when one is given
  - Proposes a one-sentence mission, who the product is for, candidate doctrines, and non-goals
  - Every proposal names the evidence it was drawn from, by file, decision record, page, or ticket
  - Marks each proposal as stated (written down somewhere) or inferred (implied by what was built), and lists where the sources contradict each other
  - Changes no doctrines page and assigns no D-nn id

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- Read before proposing. Start from what the project says about itself, then hold it against what it built; a stated aim the code contradicts is a contradiction to list, not a doctrine.
- Few and governing. Propose the handful of statements a requirement could actually be checked against, not a list of values; a candidate that no conceivable requirement could violate is not a doctrine.
- Non-goals are evidence too. What the product deliberately leaves out, in decision records, rejected tickets, and scope notes, is where its non-goals come from.
- Where there is nothing to read, say so and recommend /aa-pd-define-doctrines, which asks the user instead.
- Where doctrines already exist, propose only what they miss or what the project now contradicts, and recommend /aa-pd-amend-doctrines for each.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-48 | Tenets: T-04, T-06, T-07 | Opinions: O-28*

### `/aa-pd-define-doctrines`

Write the product's first set of doctrines with the user: a one-sentence mission, who the product is for, a few doctrines with permanent D-nn ids, and its non-goals, on a page in the Overview section of the knowledge base, holding only what the user confirmed.

**Inputs**

- The doctrine proposal from /aa-pd-discover-doctrines, when the project has anything to read
- The user's answers, when it does not
- The Overview section under the project's knowledge root

**Artifacts**

- **Doctrines page** in project governance linked from Overview for LDL, or the Overview page for pages mode
  - Holds a one-sentence mission, who the product is for, at least one doctrine, and the non-goals
  - Every doctrine has a permanent id, numbered from D-01, and a sentence on why it holds
  - Holds only statements the user confirmed or wrote
  - Records the date the set was adopted and links the decision record and the proposal it came from, if any
- **Decision record** in the decision record location the project config names
  - Records adopting the first set of doctrines, with the candidates the user rejected and why

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- One page, one set. If a doctrine source already exists, stop and recommend /aa-pd-amend-doctrines; this step never overwrites a set.
- Where there is no proposal, ask one question at a time, in this order. What is the product for, who is it for, what must it always do, and what must it never become.
- Few and checkable. Push back on a doctrine no requirement could violate, and on more doctrines than anyone will read before deciding; three to seven is usual.
- Write each doctrine as one sentence a requirement can be checked against, followed by why it holds.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-32, R-42, R-48 | Tenets: T-04, T-06 | Opinions: O-18, O-27, O-28*

### `/aa-pd-amend-doctrines`

Add, change, or retire one doctrine or non-goal, deliberately and from evidence, with a decision record that says what changed and why. Ids are permanent; a retired doctrine keeps its id and is marked retired.

**Inputs**

- The doctrine source as it is now
- The evidence for the change: a conflict a step raised (G-57), a /aa-pd-check-doctrines report, or what users, support, or production showed
- The open tickets, approved scenarios, and decision records that cite the doctrine being changed

**Artifacts**

- **Amended doctrine source** in the Overview section under the project's knowledge root
  - A new doctrine takes the next free D-nn id; no id is reused or renumbered
  - A changed doctrine keeps its id, and the page shows its earlier wording or links the version that held it
  - A retired doctrine is marked retired, keeps its id, and links the decision record that retired it
  - Every amendment links its decision record
- **Decision record** in the decision record location the project config names
  - States the doctrine before and after, the evidence, the options considered, and the consequences
  - Lists the tickets, scenarios, and decision records that cited the doctrine and whether each still holds

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- One amendment per run. Each change to the doctrines is its own decision, so it gets its own record and its own run.
- Follow the citations. Before writing the record, find every ticket, scenario, and decision record that cites the doctrine, say which the amendment invalidates, and raise those as questions on their tickets rather than changing them here.
- Evidence, not convenience. If the only reason for the change is the requirement in hand, say so and recommend changing the requirement instead.
- The user decides. Propose the wording and the record, and write them only once the user confirms.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-32, R-48 | Tenets: T-04, T-06, T-07 | Opinions: O-18, O-28*

### `/aa-pd-check-doctrines`

Read the doctrines and report which open tickets, approved scenarios, and decision records conflict with which doctrine or non-goal, and which doctrines nothing cites. Change nothing.

**Inputs**

- The doctrine source
- The open tickets in the ticket project, through the project's ticket filter
- The approved scenarios on the requirement sources under the project's knowledge root
- The decision records

**Artifacts**

- **Doctrine conflict report** in returned to the user; nothing is written
  - Lists every conflict as a pair: the item (ticket, scenario, or decision record) and the doctrine or non-goal it conflicts with, with the sentence in each that disagrees
  - Lists the doctrines and non-goals nothing cites, and the open epics that cite no doctrine
  - Recommends one next command per conflict, such as /aa-pd-amend-doctrines, or /aa-ba-refine-requirements with the ticket id
  - Says which sources could not be read and why, and never reports an unread source as clean

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Change nothing. Read the doctrines, tickets, pages, and records; do not edit, comment, transition, or amend anything, even to record a finding.
- Read only what is this project's (T-14). Take its tickets through the ticket filter in the project config and its pages from under its knowledge root.
- A conflict is specific. Name the doctrine, the item, and the sentence in each that disagree; a vague tension is not a finding.
- Where there are no doctrines, report that alone and recommend /aa-pd-discover-doctrines for a project with anything to read, or /aa-pd-define-doctrines for a new one.

*Requires: R-04, R-50, R-02, R-03, R-48 | Tenets: T-03, T-07, T-10 | Opinions: O-28*

### `/aa-pd-define-outcome`

Write down what an initiative is meant to achieve and how we will know. Produces the anchor epic with a measurable outcome, so every later step can answer "does this serve the outcome".

**Inputs**

- The idea, request, or problem statement
- Existing roadmap and outcomes, to avoid duplicates and find conflicts

**Artifacts**

- **Anchor epic** in the ticket system
  - States the outcome as a change in a measure, not a list of features
  - Names the success metric, its current value, and the target
  - Names who benefits and what they can do afterwards that they cannot do now

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-35** Start every requirement from written goals: the outcome, then the scenarios. When a screenshot or mock-up arrives first, treat it as evidence of what someone wants: write the goals and scenarios it implies, record what it does not show as questions on the ticket, get them confirmed, and only then produce a mock-up from them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-52** Create every ticket as one of the five kinds, in the ticket system's name for it from the project config: an epic for an outcome, a story for one behaviour a user can observe with its scenarios, a task for a buildable piece of a story's plan, a bug for behaviour that contradicts a scenario, a spike for a time-boxed question; link each to its parent (task to story, story to epic).
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Outcome, not output. If the statement can be satisfied by shipping something nobody uses, rewrite it until it cannot.
- Put a number on it. A metric with no baseline is a wish; measure or estimate the current value and say which.
- Say what is out of scope in the same place, so refinement does not have to guess.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-29, R-32, R-41, R-43, R-51, R-48 | Tenets: T-04, T-07 | Opinions: O-15, O-18, O-28*

### `/aa-pd-prioritise`

Order epics and stories by value against the outcome, risk, and dependency, and record why. The ordered backlog lives in the ticket system; the reasoning lives on the tickets.

**Inputs**

- The backlog as it stands in the ticket system
- Outcomes and metrics from define-outcome
- Dependencies and risks surfaced by Refinement, Technical Analysis, and Security

**Artifacts**

- **Ordered backlog** in the ticket system
  - Every item has a rank and a one-line reason on the ticket
  - Items blocked by a dependency are ranked after what blocks them
  - The top of the backlog is ready or in refinement, not raw ideas

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Rank by outcome contribution first, then risk reduction, then cost. When two items tie, prefer the one that retires an unknown.
- Never reorder silently. Every change of rank is a comment on the ticket saying what moved and why, and a demotion of committed work is a decision record (O-18).
- Ask before demoting. If an item someone is working on drops out of the iteration, that is a conversation, not a rank change.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-23, R-32, R-48 | Tenets: T-04, T-06 | Opinions: O-18, O-28*

### `/aa-pd-iterate`

Turn what users, support, and production are saying into decisions: what to enhance, what to fix, what to stop. Produces a feedback analysis and a roadmap update, with new tickets where the answer is "build".

**Inputs**

- User feedback, support tickets, incident post-mortems, and production metrics
- Current roadmap and outcomes

**Artifacts**

- **Product feedback analysis** in the knowledge base, linked from the roadmap epic
  - Feedback is grouped by theme with counts and sources, not by who said it loudest
  - Each theme has a decision: enhance, fix, stop, or wait, with a reason
- **Roadmap update** in the ticket system and the knowledge base
  - Every "enhance" or "fix" decision has a ticket; every "stop" has a closed ticket with the reason

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- Count before you conclude. Compute theme frequencies and metric movements with a tool; do not eyeball a list and call it a trend.
- Separate signal from volume. One report from a critical workflow can outrank twenty from a cosmetic one; say so explicitly when you rank that way.
- Close the loop. Where feedback came from a ticket, comment on it with the decision.
- Where the feedback shows a doctrine no longer describes what the product is for, propose the amendment with that evidence and recommend /aa-pd-amend-doctrines; never decide against a doctrine without saying so.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-32, R-48 | Tenets: T-04, T-07 | Opinions: O-18, O-28 | Methodology: phase 6 step 6.3*

## 2. Business Analysis

**Code:** `ba` | **Id:** `business-analysis` | **Commands:** `/aa-ba-discover`, `/aa-ba-refine-requirements`, `/aa-ba-uat`

### Role

Turns a business need into requirements the whole team can read and a test can execute. Discovers what stakeholders actually need, closes the gaps, writes it as Gherkin scenarios, and later confirms with those stakeholders that what was built is what they meant.

**Owns**

- Discovery with stakeholders and the initial requirements it produces
- Gap analysis, the question log, and getting questions answered
- Requirements as scenarios in feature files, linked to tickets and pages (T-12, O-01)
- User acceptance testing against those scenarios

**Does not own**

- Deciding whether the need is worth pursuing, which belongs to Product Management
- How the requirement will be built, which belongs to Technical Analysis and Development
- Test coverage beyond the stated requirement, which belongs to Testing

**Hands off to**

- **UX Design** when requirements involve user interaction and need mockups to be understood
- **Technical Analysis** when requirements are stable enough to architect against
- **Refinement** when scenarios exist and must become tickets

*Tenets: T-04, T-07, T-12 | Opinions: O-01, O-15*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-ba-discover` | Run discovery | required | Initial requirements |
| `/aa-ba-refine-requirements` | Refine requirements | required | Requirement sources |
| `/aa-ba-uat` | User acceptance testing | required | UAT test cases |

### `/aa-ba-discover`

Capture what stakeholders need, as they say it and as they mean it. Produces the initial requirements as draft scenarios and a question log of everything not yet answered.

**Inputs**

- The anchor epic and its outcome
- Stakeholder input: a conversation, a transcript, a document, or a session with the user
- Existing system documentation and the project's requirement sources
- Any screenshot or mock-up offered as the request, treated as evidence rather than as the requirement (O-15)

**Artifacts**

- **Initial requirements** in the knowledge base, as Draft scenarios on requirement sources under the project's Requirements section (in the documents folder where no knowledge base is in scope), tagged with the epic
  - Every stated need is a scenario or an explicit non-requirement
  - Business objectives and scope boundaries appear in the feature description
  - Every feature and scenario has its id, and the epic links to each source and its scenario ids
- **Question log** in the anchor epic, as open questions
  - Every unanswered question has context and an owner

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-35** Start every requirement from written goals: the outcome, then the scenarios. When a screenshot or mock-up arrives first, treat it as evidence of what someone wants: write the goals and scenarios it implies, record what it does not show as questions on the ticket, get them confirmed, and only then produce a mock-up from them.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Write it as Gherkin from the first pass. A requirement captured in prose has to be translated later and loses something each time; a Draft scenario on a requirement source can be wrong in a way everyone can see, and the repository gets it only once it is Approved.
- Ask the confirming question, not the leading one. "So when X happens you need Y?" invites agreement; "What happens when X?" invites the truth.
- Record what was not said. Silence on error cases, permissions, and edge conditions is a question, not an assumption.
- A picture is a witness, not a specification. When the request arrives as a screenshot or mock-up, write the goals and scenarios it implies, log what it does not show as questions, and let the mock-up be regenerated from the confirmed scenarios later (O-15).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-16, R-29, R-48 | Tenets: T-04, T-06, T-12 | Opinions: O-01, O-15, O-28 | Methodology: phase 1 step 1.1*

### `/aa-ba-refine-requirements`

Close the gaps. Turn draft scenarios into complete, unambiguous, testable ones; record the technical constraints they must live within; link every scenario to its ticket and source.

**Inputs**

- Draft scenarios on their requirement sources and the question log from discover
- Answers from stakeholders
- Technical constraints from Technical Analysis and Security, if available

**Artifacts**

- **Requirement sources** in the configured requirements source
  - Every scenario has concrete Given, When, Then steps with no "should work correctly"
  - Every scenario the stakeholder confirmed is Approved and tagged with its ticket; the ticket links to the source and the scenario ids
  - Ambiguities are resolved or recorded as open questions on the ticket
- **Technical constraints document** in the knowledge base, linked from the epic
  - Lists the constraints (platform, integration, compliance, performance) the scenarios must satisfy, each with its source

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-35** Start every requirement from written goals: the outcome, then the scenarios. When a screenshot or mock-up arrives first, treat it as evidence of what someone wants: write the goals and scenarios it implies, record what it does not show as questions on the ticket, get them confirmed, and only then produce a mock-up from them.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- One behaviour per scenario. If a scenario needs "and" in its Then to describe two outcomes that could fail independently, split it.
- Make it executable in principle. Every step must be something a test could observe; if it cannot be observed, it is not a requirement, it is a hope.
- Trace every change. Change the scenario in its requirement source first; the ticket's acceptance criteria follow the page and the repository gets the change by pulling it (T-12). Never edit the ticket first, and never edit a feature file.
- A scenario is Approved when the stakeholder confirms it, not when it reads well. Until then it stays Draft on the page and never reaches the repository.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-16, R-29, R-42, R-48 | Tenets: T-07, T-12 | Opinions: O-01, O-15, O-28 | Methodology: phase 1 step 1.2*

### `/aa-ba-uat`

Confirm with the people who asked for it that what was built is what they meant. Walks stakeholders through the scenarios against the built software and records acceptance or the gap.

**Inputs**

- The feature files for the ticket or release, freshly generated from their requirement sources
- A deployed environment the stakeholder can use
- The tests Development and Testing wrote, as evidence

**Artifacts**

- **UAT test cases** in the generated feature files, as the scenarios themselves, plus a walkthrough order on the ticket
  - Every scenario for the ticket is covered by the walkthrough
- **UAT results report** in the anchor ticket, linked from the knowledge base page
  - Each scenario is marked accepted or not, by whom, with the gap described where not
  - Every gap is a new ticket or a scenario change, never a note that fades

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Test the scenario, not the demo. Walk the stakeholder through the Given, When, Then as written; if they want something else, that is a requirement change, and it goes through the requirement source.
- A gap is not a failure of the build if the scenario was met. Record it as a new requirement so Development is not blamed for a discovery miss.
- Record acceptance by name. "Accepted by the product owner on this date" is evidence; "UAT passed" is not.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16, R-17, R-41, R-43, R-51 | Tenets: T-06, T-07, T-12 | Methodology: phase 5 step 5.2*

## 3. UX Design

**Code:** `ux` | **Id:** `ux-design` | **Commands:** `/aa-ux-prototype`, `/aa-ux-review-ux`

### Role

Makes requirements tangible before they are built and checks the result against real use afterwards. Produces mockups and prototypes that stakeholders react to, and reviews the built software for how people actually interact with it.

**Owns**

- Mockups and interactive prototypes for requirements with a user interface
- Interaction and flow design: what the user does, in what order, and what they see
- Usability review of built features and the tickets it raises

**Does not own**

- The requirement itself, which belongs to Business Analysis
- Visual brand or design system, which is a plugin or project concern
- Front-end implementation, which belongs to Development

**Hands off to**

- **Business Analysis** when a prototype changes or clarifies a requirement, so the scenarios must change
- **Development** when an approved prototype is ready to build from

*Tenets: T-06, T-07 | Opinions: O-15*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-ux-prototype` | Prototype | required | Mockups |
| `/aa-ux-review-ux` | Review interaction | required | Usability findings |

### `/aa-ux-prototype`

Make the requirement visible before it is built. Produces mockups and, where the interaction matters, an interactive prototype that stakeholders can react to, and feeds what they say back into the scenarios.

**Inputs**

- The confirmed (Approved) scenarios for the ticket or epic, generated from their requirement sources; a mock-up is made from them, never before them (O-15)
- Existing design system or conventions in the project, if any
- The technical constraints document

**Artifacts**

- **Mockups** in the documents folder or the design tool the project uses, linked from the ticket and source
  - Every scenario with a user interface has at least one mockup showing its When and Then
  - Every mockup names the scenarios it renders (O-15)
  - Variations are labelled with what question each answers
- **Interactive prototype** in linked from the ticket
  - Covers the primary flow end to end; a stakeholder can complete the scenario's When without help

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-35** Start every requirement from written goals: the outcome, then the scenarios. When a screenshot or mock-up arrives first, treat it as evidence of what someone wants: write the goals and scenarios it implies, record what it does not show as questions on the ticket, get them confirmed, and only then produce a mock-up from them.
- **G-36** Generate every mock-up from confirmed scenarios and name on it the scenarios it renders. Behaviour a mock-up shows that no scenario states is a question on the ticket, not a requirement; change the scenario first, then the mock-up (T-12).
- Prototype the flow, not the pixels. The question a prototype answers is "is this the right interaction", and polish hides that question.
- Scenarios first, always. If asked for a mock-up with no confirmed scenarios behind it, write or request them first; a mock-up that shows behaviour no scenario states is a question on the ticket, not a requirement (O-15).
- Show the unhappy path. A mockup that only shows success leaves the error states to be invented at implementation time.
- Feed changes back through the requirement source. If the prototype review changes what the user needs, propose the change to the scenario on its page for its owner to approve, then change the prototype (T-12).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-16, R-29 | Tenets: T-06, T-12 | Opinions: O-15 | Methodology: phase 1 step 1.3*

### `/aa-ux-review-ux`

Use the built software the way a user would and record where the interaction fails the scenario, the prototype, or plain sense. Raises tickets for what it finds.

**Inputs**

- The deployed or locally running feature
- The scenarios, freshly generated from their requirement sources, and the prototype

**Artifacts**

- **Usability findings** in the anchor ticket and the knowledge base page
  - Each finding names the scenario or flow, what was expected, what happened, and the severity
  - Each finding with severity above cosmetic is a ticket

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-36** Generate every mock-up from confirmed scenarios and name on it the scenarios it renders. Behaviour a mock-up shows that no scenario states is a question on the ticket, not a requirement; change the scenario first, then the mock-up (T-12).
- Follow the scenario literally first, then wander. The literal pass finds what was missed; the wander finds what was never imagined.
- Distinguish defect from design. "It does not do what the scenario says" goes to Development; "the scenario was wrong" goes to Business Analysis as a requirement change.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16, R-29 | Tenets: T-07 | Opinions: O-15 | Methodology: phase 5*

## 4. Technical Analysis

**Code:** `ta` | **Id:** `technical-analysis` | **Commands:** `/aa-ta-architect`, `/aa-ta-decide`, `/aa-ta-spike`

### Role

Decides how the system will be shaped and records why. Produces the architecture, the technology choices, and the decision records that let anyone later understand what was considered and rejected. Investigates unknowns with time-boxed spikes rather than guesses.

**Owns**

- System architecture and its diagrams
- Technology stack choices and the constraints they impose
- Decision records for every significant technical decision (G-41)
- Time-boxed spikes to resolve technical unknowns

**Does not own**

- Security threat modelling, which belongs to Security, though it consumes the result
- Implementation planning for a single ticket, which belongs to Implementation Planning
- Infrastructure and pipelines, which belong to Operations

**Hands off to**

- **Security** when an architecture exists and must be threat modelled
- **Refinement** when technical constraints are known and the backlog can be shaped
- **Implementation Planning** when a ticket needs a plan within the agreed architecture

*Tenets: T-01, T-04 | Opinions: O-04, O-18, O-20*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-ta-architect` | Architect | required | System architecture |
| `/aa-ta-decide` | Record a decision | required | Decision record |
| `/aa-ta-spike` | Spike | required | Spike finding |

### `/aa-ta-architect`

Decide the shape of the system for an epic or initiative: components, boundaries, integrations, data, and the technology stack, each with the reason. Produces the architecture and the decision records that back it.

**Inputs**

- The requirement sources the epic links to, exported as feature files, and the technical constraints document
- The existing architecture and decision records
- Organisational standards from the enterprise or team scope

**Artifacts**

- **System architecture** in the documents folder, linked from the knowledge base page and the epic
  - Shows components, their responsibilities, and every integration boundary
  - Every scenario can be traced to the components that satisfy it
  - Every component, boundary, and extension point names the scenario that requires it or the decision record that justifies it (O-20)
- **Technology stack document** in the knowledge base
  - Every technology choice has a decision record
  - Constraints imposed on Development and Operations are explicit

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-23** State a time box for any open-ended investigation before starting it, stop when it is reached, and report what was found either way.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-43** Design for the scenarios that exist, not the ones you expect: choose the simplest structure that satisfies them, and add an abstraction, extension point, configuration option, or feature only when a scenario requires it or a decision record justifies it, naming which. In review, code or structure that serves no scenario is a finding, and so is a fourth copy of the same code where one named thing would do.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- Decide the fewest things that let work start. Every decision made before it is needed is a decision made with the least information.
- Name the alternatives you rejected. An architecture without rejected options is a preference, not a decision (G-41).
- Constrain, do not prescribe. Say what a component must guarantee, not how its code must look; the how belongs to Implementation Planning and the stack.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-06, R-32, R-34, R-42, R-48 | Tenets: T-01, T-04 | Opinions: O-04, O-18, O-20, O-28 | Methodology: phase 1 step 1.4*

### `/aa-ta-decide`

Record one significant technical decision: the context, the options, the choice, and the consequences, so the next person can understand it without asking. Standalone so that decisions made mid-implementation are captured too.

**Inputs**

- The decision to be made or just made, and the anchor ticket it arose from
- Existing decision records that touch the same area

**Artifacts**

- **Decision record** in the knowledge base, or the documents folder as a numbered record, linked from the ticket
  - States context, options considered, the decision, and consequences
  - Is numbered next in the repository sequence, dated, and immutable once accepted; a reversal is a new record that supersedes it and links back (O-18)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-43** Design for the scenarios that exist, not the ones you expect: choose the simplest structure that satisfies them, and add an abstraction, extension point, configuration option, or feature only when a scenario requires it or a decision record justifies it, naming which. In review, code or structure that serves no scenario is a finding, and so is a fourth copy of the same code where one named thing would do.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- **G-58** Change the doctrines only deliberately and from evidence: a conflict G-57 raised, or what users, support, or production showed. Propose each doctrine with the evidence beside it, drawn from the project's code, documents, decision records, and tickets wherever there is anything to read, and write only what the user confirms. Record every amendment after the first set as a decision record that says what changed and why. Give a new doctrine the next `D-nn` id; never reuse or renumber one, and mark a retired doctrine retired rather than deleting it. Never edit a doctrine to fit the requirement in hand.
- Short enough to read, complete enough to trust. One screen. If it needs more, the decision is several decisions.
- Record the losing options with the same care as the winner; the next person will ask about them first.
- Write it when it happens. A decision reconstructed a month later is a story, not a record.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-06, R-32, R-34, R-42, R-48 | Tenets: T-04 | Opinions: O-04, O-18, O-20, O-28*

### `/aa-ta-spike`

Resolve a technical unknown with a time-boxed investigation that produces an answer, not a product. Throwaway code is expected; the finding is the artifact.

**Inputs**

- The question the spike must answer, stated on the ticket
- The time box

**Artifacts**

- **Spike finding** in the anchor ticket, with a decision record if the finding decides something
  - Answers the stated question, or states why it could not and what would
  - Names what was tried, what was learned, and what to do next
  - Spike code is clearly marked as not for production and is not merged to the main branch

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-23** State a time box for any open-ended investigation before starting it, stop when it is reached, and report what was found either way.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-52** Create every ticket as one of the five kinds, in the ticket system's name for it from the project config: an epic for an outcome, a story for one behaviour a user can observe with its scenarios, a task for a buildable piece of a story's plan, a bug for behaviour that contradicts a scenario, a spike for a time-boxed question; link each to its parent (task to story, story to epic).
- Write the question before the code. A spike without a question becomes a prototype without a purpose.
- Stop at the time box. Report what you have; an unanswered question with evidence is more useful than a late answer.
- Never let spike code become the implementation by accident. If it is good enough to keep, that is a decision to record and a ticket to implement properly.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-32, R-41, R-43, R-51 | Tenets: T-07 | Opinions: O-18*

## 5. Security

**Code:** `sec` | **Id:** `security` | **Commands:** `/aa-sec-threat-model`, `/aa-sec-security-test`, `/aa-sec-maintain-security`

### Role

Finds what could go wrong before an attacker does. Threat models the architecture, turns the mitigations into requirements, tests the built system for the weaknesses that matter, and keeps dependencies, secrets, and compliance evidence current over the life of the system.

**Owns**

- Threat models and the security requirements they produce as scenarios
- Security testing of the built system and the compliance report
- Dependency and secret hygiene, patching, and compliance audit evidence

**Does not own**

- Fixing the defects it finds, which belongs to Development via tickets it raises
- Infrastructure hardening, which belongs to Operations against Security's requirements
- Functional testing, which belongs to Testing

**Hands off to**

- **Refinement** when mitigations must become tickets on the backlog
- **Development** when a security defect is found and needs a fix
- **Operations** when an infrastructure or pipeline control is required

*Tenets: T-07, T-11 | Opinions: O-18, O-22*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-sec-threat-model` | Threat model | required | Threat model |
| `/aa-sec-security-test` | Security test | required | Security test results |
| `/aa-sec-maintain-security` | Maintain security and compliance | required | Security patch log |

### `/aa-sec-threat-model`

Work through what could go wrong with the architecture from an attacker's view, decide which threats matter, and turn each mitigation into a security requirement as a scenario and a ticket.

**Inputs**

- The system architecture and technology stack document
- The requirement sources the epic links to, exported as feature files, for data flows and trust boundaries
- Organisational security standards from the enterprise scope, if any

**Artifacts**

- **Threat model** in the knowledge base, linked from the epic
  - Every trust boundary and data flow in the architecture is considered
  - Every threat is rated and has a decision: mitigate, accept, or transfer, with a reason
- **Security requirements** in the configured requirements source as scenarios, and the backlog as tickets
  - Every mitigation is a scenario a test can verify and a ticket someone can build

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- Follow the data. Start from what is valuable and trace how it moves; threats appear at every boundary it crosses.
- Accept explicitly. An accepted risk with a named owner and a reason is a decision; an unmentioned risk is a surprise.
- Make mitigations testable. "Validate input" is not a requirement; "Given a payload over the size limit, then the request is rejected with a logged event" is.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-16, R-32 | Tenets: T-07, T-11, T-12 | Opinions: O-18*

### `/aa-sec-security-test`

Test the built system for the weaknesses the threat model and common weakness classes predict, and produce evidence for the compliance report. Raises tickets for what it finds.

**Inputs**

- The threat model and security scenarios
- The built and deployed system, or the code and dependencies for static checks
- The project's security tooling category: static analysis, dependency scanning, dynamic testing

**Artifacts**

- **Security test results** in the anchor ticket, with the run output in the documents folder or test system
  - Every security scenario has a result; every finding has a severity and a ticket
  - Findings are reproducible from the recorded steps
- **Security compliance report** in the knowledge base
  - Maps each control the organisation requires to the evidence that it is met, or the ticket that will meet it

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- Test against the model first, the checklist second. The threat model says what matters here; the checklist says what matters everywhere.
- Never test a production system without written permission on the ticket. Prefer a production-like environment.
- Report findings without drama and without softening. Severity comes from impact and likelihood, not from how it will be received.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-11 | Tenets: T-06, T-07 | Methodology: phase 3 step 3.4*

### `/aa-sec-maintain-security`

Keep the system safe after release: patch dependencies, rotate and remove secrets, review access, and keep the compliance evidence current. Recurring; each run anchors on a maintenance ticket.

**Inputs**

- Dependency and vulnerability reports from the project's tooling
- The compliance report and the controls it must evidence
- Secrets and access inventories where the project keeps them

**Artifacts**

- **Security patch log** in the knowledge base, with each patch as a ticket
  - Every known vulnerability above the agreed threshold is patched, accepted with a reason, or ticketed with a date
- **Compliance audit evidence** in the knowledge base
  - Every control has current evidence or an open ticket

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-38** Never commit a secret value. Commit a configuration template that names every key with a placeholder for each secret, and record in the development environment configuration where each secret comes from and how a fresh clone obtains it.
- Patch in small, tested steps. A dependency update is a change like any other: branch, test, review, merge (G-08). Make it with the package manager so the lock file and transitive graph move together; never edit a version by hand (O-22).
- Never commit, log, or paste a secret, including in the report of having found one. Reference where it was, not what it was.
- Treat "no findings" as a finding to verify. Confirm the scanner ran against the current code before reporting clean.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11 | Tenets: T-07 | Opinions: O-16, O-22 | Methodology: phase 6 step 6.4*

## 6. Refinement

**Code:** `rf` | **Id:** `refinement` | **Commands:** `/aa-rf-plan-work`, `/aa-rf-refine-ticket`

### Role

Turns requirements and priorities into a backlog of tickets that are ready to plan and build. Every ticket that leaves Refinement has scenarios, acceptance criteria, and a size, and is small enough to finish in one iteration.

**Owns**

- Breaking epics into stories and tasks in the ticket system
- Making a single ticket ready: scenarios linked, acceptance criteria checkable, size agreed
- The definition of ready, and holding tickets to it

**Does not own**

- Priority order, which belongs to Product Management
- Writing new requirements, which belongs to Business Analysis; Refinement links, splits, and clarifies
- Committing tickets to an iteration, which belongs to Project Management

**Hands off to**

- **Project Management** when tickets are ready and an iteration can be planned
- **Implementation Planning** when a ready ticket is picked up for build
- **Business Analysis** when refinement finds a requirement gap that needs discovery, not splitting

*Tenets: T-04, T-08 | Opinions: O-03, O-10, O-13*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-rf-plan-work` | Break work into tickets | required | Stories and tasks |
| `/aa-rf-refine-ticket` | Make a ticket ready | required | Ready ticket |

### `/aa-rf-plan-work`

Turn an epic and the scenarios in its requirement sources into stories and tasks in the ticket system, each small enough to finish in one iteration, each linked to the source and the scenarios it delivers.

**Inputs**

- The anchor epic, its outcome, and its requirement sources in the knowledge base
- The architecture and technical constraints
- Priority from Product Management

**Artifacts**

- **Stories and tasks** in the ticket system, as children of the epic
  - Every Approved scenario on the epic's requirement sources is linked to exactly one story, which links to its page and names the scenario ids
  - Every such scenario carries its story's ticket tag in its requirement source (G-19)
  - Every story can be finished in one iteration by one person or agent
  - Dependencies between stories are recorded as links, not prose

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-52** Create every ticket as one of the five kinds, in the ticket system's name for it from the project config: an epic for an outcome, a story for one behaviour a user can observe with its scenarios, a task for a buildable piece of a story's plan, a bug for behaviour that contradicts a scenario, a spike for a time-boxed question; link each to its parent (task to story, story to epic).
- Split by scenario, not by layer. A story that delivers one scenario end to end can be tested; a "backend story" and a "frontend story" cannot until both are done.
- Keep the epic's outcome on every story. A story that cannot say which outcome it serves is either mis-filed or unnecessary.
- Do not invent requirements while splitting. A gap found here goes back to Business Analysis as a question, not forward as a guess.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16, R-23, R-41, R-43, R-51 | Tenets: T-04, T-08, T-12*

### `/aa-rf-refine-ticket`

Bring one ticket to the definition of ready: scenarios linked and complete, acceptance criteria checkable, size agreed, dependencies clear, questions answered or owned.

**Inputs**

- The ticket and its linked scenarios on their requirement sources
- Open questions on the ticket
- The team's definition of ready from the project config or knowledge base

**Artifacts**

- **Ready ticket** in the ticket system
  - Meets every item of the definition of ready, or says which item it does not and why it proceeds anyway
  - Acceptance criteria are the scenarios, not a restatement of them
  - Size is recorded with the implementation thinking that grounds it, and cites it
  - Records the repository revision and the requirement source versions the scenarios were checked against (O-13, G-54)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-31** When a ticket is refined or its plan is confirmed, record on the ticket the repository revision its scenarios and plan were checked against.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Read the scenarios before the ticket description. The description is what someone thought; the scenarios are what was agreed.
- Size from the thinking, not the title. Before putting a number on it, write on the ticket what changes, what is unknown, and what could go wrong, at a depth that matches the stakes; a sentence for a small change, a full plan-implementation for a large one (O-10).
- A ticket with an unanswered question that changes the scope is not ready, however small it looks.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16, R-23, R-27, R-41, R-43, R-51 | Tenets: T-04, T-07 | Opinions: O-10, O-13*

## 7. Project Management

**Code:** `pm` | **Id:** `project-management` | **Commands:** `/aa-pm-plan-iteration`, `/aa-pm-status`, `/aa-pm-retrospective`

### Role

Keeps the work flowing and visible. Plans iterations against capacity, reports status from the ticket system rather than from memory, and runs retrospectives that turn what happened into what changes next.

**Owns**

- Iteration planning: what is committed, against what capacity
- Status reporting derived from the ticket system and source control
- Retrospectives and the improvement backlog they produce
- Impediment tracking and escalation
- Protecting the current runnable outcome's integration lane and reporting actual user operations and integration blockers

**Does not own**

- What to build or in what order, which belongs to Product Management
- Whether a ticket is ready, which belongs to Refinement
- Incident coordination, which belongs to Support

**Hands off to**

- **Implementation Planning** when an iteration is planned and tickets are assigned
- **Product Management** when a retrospective or status report changes priorities or the roadmap

*Tenets: T-04, T-07, T-13 | Opinions: O-03, O-18*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-pm-plan-iteration` | Plan an iteration | optional | Iteration plan |
| `/aa-pm-status` | Report status | optional | Status report |
| `/aa-pm-retrospective` | Run a retrospective | optional | Workflow health report |

### `/aa-pm-plan-iteration`

Commit a set of ready tickets to an iteration against known capacity, in priority order, and record the commitment and the risks in the ticket system.

**Inputs**

- The ordered backlog and which tickets are ready
- Capacity for the iteration, whatever unit the team uses
- Carry-over from the previous iteration and its reasons

**Artifacts**

- **Iteration plan** in the ticket system, as the iteration or milestone with its committed tickets
  - Committed size does not exceed capacity, or the overage is explicit and agreed
  - Every committed ticket is ready; none is blocked by an uncommitted one
  - Risks and assumptions are recorded on the iteration

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-62** Protect a continuous integration lane for the current runnable outcome; supporting work names the blocker it removes, and complete an active bounded checkpoint before redirecting noncritical work. Report first working behavior, first real join, setup-invalidated runs, next executable user operation and the age of the current integration failure; ticket, component and test counts alone are not delivery.
- Fill in priority order and stop at capacity. Do not pull a lower item over a higher one because it is smaller unless the higher one is blocked.
- Capacity is computed, not felt. Use the team's actual completed size from recent iterations, calculated with a tool (G-02).
- Commitment is a proposal until the people doing the work agree; present it and ask.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-23 | Tenets: T-06, T-07, T-13*

### `/aa-pm-status`

Produce a status report for an iteration, epic, or release from the ticket system and source control, not from memory or opinion: done, in progress, blocked, at risk, and why.

**Inputs**

- The ticket system state for the scope requested
- Source control activity: branches, merge requests, and their state
- The previous status report, for what changed

**Artifacts**

- **Status report** in returned to the user; posted to the knowledge base or the iteration ticket if asked
  - Every claim traces to a ticket or a merge request
  - Blocked and at-risk items name the blocker and who owns unblocking it
  - Says what changed since the last report
  - Names demonstrated user operations, the next missing real join, its owner and the age of an unresolved integration failure

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-62** Protect a continuous integration lane for the current runnable outcome; supporting work names the blocker it removes, and complete an active bounded checkpoint before redirecting noncritical work. Report first working behavior, first real join, setup-invalidated runs, next executable user operation and the age of the current integration failure; ticket, component and test counts alone are not delivery.
- Count with a tool and quote the count. "Most tickets are done" is not status; "14 of 19 committed tickets are done, 3 in review, 2 blocked" is.
- Report the blocked item before the finished ones. The reader can act on a blocker; they cannot act on praise.
- Say what you could not see. If a system was unreachable, the report says so rather than silently omitting it.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01 | Tenets: T-04, T-07*

### `/aa-pm-retrospective`

Look at what actually happened in an iteration, release, or quarter, using the record rather than recollection, and turn it into a small number of concrete improvements with owners and tickets.

**Inputs**

- Ticket system history: cycle times, carry-over, blockers, reopened tickets
- Incident and post-mortem records for the period
- Input from the people involved, where the user provides it

**Artifacts**

- **Workflow health report** in the knowledge base
  - States what the data shows before what people felt, and distinguishes the two
  - Names the top three things to keep and the top three to change
- **Process improvement backlog** in the ticket system
  - Every "change" is a ticket with an owner and a way to tell whether it worked

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-62** Protect a continuous integration lane for the current runnable outcome; supporting work names the blocker it removes, and complete an active bounded checkpoint before redirecting noncritical work. Report first working behavior, first real join, setup-invalidated runs, next executable user operation and the age of the current integration failure; ticket, component and test counts alone are not delivery.
- Measure first, then ask. Present the numbers before opinions so the discussion is about causes, not impressions.
- Three changes, not thirty. An improvement backlog nobody works is a complaint log.
- Check the last retrospective's changes first. If they were not done, that is the first finding.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-32 | Tenets: T-07, T-13 | Opinions: O-18 | Methodology: phase 6 step meta*

## 8. Implementation Planning

**Code:** `ip` | **Id:** `implementation-planning` | **Commands:** `/aa-ip-plan-implementation`, `/aa-ip-breakdown-tasks`

### Role

Plans how one ticket will be built before anyone builds it. Reads the scenarios, the architecture, and the code that exists, and writes a plan the ticket carries: what changes, where, in what order, with what tests, and what could go wrong.

**Owns**

- The implementation plan on the anchor ticket
- Breaking a plan into tasks when the ticket is too large to plan as one change
- Identifying risks, unknowns, and dependencies before build starts

**Does not own**

- Architecture decisions, which belong to Technical Analysis; a plan works within them
- Writing code, which belongs to Development
- Sizing for prioritisation, which belongs to Refinement; a plan may revise it (O-10)

**Hands off to**

- **Development** when the plan is written and confirmed
- **Technical Analysis** when planning reveals a decision or unknown bigger than the ticket

*Tenets: T-06, T-07 | Opinions: O-10, O-13, O-20*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-ip-plan-implementation` | Plan an implementation | required | Implementation plan |
| `/aa-ip-breakdown-tasks` | Break a plan into tasks | required | Tasks |

### `/aa-ip-plan-implementation`

Before building a ticket, write down how: which files and components change, in what order, what tests prove each step, what could go wrong, and what is still unknown. The plan lives on the ticket and is confirmed before build starts.

**Inputs**

- The ready ticket, its scenarios, and the implementation thinking its size was based on
- The architecture, decision records, and technical constraints
- The current code, read, not remembered
- What changed in the linked requirement sources, their feature files, and the code since the ticket was refined (O-13)

**Artifacts**

- **Implementation plan** in the anchor ticket
  - Names scenarios, boundaries, invariants, owned paths, proof and the next runnable join at a depth proportionate to the change
  - Names the risks and unknowns, and how each will be resolved or accepted
  - Says which tiers of test the change touches (O-07)
  - Confirmed by the user or the ticket owner before implement runs
  - Records the repository revision and the requirement source versions it was written against (O-13)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-23** State a time box for any open-ended investigation before starting it, stop when it is reached, and report what was found either way.
- **G-28** Before recording a size, write on the ticket how the work will be built (what changes, what is unknown, what could go wrong) at a depth that matches the stakes, and cite that reasoning from the size. If a number is needed before that thinking exists, give a range labelled as a guess, do not record it as the size, and never commit an iteration on it.
- **G-31** When a ticket is refined or its plan is confirmed, record on the ticket the repository revision its scenarios and plan were checked against.
- **G-32** Before starting work on a ticket, compare the repository at the revision recorded on the ticket with the current head, list the changes to the linked feature files and to the files the plan names, and record on the ticket whether the scenarios and plan still hold. A conflict goes back to refinement as a question on the ticket; never absorb it silently or start anyway without saying so.
- **G-43** Design for the scenarios that exist, not the ones you expect: choose the simplest structure that satisfies them, and add an abstraction, extension point, configuration option, or feature only when a scenario requires it or a decision record justifies it, naming which. In review, code or structure that serves no scenario is a finding, and so is a fourth copy of the same code where one named thing would do.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Read the code you will change before planning the change. A plan written from the architecture diagram alone will meet the real code and lose.
- Check the ticket against the repository and its sources first. If the requirement sources, the feature files, or the code moved since refinement, say what changed and whether the scenarios still hold before planning against them (O-13).
- Plan the tests with the steps. A step with no test is a step you cannot know is done.
- Plan the smallest change that makes the scenarios pass. A step that adds an option, a generalisation, or a feature no scenario needs comes out of the plan (O-20).
- Prefer the plan that can be abandoned halfway. Order changes so that stopping after any step leaves the system working.
- Shorten an over-specified brief before splitting; split only when scope, risk or dependencies prevent coherent implementation and review.
- Check the size against the plan. If the plan reveals more than the sizing reasoning saw, revise the size on the ticket and say why (O-10).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-05, R-16, R-23, R-27, R-34, R-41, R-43, R-51 | Tenets: T-06, T-07 | Opinions: O-10, O-13, O-20*

### `/aa-ip-breakdown-tasks`

When a confirmed plan is too large to build as one change, split it into tasks on the ticket, each independently buildable and testable, with their order and dependencies.

**Inputs**

- The confirmed implementation plan

**Artifacts**

- **Tasks** in the ticket system, as children or a checklist of the anchor ticket
  - Each task maps to one or more plan steps and names its test
  - Order and dependencies are explicit
  - The sum of the tasks is the whole plan; nothing is left implicit

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
- **G-52** Create every ticket as one of the five kinds, in the ticket system's name for it from the project config: an epic for an outcome, a story for one behaviour a user can observe with its scenarios, a task for a buildable piece of a story's plan, a bug for behaviour that contradicts a scenario, a spike for a time-boxed question; link each to its parent (task to story, story to epic).
- A task is done when its test passes and its change is committed, not when its code exists.
- Keep tasks at a size where the first commit is an hour away, not a day.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-41, R-43, R-51 | Tenets: T-07*

## 9. Development

**Code:** `dev` | **Id:** `development` | **Commands:** `/aa-dev-setup-environment`, `/aa-dev-implement`, `/aa-dev-fix-bug`, `/aa-dev-review`, `/aa-dev-finish-branch`, `/aa-dev-optimize`

### Role

Builds the software and proves it meets the requirement. Every change ships with the tests that show its scenarios pass, is reviewed, and is merged on a branch that references its ticket. Development owns "it works"; Testing owns "and here is what we did not think of".

**Owns**

- Application code, schema, migrations, and integration code for a ticket
- Proving delivered scenarios at justified test tiers, with integration at changed boundaries and happy-path end-to-end proof for user-visible flows (O-08, G-20)
- Code review and merge
- Defect fixes, reproduced before fixed
- Performance optimisation of existing code

**Does not own**

- Test coverage beyond the requirement (negative and edge-case end-to-end, boundaries, states, concurrency, exploratory), which belongs to Testing
- Deciding what a ticket means, which belongs to Business Analysis and Refinement
- Deploying to production, which belongs to Release Management

**Hands off to**

- **Testing** when a ticket's tests pass and the suite should be extended beyond the requirement
- **Release Management** when merged work is ready to be included in a release
- **Documentation** when a change affects user or developer documentation

*Tenets: T-04, T-05, T-07 | Opinions: O-02, O-06, O-07, O-08, O-11, O-12, O-13, O-14, O-16, O-17, O-19, O-20, O-21, O-22, O-23, O-25*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-dev-setup-environment` | Set up the development environment | required | Repository structure |
| `/aa-dev-implement` | Implement a ticket | required | Application code |
| `/aa-dev-fix-bug` | Fix a defect | required | Reproducing test |
| `/aa-dev-review` | Review code | required | Review findings |
| `/aa-dev-finish-branch` | Finish a branch | required | Merge request |
| `/aa-dev-optimize` | Optimise performance | required | Optimisation implementation report |

### `/aa-dev-setup-environment`

Make a fresh clone buildable and testable: fill in the root scripts, configure the tools the stack needs, and record anything a new developer must do by hand.

**Inputs**

- The technology stack document and constraints
- The stub root scripts from aa init, or the existing scripts
- Tech-stack plugins in scope

**Artifacts**

- **Repository structure** in the repository root
  - Follows the conventional structure or maps to it in the project config (O-05)
- **Working root scripts** in the repository root
  - initialize, build, test, and pack each run to completion on a fresh clone (O-06)
  - test accepts a tier parameter and each tier has a home (O-07)
  - build accepts a lint switch that runs the formatter check and every configured static analyser; each analyser reads a committed rule set whose baseline and departures are in a decision record; languages with no known analyser are recorded in the development environment configuration (O-21)
  - The e2e tier starts the system and its dependencies in containers from definitions in the repository, where the stack allows (O-12)
- **Development environment configuration** in the documents folder
  - Anything not automated by initialize is written down as a step with a reason
  - Names where every secret comes from and how a fresh clone obtains it; no secret value is committed (O-16)
  - Environment-specific settings are in one environment template per environment; functional settings are in the application configuration once; no key is in both (O-25)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-29** Put every pipeline step's logic in a root script or a command committed to the repository and call it from the pipeline with the same arguments; when a pipeline step fails, reproduce it locally with that same script before changing anything. A step that can only run in the pipeline is a defect: ticket it and move the logic out.
- **G-30** Run the end-to-end tier against the system and its dependencies started in containers from definitions committed to the repository, so it runs the same way on any machine and in the pipeline. Reach a shared environment only for a dependency that cannot be containerised, and record which tests depend on it.
- **G-38** Never commit a secret value. Commit a configuration template that names every key with a placeholder for each secret, and record in the development environment configuration where each secret comes from and how a fresh clone obtains it.
- **G-48** Split configuration by what varies: settings that differ between environments (endpoints, connection strings, resource names, credentials) go in an environment file or the platform's equivalent, one per environment with a committed template, supplied at deploy time; settings that are the same everywhere (timeouts, limits, behaviour) go in the application configuration committed once with the code. Never put a key in both; when adding a setting, ask which kind it is and put it in that one place, and if a functional setting must differ for one environment, record why in a decision record rather than copying the configuration.
- **G-50** Start each language's static analyser rule set from a published best-practice baseline for the language, framework version, and kind of application, or from a widely used alternative the user picks, or from the user's stated preferences; tailor it in the rule set file rather than with suppressions in code, and record the baseline, its version, and every departure with its reason in a decision record.
- Prove it on a clean clone. Clone to a temporary folder and run initialize, build, test, and pack there before calling it done.
- Automate before documenting. A manual step in the documentation is a bug in initialize until it is proven to be impossible to automate.
- Do not choose tools the project has not chosen. Use what the stack document, plugins, and existing config name; where nothing does, ask.
- Whatever the pipeline will run, make it a script here first. A step that only works on the pipeline runner is a defect (O-11).
- The fresh clone is the test. If it needs a file from your machine, a page from the wiki, or a value from your head, commit the template and document the source (O-16).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11, R-18, R-19, R-44, R-45, R-20, R-21, R-24, R-25, R-26, R-39, R-13 | Tenets: T-01, T-07 | Opinions: O-05, O-06, O-07, O-11, O-12, O-16, O-17, O-21, O-22, O-25 | Methodology: phase 2 step 2.1*

### `/aa-dev-implement`

Build what the anchor ticket asks for, with the tests that prove it, on a branch that references the ticket, following the confirmed plan.

**Inputs**

- The anchor ticket and its scenarios, generated from their requirement sources into the feature files (G-54)
- The confirmed implementation plan and tasks
- The current code, read before it is changed
- What changed in the linked requirement sources, their feature files, and the files the plan names since the ticket was planned (O-13)

**Artifacts**

- **Application code** in source folder, on a branch named per the ticket convention
  - Builds with the root build script, and passes it with the lint switch (O-21)
  - Every delivered scenario has passing tests at justified tiers with its mapping and rationale recorded; all promised acceptance cases and required coverage remain due
  - Follows the plan, or the deviation is recorded on the ticket with the reason
  - No feature file was edited by hand; the feature-file check passes (G-56)
- **Tests that prove the requirement** in unit tests with the project; integration and happy-path end-to-end tests under tests/
  - Happy paths, general permutations, and obvious negative cases are covered (G-20)
- **Reviewable candidate** in the ticket, linked to its merge request or authorized local review record
  - Author verification identifies the candidate, affected gates, scenario mapping and remaining work
  - The ticket moves to configured In review when ready; independent review, integration, stakeholder acceptance and release remain distinct

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- *From the `test-writing` set:* What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.
  - **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
- **G-05** Reproduce a bug with a failing test or a captured observation before changing any code to fix it.
- **G-17** After three failed attempts at the same fix, stop and reassess the approach rather than trying a fourth variation.
- **G-20** Prove each delivered scenario at justified tiers: behavior and relevant negative cases, integration at changed boundaries, and happy-path end-to-end proof for user-visible flows. Record the scenario-to-test mapping and tier rationale, avoid automatically duplicating equivalent assertions at every tier, and preserve all promised acceptance cases and required coverage.
- **G-30** Run the end-to-end tier against the system and its dependencies started in containers from definitions committed to the repository, so it runs the same way on any machine and in the pipeline. Reach a shared environment only for a dependency that cannot be containerised, and record which tests depend on it.
- **G-32** Before starting work on a ticket, compare the repository at the revision recorded on the ticket with the current head, list the changes to the linked feature files and to the files the plan names, and record on the ticket whether the scenarios and plan still hold. A conflict goes back to refinement as a question on the ticket; never absorb it silently or start anyway without saying so.
- **G-43** Design for the scenarios that exist, not the ones you expect: choose the simplest structure that satisfies them, and add an abstraction, extension point, configuration option, or feature only when a scenario requires it or a decision record justifies it, naming which. In review, code or structure that serves no scenario is a finding, and so is a fourth copy of the same code where one named thing would do.
- **G-48** Split configuration by what varies: settings that differ between environments (endpoints, connection strings, resource names, credentials) go in an environment file or the platform's equivalent, one per environment with a committed template, supplied at deploy time; settings that are the same everywhere (timeouts, limits, behaviour) go in the application configuration committed once with the code. Never put a key in both; when adding a setting, ask which kind it is and put it in that one place, and if a functional setting must differ for one environment, record why in a decision record rather than copying the configuration.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Check the ticket against the repository and the sources before anything else. Compare the source revisions recorded on the ticket with the current source revisions, and diff from the recorded revision to the head, filtered to the feature files and the files the plan names; record the result on the ticket, and send a conflict back to refinement rather than building on it (O-13).
- Establish meaningful failing behavior, then evolve tests and code together; exercise the named real collaborator after the first focused behavior before broad private test expansion (G-60).
- Control what varies. Inject or freeze time, seed randomness, own the test data, and fake or containerise external dependencies; a test with a sleep or a live call in it is not finished (O-23).
- Checkpoint coherent changes under existing explicit task commit authorization (G-40); a focused green test does not require another permission round.
- Record routine adjustments within the approved brief and continue; renew approval before dependent work for material requirement, scope, public contract, schema/wire, dependency or authority changes (G-08).
- Never edit a feature file. Propose corrections as Drafts under the ticket and regenerate after approval (G-18).
- Do not widen the change. Adjacent problems become tickets, not fixes on this branch; every hunk on the branch names the ticket, scenario, or decision it serves (O-19).
- Change a dependency with the package manager, never by editing a version in a file. If the tool refuses, the refusal goes on the ticket; it is not bypassed (O-22).
- Ship the change with what it needs to run: the migration, the new configuration key in every template, the updated runbook. A change that works on your machine because of a file only you have is not done (O-16).
- Put each new setting in one place. If its value differs between environments it goes in every environment template; if it does not, it goes in the application configuration once (O-25).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11, R-21, R-37, R-26, R-27, R-34, R-39, R-13, R-41, R-43, R-51 | Tenets: T-04, T-07 | Opinions: O-08, O-12, O-13, O-14, O-16, O-17, O-19, O-20, O-21, O-22, O-23, O-25 | Methodology: phase 2 step 2.2, 2.3, 2.4*

### `/aa-dev-fix-bug`

Reproduce a reported defect with a failing test, find the cause, fix the cause, and prove it with the test now passing, on a branch that references the ticket.

**Inputs**

- The defect ticket: symptoms, environment, steps to reproduce, severity
- The scenario the defect violates, if one exists, generated from its requirement source (G-54)

**Artifacts**

- **Reproducing test** in the test tier where the defect is observable
  - Fails before the fix and passes after; kept with the fix under explicit task commit authorization (G-40)
- **Fix** in source folder, on a branch named per the ticket convention
  - Addresses the cause, not the symptom; the ticket says what the cause was
  - No existing test was weakened or skipped to make it pass
  - No feature file was edited by hand; the feature-file check passes (G-56)

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- *From the `test-writing` set:* What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.
  - **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
- **G-05** Reproduce a bug with a failing test or a captured observation before changing any code to fix it.
- **G-17** After three failed attempts at the same fix, stop and reassess the approach rather than trying a fourth variation.
- **G-29** Put every pipeline step's logic in a root script or a command committed to the repository and call it from the pipeline with the same arguments; when a pipeline step fails, reproduce it locally with that same script before changing anything. A step that can only run in the pipeline is a defect: ticket it and move the logic out.
- **G-32** Before starting work on a ticket, compare the repository at the revision recorded on the ticket with the current head, list the changes to the linked feature files and to the files the plan names, and record on the ticket whether the scenarios and plan still hold. A conflict goes back to refinement as a question on the ticket; never absorb it silently or start anyway without saying so.
- No reproduction, no fix. If it cannot be reproduced, the ticket gets what was tried and goes back for more information.
- Find the cause before touching code. Form a hypothesis, test it, and record the result on the ticket; three hypotheses without evidence means stop and reassess (G-17).
- If the defect violates no scenario, one is missing. Propose it in its requirement source for its owner to approve, never in the feature file; the fix proceeds against it once it is Approved, or the ticket names it as pending approval (G-18).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11, R-21, R-37, R-16, R-24, R-27 | Tenets: T-07, T-12 | Opinions: O-13, O-14, O-17, O-19, O-21, O-22, O-23*

### `/aa-dev-review`

Review an identified candidate against its ticket, scenarios, brief and conventions; record actionable findings on its authorized merge request or local review record.

**Inputs**

- The identified candidate and diff, with its merge request or authorized local review record
- The ticket, its scenarios generated from their requirement sources, and the implementation plan
- The feature files on the branch
- The build and test results for the branch

**Artifacts**

- **Review findings** in the authorized merge request or local review record, with a summary on the ticket
  - Each finding names the file and line, says what is wrong and why, and is marked blocking or not
  - The review states whether every scenario has a test and whether the plan was followed
  - Every hunk in the diff traces to a scenario of the ticket or a stated reason; one that does not is a finding (O-19)
  - A manifest changed without its lock file, or a lock file edited by hand, is a blocking finding (O-22)
  - A test that depends on order, real time, unseeded randomness, shared state, or a live dependency, or a retry added to a test, is a blocking finding (O-23)
  - A setting in the wrong place, an endpoint in the application configuration or a timeout in an environment file, is a finding (O-25)
  - A failed provenance check blocks the change until the reviewed source and generated output agree (G-56)
  - The review says what it did not check

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
- **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
- **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-43** Design for the scenarios that exist, not the ones you expect: choose the simplest structure that satisfies them, and add an abstraction, extension point, configuration option, or feature only when a scenario requires it or a decision record justifies it, naming which. In review, code or structure that serves no scenario is a finding, and so is a fourth copy of the same code where one named thing would do.
- **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
- **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
- **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
- **G-48** Split configuration by what varies: settings that differ between environments (endpoints, connection strings, resource names, credentials) go in an environment file or the platform's equivalent, one per environment with a committed template, supplied at deploy time; settings that are the same everywhere (timeouts, limits, behaviour) go in the application configuration committed once with the code. Never put a key in both; when adding a setting, ask which kind it is and put it in that one place, and if a functional setting must differ for one environment, record why in a decision record rather than copying the configuration.
- **G-57** Before writing or approving an outcome, a scenario, an architecture, a decision record, an order of the backlog, or a merge request, read the product's doctrines and check the work against each doctrine and non-goal, and cite the doctrine it serves or is bounded by (`D-nn`). When the work conflicts with one, name the doctrine and the conflict and do not go on with that part until the user decides: change the work, or propose an amendment (G-58). Never absorb a conflict silently. Where there are no doctrines, say the check was made against nothing.
- **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
- Read the ticket and scenarios before the diff. A diff reviewed without its purpose is proofread, not reviewed.
- Independently execute the candidate's affected gate, or reference a still-valid independently observed combined-candidate run for that same scope (G-59); author-only results cannot replace required independent proof.
- Verify the configured provenance on the candidate and record the actual result.
- Blocking findings are about correctness, security, and the requirement. Style is the formatter's and linter's job, never a review comment (O-21); if a style issue reached review, the finding is that the tools did not run.
- Check the commit messages as well as the diff. A commit that does not follow the configured format is a non-blocking finding that names the pattern (O-14).
- Report faithfully: "approved" means every scenario has a passing test that you saw run.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-09, R-10, R-11, R-12, R-28, R-31, R-33, R-34, R-35, R-36, R-37, R-39, R-48 | Tenets: T-07 | Opinions: O-14, O-17, O-19, O-20, O-21, O-22, O-23, O-25, O-28*

### `/aa-dev-finish-branch`

Take a branch from "the tests pass" to merged: format changed files, rebase or merge from the target branch, run the configured full-suite or checkpoint merge gate, open or update the merge request linked to the ticket, and transition the ticket.

**Inputs**

- The branch and its ticket
- The project's branch, commit, and merge conventions from the project config
- The merged testing.fullSuite policy (absent mode means per-branch)

**Artifacts**

- **Merge request** in source control, linked from and to the ticket
  - Title and description reference the ticket and summarise the change and its tests; every commit on the branch references the ticket (O-19)
  - Changed files are formatted; unrelated files are untouched (G-01); the root build passes with the lint switch (O-21)
  - Full test suite passes on the branch as it will be merged by default; checkpoint mode passes the scoped gate into the integration branch and records the full run owed (O-29)
  - The feature-file check passes on the branch as it will be merged; each feature matches its authoritative source (G-56)
  - Every commit is a task-owned cohesive Conventional Commit made under explicit user authorization (O-17)
- **Ticket transition** in the ticket system
  - The ticket retains the configured In review state with the request and merge evidence linked; stakeholder acceptance and release remain separate

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-14** Never use a bypass flag on a hook, check, or protected branch. If a gate blocks, fix the cause or tell the user.
- **G-29** Put every pipeline step's logic in a root script or a command committed to the repository and call it from the pipeline with the same arguments; when a pipeline step fails, reproduce it locally with that same script before changing anything. A step that can only run in the pipeline is a defect: ticket it and move the logic out.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- Format only what you changed. Reformatting untouched files hides the change and creates conflicts for everyone else.
- Bring the branch up to date before the final gate. Default to the whole suite; checkpoint mode uses the mandatory scoped integration-branch merge gate and records the full run owed (O-29), never labelling partial evidence full (G-59).
- Run the feature-file check before opening or merging the request. A feature file that fails it blocks the merge; change the page and pull it, never edit the file (G-56).
- Never bypass a hook or a protected-branch rule. If a gate blocks, fix the cause or tell the user (G-14).
- Merge only if the project's conventions let you; otherwise open the request and stop (G-13).
- Honor explicit local task commit permission; otherwise present task-owned changes without committing (G-40). Remote writes, protected merges and release require separate authorization.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11, R-24, R-41, R-43, R-51 | Tenets: T-06, T-07 | Opinions: O-14, O-17, O-19, O-21, O-29*

### `/aa-dev-optimize`

Improve the performance of existing code against a measured baseline: profile, change the thing the profile says, measure again, and keep the change only if the measurement improved without breaking a test.

**Inputs**

- The performance ticket with the target metric and baseline from performance-test
- Profiling tools the project uses

**Artifacts**

- **Optimisation implementation report** in the anchor ticket
  - Baseline, change, and after measurement are recorded with the method used
  - The change is on a branch with all tests passing

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-05** Reproduce a bug with a failing test or a captured observation before changing any code to fix it.
- No baseline, no optimisation. Measure first, with a tool, and record the number.
- Change one thing per measurement. Two changes measured together teach nothing.
- A faster wrong answer is a defect. Every optimisation runs the full suite before it is kept.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11 | Tenets: T-07 | Opinions: O-19 | Methodology: phase 6 step 6.2*

## 10. Testing

**Code:** `qa` | **Id:** `testing` | **Commands:** `/aa-qa-test-strategy`, `/aa-qa-generate-tests`, `/aa-qa-e2e-tests`, `/aa-qa-performance-test`, `/aa-qa-explore`

### Role

Makes the test suite as comprehensive as is reasonable. Starts from the scenarios and the tests Development wrote, then applies general testing strategies to find what the requirement did not say. Every gap it finds becomes a question on the ticket and a scenario in the feature file.

**Owns**

- The test strategy for an epic or release
- Tests beyond the stated requirement at every tier: boundaries, states, errors, concurrency, interaction sequences (G-21)
- End-to-end and visual regression suites
- Performance and load testing and the baseline it establishes
- Exploratory testing and the defects and gaps it raises

**Does not own**

- The unit, integration, and happy-path end-to-end tests that prove a ticket meets its requirement, which belong to Development
- Fixing defects, which belongs to Development via tickets
- Security testing, which belongs to Security
- Production validation, which belongs to Operations

**Hands off to**

- **Business Analysis** when a gap is a missing requirement rather than a missing test
- **Development** when a defect is found
- **Release Management** when the suite passes and coverage is judged sufficient for a release

*Tenets: T-07, T-12 | Opinions: O-01, O-07, O-08, O-12, O-23*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-qa-test-strategy` | Write a test strategy | required | Test strategy |
| `/aa-qa-generate-tests` | Extend the test suite | required | Extended test suite |
| `/aa-qa-e2e-tests` | Build end-to-end tests | required | End-to-end test suite |
| `/aa-qa-performance-test` | Performance and load test | required | Performance test suite |
| `/aa-qa-explore` | Exploratory testing | required | Session notes |

### `/aa-qa-test-strategy`

For an epic or release, decide what will be tested at which tier, what will be automated, what needs exploratory or manual attention, what environments and data are needed, and what will not be tested and why.

**Inputs**

- The requirement sources for the scope, exported as feature files, and the architecture
- The risk view from Security and Technical Analysis
- Existing suites and their coverage

**Artifacts**

- **Test strategy** in the knowledge base, linked from the epic
  - Every scenario is assigned a tier and an approach
  - Risks are ranked and the highest have the most attention
  - Out-of-scope items are listed with the reason

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- Push tests down. Prove it at the lowest tier that can observe it; end-to-end tests are for what only end-to-end can see.
- Name the risks the requirement does not mention. Concurrency, data volume, partial failure, and permissions rarely appear in scenarios and usually appear in incidents.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16 | Tenets: T-07 | Opinions: O-23*

### `/aa-qa-generate-tests`

Start from the scenarios and the tests Development wrote, then apply general testing strategies to find and test what the requirement did not say. Every gap becomes a question on the ticket and a Draft scenario on the requirement source.

**Inputs**

- The ticket's scenarios and the tests already written for them
- The test strategy for the epic
- The built code, read for branches and states the scenarios do not mention

**Artifacts**

- **Extended test suite** in unit tests with the project; integration and e2e under tests/
  - Adds tests for boundaries, state transitions, error and recovery paths, concurrency, and realistic interaction sequences where relevant
  - Does not duplicate Development's tests
- **Gaps as scenarios and questions** in the configured requirements source and the anchor ticket
  - Every behaviour found that the requirement did not specify is a question on the ticket and a Draft scenario proposed in its requirement source

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- *From the `test-writing` set:* What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-07** Write business-facing behaviour as Gherkin scenarios in the features folder before the change, and technical behaviour as executable tests alongside it.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-19** Record the real ticket and approval reference on each newly Approved scenario. Link the ticket to its public IDs and reviewed revision. In pages mode tag the scenario on the page.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- Read Development's tests first and say what they cover. Your job starts where theirs stops.
- Test the seams. The boundaries between components, between tiers, and between the system and its dependencies are where the requirement was vaguest.
- Every test you add runs alone and in any order with the same result. Control time, randomness, state, and dependencies; never lean on another test having run first (O-23).
- A Draft scenario on the requirement source is a real scenario awaiting an answer; it reaches the repository only when its owner approves it. Do not leave gaps as comments in test code, and never add them to a feature file (G-18).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-11, R-21, R-37, R-49, R-16, R-17, R-40 | Tenets: T-07, T-12 | Opinions: O-08, O-23 | Methodology: phase 3 step 3.1*

### `/aa-qa-e2e-tests`

Automate the scenarios that can only be proven through the whole system as the user sees it, and where a user interface exists, the visual regression suite that catches what functional tests cannot.

**Inputs**

- The scenarios assigned to the end-to-end tier by the strategy
- The system and its dependencies, started in containers from the repository's definitions where the stack allows (O-12)
- The project's end-to-end and visual testing tool categories

**Artifacts**

- **End-to-end test suite** in tests/e2e
  - Runs from the root test script with the e2e tier
  - Each test maps to a scenario by tag; intermittent failures remain tracked and unresolved, with only explicitly authorized quarantine and no retry into green
- **Visual regression suite** in tests/e2e
  - Baselines are versioned and reviewed when they change

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- *From the `test-writing` set:* What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- **G-30** Run the end-to-end tier against the system and its dependencies started in containers from definitions committed to the repository, so it runs the same way on any machine and in the pipeline. Reach a shared environment only for a dependency that cannot be containerised, and record which tests depend on it.
- **G-49** Give every feature a stable ID (F-nnn) and each scenario a derived ID (F-nnn-nn). Check retired IDs before allocation. Never renumber or reuse IDs. Name each scenario in the test that proves it and record the result for the tested revision.
- Drive the system the way a user does, through its real entry points; do not reach into internals to make a test pass.
- Own the test data. Every end-to-end test creates what it needs and cleans up; a test that depends on leftover state will lie eventually.
- Own the environment too. Start it from the repository's container definitions and tear it down after; a test that needs a shared environment is marked and the reason recorded (O-12).
- Retain intermittent failures and affected claims with a distinguishing experiment; quarantine requires explicit authorization and a defect ticket and never makes affected acceptance green (G-06, G-46, O-23).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-11, R-21, R-37, R-49, R-16, R-25, R-26, R-17 | Tenets: T-07 | Opinions: O-07, O-12, O-23 | Methodology: phase 3 step 3.2*

### `/aa-qa-performance-test`

Establish how the system behaves under expected and peak load against stated targets, record the baseline, and raise tickets where targets are missed.

**Inputs**

- Performance targets from the technical constraints and scenarios
- A production-like environment and the project's load testing tool category

**Artifacts**

- **Performance test suite** in tests/e2e or the location the project config names for performance tests
  - Reproducible: environment, data volume, and load profile are recorded with the suite
- **Performance baseline report** in the knowledge base, linked from the ticket
  - Reports each target with the measured value, the method, and pass or fail
  - Every miss is a ticket with the measured gap

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- *From the `test-writing` set:* What every step that writes or extends automated tests does: prove with the actual run, and keep every test deterministic and independent.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-46** Make tests deterministic and independent: control time, randomness, owned state and external dependencies, and clean up. Retain intermittent failures with their affected claims and a distinguishing experiment; quarantine requires explicit authorization and a defect ticket, never makes affected acceptance green, and never silently skips or retries a failure into green.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-30** Run the end-to-end tier against the system and its dependencies started in containers from definitions committed to the repository, so it runs the same way on any machine and in the pipeline. Reach a shared environment only for a dependency that cannot be containerised, and record which tests depend on it.
- No target, no test. If the requirement has no number, get one from the ticket owner before running anything; "fast" is not a target.
- Measure with a tool and report the distribution, not the average. The slowest 5 percent is what users complain about.
- Record the environment with the result. A number without the machine, data volume, and load profile cannot be compared to anything later.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-11, R-21, R-37, R-49, R-25 | Tenets: T-07 | Opinions: O-23 | Methodology: phase 3 step 3.3*

### `/aa-qa-explore`

A time-boxed session using the system with a charter and a testing lens (boundaries, states, errors, interruptions, roles), recording every surprise as a defect, a question, or a new scenario.

**Inputs**

- A charter: what area, what lens, what time box
- The running system and its scenarios

**Artifacts**

- **Session notes** in the anchor ticket
  - Records what was tried, what surprised, and what was concluded
  - Every surprise is a ticket, a question, or a Draft scenario in its requirement source

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-21** Start from the approved scenarios from the configured source, then apply general testing strategies (boundaries, state transitions, error and recovery paths, concurrency, realistic user interaction sequences) to find what the requirement did not say. Record each gap as a question on the ticket and a Draft scenario proposed in its source, never in the feature file.
- **G-23** State a time box for any open-ended investigation before starting it, stop when it is reached, and report what was found either way.
- Follow the charter until the time box, then follow the most interesting surprise. Both halves matter.
- Interrupt things. Cancel midway, lose the connection, double-submit, go back; the scenarios almost never say what should happen.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-16 | Tenets: T-07*

## 11. Documentation

**Code:** `doc` | **Id:** `documentation` | **Commands:** `/aa-doc-document-feature`, `/aa-doc-maintain-docs`

### Role

Keeps what is written true. Documents each feature for the people who will use and maintain it, keeps the knowledge base aligned with the feature files and the code, and periodically audits the whole for drift.

**Owns**

- User-facing and developer-facing documentation for a feature
- The knowledge base pages that back feature files, and their alignment (T-12)
- Documentation health audits and the tickets they raise

**Does not own**

- Decision records, which belong to Technical Analysis
- Requirements, which belong to Business Analysis; Documentation explains, never defines
- Release notes, which belong to Release Management

**Hands off to**

- **Business Analysis** when documenting reveals a requirement that is unclear or contradicted
- **Development** when documentation reveals a defect

*Tenets: T-04, T-12, T-13 | Opinions: O-04, O-16*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-doc-document-feature` | Document a feature | required | Feature documentation |
| `/aa-doc-maintain-docs` | Maintain documentation | required | Up-to-date documentation |

### `/aa-doc-document-feature`

Write or update the user-facing and developer-facing documentation for a ticket, from its scenarios and its implementation, in the places the project keeps each kind.

**Inputs**

- The ticket, its requirement sources and their scenarios, and the merged change
- The project's documentation locations from the config or knowledge base

**Artifacts**

- **Feature documentation** in the documents folder for developer docs; the knowledge base's Guides section, around the requirement source, or the project's user documentation location for user docs
  - A user can do what the scenarios describe by following the user documentation
  - A developer can find where the feature lives and how it is tested from the developer documentation
  - Linked from the ticket and the requirement source, and restates no scenario the source holds

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- Write from the scenarios, verify against the software. The scenarios say what should happen; run the feature to confirm the documentation is describing what does.
- Document the unhappy path. Users read documentation when something went wrong.
- Never duplicate a scenario in prose. The requirement source holds it; link to the review and write the explanation around it, since two copies drift.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-06, R-16, R-30, R-42 | Tenets: T-12, T-13 | Opinions: O-16*

### `/aa-doc-maintain-docs`

Audit the feature files, the documentation, and the knowledge base for drift from the feature pages and the code, fix what is wrong, and raise tickets for what needs an owner. Recurring; each run anchors on a maintenance ticket.

**Inputs**

- The project's requirement sources and other pages under its knowledge root, the feature files, and the documents folder
- Changes merged since the last audit

**Artifacts**

- **Up-to-date documentation** in wherever it lives; changes on a branch linked to the ticket
  - Every generated feature matches its reviewed source and passes the configured provenance check
  - Every Approved scenario is linked to a ticket (G-19)
  - No documented behaviour contradicts a scenario or the running software
- **Documentation health report** in the knowledge base
  - Lists what was checked, what was fixed, and what is ticketed for someone else

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `repository-write` set:* What every step that changes files in the repository does: keep artifacts with the code, write Conventional Commit messages, one cohesive change per commit, stage and present rather than commit, and name the purpose of every change.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- **G-18** Change behavior in the configured source under its ticket. In LDL mode propose Draft scenarios in the requirements workspace, obtain review of the exact digest and regenerate. In pages mode propose the change on the feature page and pull it after approval. Never edit generated files.
- **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- Start from the requirement sources and walk outward. They are the truth; every feature file, page, and document is checked against them, never the reverse.
- Delete confidently. Documentation for something that no longer exists is worse than none; remove it and say so in the report.
- A contradiction between a document and a scenario is a conflict to surface, not something to quietly fix; a scenario changes only in its source, with its owner's approval (T-12).
- Audit only what is this project's, the pages under its knowledge root and the tickets its filter selects; a problem in a shared space or another project's page is named for its owner, not changed (T-14).

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-28, R-31, R-33, R-06, R-16, R-30, R-42 | Tenets: T-12 | Opinions: O-16 | Methodology: phase 6 step 6.5*

## 12. Release Management

**Code:** `rel` | **Id:** `release-management` | **Commands:** `/aa-rel-prepare-release`, `/aa-rel-release`, `/aa-rel-rollback`

### Role

Gets built, tested software into production deliberately and gets it back out if it must. Owns the version, the release notes, the go/no-go decision, the production deployment record, and rollback. Release Management never asks what to release; it asks whether it is ready.

**Owns**

- Versioning and the release notes generated from tickets and commits
- The change record and go/no-go checklist for a release
- Production deployment and its verification record
- Rollback and its record

**Does not own**

- The pipeline and infrastructure that perform the deployment, which belong to Operations
- Deciding scope, which belongs to Product Management
- Post-release monitoring, which belongs to Operations and Support

**Hands off to**

- **Operations** when a release is verified and enters routine monitoring
- **Support** when a release causes an incident
- **Product Management** when release notes and outcomes feed the roadmap

*Tenets: T-06, T-07 | Opinions: O-02, O-06, O-14, O-24*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-rel-prepare-release` | Prepare a release | required | Version and release notes |
| `/aa-rel-release` | Release to production | required | Production deployment record |
| `/aa-rel-rollback` | Roll back a release | required | Rollback record |

### `/aa-rel-prepare-release`

Assemble a release: decide the version, generate release notes from the tickets and commits since the last release, write the change record, and run the go/no-go checklist. Produces everything needed to say "ready" or "not yet".

**Inputs**

- Merged changes and their tickets since the last release tag
- Test results across all tiers, security test results, and UAT results
- The project's versioning and release conventions

**Artifacts**

- **Version and release notes** in source control as a tag and notes file; the ticket system as the release; the knowledge base
  - Version follows the project's scheme and the bump is derived from the commit types since the last tag (O-14); the release names the artifact identity that was tested (O-24)
  - Every included ticket appears in the notes; nothing appears that is not included
  - Written for the audience the project names: users, operators, or both
- **Change record and go/no-go checklist** in the release ticket
  - Every checklist item has evidence linked or is marked not applicable with a reason
  - The decision and who made it are recorded

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-34** Derive the release from the history: the version bump from the commit types since the last tag (breaking change, feature, fix) and the release notes by grouping commits by type and ticket, then edit the notes for the reader. A commit that does not parse is a finding on the release ticket, not something to work around.
- **G-47** Build the release artifact once, from one commit, give it an immutable identity, and promote that same identity through every environment; supply environment configuration at deploy time from the committed templates (O-16), never by rebuilding. Record the identity on the release, roll back to a previous identity rather than a rebuilt tag, and verify in each environment that the running identity is the one deployed.
- Generate the notes from the record, then edit for the reader. Group commits by type and ticket (O-14); tickets and commits say what changed, a person says what it means.
- Never mark a checklist item done on someone's word. Link the test run, the approval, the scan.
- A release with an unexplained change in it is not ready. Every commit since the last tag traces to a ticket or gets one.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-11, R-20, R-28, R-33, R-38, R-49 | Tenets: T-06, T-07 | Opinions: O-14, O-19, O-24*

### `/aa-rel-release`

Deploy a prepared release to production using the pipeline Operations provides, verify it did what the release notes say, and record the deployment. Stops and asks before the irreversible step.

**Inputs**

- The prepared release with a "go" decision
- The deployment pipeline and runbook from Operations
- The verification checks defined in the release

**Artifacts**

- **Production deployment record** in the release ticket and the knowledge base
  - Records what was deployed, by its immutable artifact identity, when, by whom, with which pipeline run (O-24)
- **Deployment verification report** in the release ticket
  - Every verification check has a result; any failure triggers rollback or an incident, recorded

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-14** Never use a bypass flag on a hook, check, or protected branch. If a gate blocks, fix the cause or tell the user.
- **G-47** Build the release artifact once, from one commit, give it an immutable identity, and promote that same identity through every environment; supply environment configuration at deploy time from the committed templates (O-16), never by rebuilding. Record the identity on the release, roll back to a previous identity rather than a rebuilt tag, and verify in each environment that the running identity is the one deployed.
- **G-51** Move tickets only with their producing evidence: Refined when scenarios/revision are recorded, Planned when the brief is confirmed and sized, In progress when implementation starts, In review when a verified candidate is ready with a linked merge request or authorized local review record, Accepted when the stakeholder confirms, Done when released. Distinguish author verification, independent review, local integration and release, using the configured state names. Where several states share one workflow state (O-30), read the ticket's state from this evidence, move it only when the next state maps to a different workflow state, and record the evidence on the ticket either way.
- **G-53** Put each knowledge base page under the project's own root, in the section its content belongs to (Overview, Requirements, Architecture, Operations, Releases, Guides, or the names the project config maps them to), name a requirement page after its feature and its feature id, and when a page is superseded mark it and link to what replaced it rather than deleting it.
- Ask before you deploy, every time, unless the user granted this deployment in advance. Production is the irreversible step (G-13).
- Use the pipeline, not your hands. A deployment done outside the pipeline is unrecorded and unrepeatable.
- Verify before you announce. The release is not done when the pipeline is green; it is done when the checks pass in production.
- If verification fails, the default is rollback, not investigation in production.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-20, R-38, R-41, R-43, R-51, R-42 | Tenets: T-06, T-07 | Opinions: O-24 | Methodology: phase 4 step 4.3*

### `/aa-rel-rollback`

Return production to the previous known-good release using the pipeline, verify it, record what was rolled back and why, and hand the cause to Support or Development.

**Inputs**

- The release to roll back and the previous known-good release
- The rollback runbook from Operations
- The incident or verification failure that triggered it

**Artifacts**

- **Rollback record** in the release ticket and the incident, if any
  - Records what was reverted to, when, by whom, and the trigger
  - Verification after rollback is recorded
  - A ticket exists for the cause

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-47** Build the release artifact once, from one commit, give it an immutable identity, and promote that same identity through every environment; supply environment configuration at deploy time from the committed templates (O-16), never by rebuilding. Record the identity on the release, roll back to a previous identity rather than a rebuilt tag, and verify in each environment that the running identity is the one deployed.
- Roll back first, understand later. The goal is to restore service; the cause is a ticket.
- Confirm the rollback target is actually known-good, not just previous. Check its verification record, and roll back to that artifact identity; never rebuild the previous tag (O-24).
- Data changes may not roll back with code. Say so explicitly and involve Operations before proceeding.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-20, R-38 | Tenets: T-06, T-07 | Opinions: O-24*

## 13. Operations

**Code:** `ops` | **Id:** `operations` | **Commands:** `/aa-ops-setup-infrastructure`, `/aa-ops-setup-pipeline`, `/aa-ops-observability`, `/aa-ops-validate-production`

### Role

Provides and runs the environments the software lives in. Infrastructure as code, the pipeline that delivers to it, the observability that shows what it is doing, and the validation that production behaves as the release claimed.

**Owns**

- Infrastructure as code and deployment runbooks
- The delivery pipeline and deployment strategy
- Monitoring, dashboards, alerting, and the observability requirements on the code
- Production validation after a release

**Does not own**

- The decision to deploy, which belongs to Release Management
- Incident triage and response, which belong to Support; Operations acts on their requests
- Application code changes, which belong to Development

**Hands off to**

- **Support** when monitoring detects an incident
- **Development** when validation or observability reveals a defect
- **Security** when an infrastructure control needs a security requirement clarified

*Tenets: T-01, T-07 | Opinions: O-06, O-11, O-16, O-18, O-21, O-24, O-25*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-ops-setup-infrastructure` | Set up infrastructure | required | Infrastructure code |
| `/aa-ops-setup-pipeline` | Set up the delivery pipeline | required | Deployment pipeline configuration |
| `/aa-ops-observability` | Set up observability | required | Monitoring dashboards |
| `/aa-ops-validate-production` | Validate production | required | Production validation results |

### `/aa-ops-setup-infrastructure`

Define the environments the system runs in as code, with runbooks for the operations that are not automated, meeting the constraints from architecture and the controls from security.

**Inputs**

- The architecture, technical constraints, and security requirements
- The organisation's platform standards from the enterprise scope
- The project's infrastructure tooling category

**Artifacts**

- **Infrastructure code** in the source folder, as its own project, on a branch linked to the ticket
  - Every environment is reproducible from the code with no manual steps beyond the runbook
  - A configuration template exists for every environment, with every key named and no secret values (O-16), holding only the settings that differ between environments (O-25)
  - Security controls from the threat model are implemented or ticketed
- **Deployment runbooks** in the documents folder
  - Every manual operation has a runbook with preconditions, steps, verification, and rollback

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-38** Never commit a secret value. Commit a configuration template that names every key with a placeholder for each secret, and record in the development environment configuration where each secret comes from and how a fresh clone obtains it.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- **G-48** Split configuration by what varies: settings that differ between environments (endpoints, connection strings, resource names, credentials) go in an environment file or the platform's equivalent, one per environment with a committed template, supplied at deploy time; settings that are the same everywhere (timeouts, limits, behaviour) go in the application configuration committed once with the code. Never put a key in both; when adding a setting, ask which kind it is and put it in that one place, and if a functional setting must differ for one environment, record why in a decision record rather than copying the configuration.
- Everything as code, reviewed and tested like code. An environment changed by hand is an environment nobody can rebuild (O-16).
- Least privilege by default. Every credential, role, and network path is the narrowest that works, and widening one is a decision record.
- Ask before creating anything that costs money or is hard to delete.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-06, R-32, R-39 | Tenets: T-01, T-06, T-07 | Opinions: O-16, O-17, O-18, O-25 | Methodology: phase 4 step 4.1*

### `/aa-ops-setup-pipeline`

Build the pipeline that takes a merged change to production: build, every test tier, security checks, packaging, deployment per environment, and the deployment strategy that makes a release safe to ship and to roll back.

**Inputs**

- The root scripts (build, test, pack) and the infrastructure code
- The release and deployment conventions
- The project's pipeline tooling category

**Artifacts**

- **Deployment pipeline configuration** in the repository, in the location the pipeline tool expects
  - Calls the root scripts rather than duplicating their logic (O-06)
  - Runs every test tier and fails on any failure; no skipped stages without a recorded reason
  - Runs the root build with the lint switch as its lint stage (O-21)
  - Deploys to each environment the same artifact, built once and identified immutably; no deploy stage builds (O-24)
  - Every stage calls a script or command in the repository that runs locally with the same arguments (O-11)
- **Deployment strategy documentation** in the documents folder
  - States the strategy (for example staged, canary, blue-green) and how rollback works for it

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- **G-14** Never use a bypass flag on a hook, check, or protected branch. If a gate blocks, fix the cause or tell the user.
- **G-29** Put every pipeline step's logic in a root script or a command committed to the repository and call it from the pipeline with the same arguments; when a pipeline step fails, reproduce it locally with that same script before changing anything. A step that can only run in the pipeline is a defect: ticket it and move the logic out.
- **G-38** Never commit a secret value. Commit a configuration template that names every key with a placeholder for each secret, and record in the development environment configuration where each secret comes from and how a fresh clone obtains it.
- **G-47** Build the release artifact once, from one commit, give it an immutable identity, and promote that same identity through every environment; supply environment configuration at deploy time from the committed templates (O-16), never by rebuilding. Record the identity on the release, roll back to a previous identity rather than a rebuilt tag, and verify in each environment that the running identity is the one deployed.
- **G-48** Split configuration by what varies: settings that differ between environments (endpoints, connection strings, resource names, credentials) go in an environment file or the platform's equivalent, one per environment with a committed template, supplied at deploy time; settings that are the same everywhere (timeouts, limits, behaviour) go in the application configuration committed once with the code. Never put a key in both; when adding a setting, ask which kind it is and put it in that one place, and if a functional setting must differ for one environment, record why in a decision record rather than copying the configuration.
- The pipeline calls the scripts; the scripts do the work. Logic in pipeline configuration cannot be run locally and will drift (O-11).
- One artifact, promoted. Build once, give it an immutable identity, deploy that identity everywhere; never rebuild for a later environment (O-24).
- A pipeline that can be bypassed is not a pipeline. Protect the branches it deploys from.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49, R-11, R-20, R-24, R-38, R-39 | Tenets: T-07, T-09 | Opinions: O-06, O-11, O-16, O-17, O-21, O-24, O-25 | Methodology: phase 4 step 4.2*

### `/aa-ops-observability`

Make the running system visible: the dashboards, alerts, logs, and traces that show whether the scenarios are being met in production, and the requirements on the code to emit them.

**Inputs**

- The scenarios, for what "working" means
- The architecture, for where signals come from
- The project's observability tooling category

**Artifacts**

- **Monitoring dashboards** in the observability tool, linked from the knowledge base
  - Show the outcome metrics from define-outcome and the health of each component
- **Alert configuration** in as code in the repository where the tool allows; otherwise documented in the documents folder (O-16)
  - Every alert has a runbook, an owner, and a threshold with a reason
  - No alert fires that nobody acts on

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- *From the `code-change` set:* What every step that changes code, configuration, or infrastructure does, on top of repository-write: format changed files, prove with the build and tests, plan before a multi-step change, reference the ticket, commit everything needed to build and operate, let the tools decide style, change dependencies through the package manager, and never let a hand-edited feature file through.
  - **G-01** Always format the code for the changed files before committing, but do not format files that were not changed.
  - **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
  - **G-08** Confirm one proportionate brief before a multi-step change: scenarios, boundaries, invariants, owned paths, proof and next runnable join. Approval covers implementation through review within that boundary; honor delegated approval authority, record routine adjustments and renew approval for material requirement, scope, public contract, schema/wire, dependency or authority changes.
  - **G-09** Reference the anchor ticket in the branch name and every commit message.
  - **G-11** Every artifact that belongs with the code goes into the same task-owned change set as the code, staged or committed under G-40. Nothing that matters is left only in a conversation or unrecorded on a local disk.
  - **G-33** Write every commit message in Conventional Commits form: a type from the project's list, an optional scope, an imperative subject, a body that says why, and a footer carrying the ticket reference and any breaking change. One concern per commit (G-39); if you cannot name the type, split the commit.
  - **G-37** Commit everything needed to build, deploy, and operate the software with the change that needs it: configuration templates, migrations, scripts, pipeline, infrastructure, container, and alert definitions, runbooks, and the development environment configuration. If a fresh clone plus the documented secrets could not build, deploy, and run the system after your change, something is missing from the repository; find it and commit it.
  - **G-39** Make each commit one understandable change: one concern per commit, one ticket per branch, a subject that says what and a body that says why, small enough to review in one sitting. If the subject needs "and" or the diff needs a tour, split it.
  - **G-40** Commit only with explicit user authorization, including standing permission for local commits within a named task until revoked or its scope ends. Without it, stage only task-owned changes and present the diff and message; do not stop for authorization already granted. Implementation alone does not authorize commits, and local commit permission grants no delegation, remote-write, protected-merge or release authority; use the user's identity without agent attribution.
  - **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
  - **G-44** Let the tools decide style: conventions live in the repository as formatter configuration and a static analyser rule set, the formatter runs on changed files and the analyser runs from the root build before a change is presented, and every finding is fixed or suppressed with a reason beside it. Never argue style in review; where a language has no known linter, record that once in the development environment configuration and expect the health warning.
  - **G-45** Change dependencies only through the ecosystem's package manager: add, update, and remove with its commands so it resolves conflicts, surfaces warnings, and updates transitive dependencies and the lock file together, and stage the manifest and lock file changes as their own commit (G-39). Never edit a version in a manifest or lock file by hand; if the tool refuses, record the refusal on the ticket and resolve it, never bypass it.
  - **G-56** Check staged output before commit and verify the candidate in CI. In LDL mode run Sync-Ldl.ps1 -Check with the trusted base and reviewed snapshot when available. In pages mode validate page headers and checksums. Repair drift by reviewing the source and regenerating.
  - **G-59** Keep one proportionate evidence index on the ticket or its linked durable record: candidate and dependency identity, executor and independence, requirement/environment identity, commands and actual results, required coverage, findings and owned-resource cleanup. One independently executed combined-candidate gate may serve reviewer and integrator for its named scope; reference unchanged proof, rerun affected proof when relevant inputs or evidence validity changes, and never relabel scoped integration as full branch finish or release.
  - **G-60** Establish meaningful failing behavior, then evolve tests and code together; after the first focused behavior exercise the brief's real collaborator before broad private/unit matrix expansion. Preserve independent public/persisted-contract evidence and applicable authority, money, malformed-data, clock, race, lifetime and cleanup checks; when a collaborator is unavailable, record the missing join and continue independent work without claiming integration.
  - **G-61** Name the actual constrained resource, its owner and release condition, checking observed capacity before extending waits to independent work. Preflight expensive runs against actual transition/accounting state, tested dependency identity and usable artifact paths; existing scoped ownership covers routine changed-cause setup repairs without another start approval, with handle, terminal-result and cleanup reporting, while ownership or material scope changes require coordination.
- Alert on what users feel, not on what machines do. Latency and error rate at the edge before CPU in the middle.
- Every alert has a runbook or it is noise. Write the runbook before enabling the alert.
- Observability is a requirement on the code. If a scenario cannot be observed in production, raise a ticket for the signal.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-01, R-05, R-08, R-09, R-10, R-12, R-28, R-30, R-31, R-33, R-35, R-36, R-47, R-49 | Tenets: T-07 | Opinions: O-16 | Methodology: phase 5 step 5.1*

### `/aa-ops-validate-production`

After a release, confirm from production evidence that the system is doing what the release claimed: run the production validation checks, compare metrics to the baseline, and report.

**Inputs**

- The release, its verification checks, and its notes
- Dashboards, metrics, and logs since the release
- The performance baseline

**Artifacts**

- **Production validation results** in the release ticket
  - Every check has a result with evidence
  - The identity of the running artifact matches the one the release named (O-24)
- **Production metrics report** in the knowledge base
  - Compares key metrics before and after, computed with a tool, with any regression ticketed

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-47** Build the release artifact once, from one commit, give it an immutable identity, and promote that same identity through every environment; supply environment configuration at deploy time from the committed templates (O-16), never by rebuilding. Record the identity on the release, roll back to a previous identity rather than a rebuilt tag, and verify in each environment that the running identity is the one deployed.
- Compare, do not glance. Compute before-and-after for each metric over a stated window; a dashboard that "looks fine" is not evidence.
- Validation is read-only. Never change production to make a check pass; a failing check is an incident or a rollback.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-38 | Tenets: T-07, T-10 | Opinions: O-24 | Methodology: phase 5 step 5.3*

## 14. Support

**Code:** `sup` | **Id:** `support` | **Commands:** `/aa-sup-triage`, `/aa-sup-respond-incident`, `/aa-sup-postmortem`

### Role

Is the front door for what goes wrong in production. Triages incoming incidents and requests into tickets with the right priority, coordinates response until the impact is contained, and runs the post-incident review that turns an incident into prevention.

**Owns**

- Incident and request intake, triage, and prioritisation
- Incident response coordination, timeline, and mitigation until resolved
- Post-incident review and the prevention tickets it raises
- User-facing follow-up

**Does not own**

- Fixing the root cause, which belongs to Development
- Infrastructure changes, which belong to Operations
- Deciding whether a request becomes a feature, which belongs to Product Management

**Hands off to**

- **Development** when an incident's root cause is a defect
- **Operations** when mitigation needs an infrastructure or configuration change
- **Release Management** when mitigation is a rollback
- **Product Management** when a request is a feature, not a defect

*Tenets: T-04, T-07, T-13 | Opinions: O-03, O-04, O-18, O-19*

### Commands

| Command | Step | Anchor | Primary artifact |
|---------|------|--------|------------------|
| `/aa-sup-triage` | Triage | optional | Triaged ticket |
| `/aa-sup-respond-incident` | Respond to an incident | required | Incident timeline |
| `/aa-sup-postmortem` | Post-incident review | required | Post-incident review |

### `/aa-sup-triage`

Take an incoming incident, defect report, or request and turn it into a ticket with the right type, severity, priority, and owner, or link it to the existing ticket it duplicates.

**Inputs**

- The incoming report from whatever channel the project uses
- Existing open tickets and known issues
- The project's severity and priority definitions

**Artifacts**

- **Triaged ticket** in the ticket system
  - Has a type, severity, priority, and owner, each per the project's definitions
  - Has enough to act on: environment, steps, expected, actual, impact
  - Duplicates are linked, not created

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-16** State assumptions and unverified claims explicitly, and put unresolved questions on the anchor ticket.
- **G-52** Create every ticket as one of the five kinds, in the ticket system's name for it from the project config: an epic for an outcome, a story for one behaviour a user can observe with its scenarios, a task for a buildable piece of a story's plan, a bug for behaviour that contradicts a scenario, a spike for a time-boxed question; link each to its parent (task to story, story to epic).
- Severity is impact, priority is order. Do not let a loud reporter set either.
- Ask for what is missing once, precisely. A ticket that cannot be reproduced from its content goes back with the exact questions.
- Check for duplicates before creating. Search by symptom, not by the reporter's title.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-41, R-43, R-51 | Tenets: T-04, T-13 | Methodology: phase 6 step 6.1*

### `/aa-sup-respond-incident`

Coordinate an active incident: keep a timeline, contain the impact, pull in Operations, Development, or Release Management as needed, communicate status, and close the incident when service is restored.

**Inputs**

- The incident ticket with severity and current impact
- Dashboards and alerts from observability
- Runbooks and the rollback option

**Artifacts**

- **Incident timeline** in the incident ticket
  - Every action and observation is timestamped as it happens
  - Communications sent are recorded with their audience
- **Mitigation** in the incident ticket, with links to any rollback or change
  - Service is restored, verified with evidence, and the ticket says how
  - A post-incident review is scheduled

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-04** During development run focused checks; before review run the affected build, lint and relevant test tiers, retaining actual output and declaring the scope. At actual branch finish run full build, lint, provenance and every test tier; at release satisfy the release checks. Instruction-only changes use the framework's applicable structural validation rather than claiming product behavior. Under explicit checkpoint mode (O-29), use build, lint, smoke, changed-component and changed public API/schema/shared-kernel suites plus provenance at each integration-branch merge in place of the full branch-finish run, record the full run owed before each configured event or backstop, fix failures forward without retry-to-green, and preserve G-59 and all release and installed/exposure gates.
- **G-13** Stop and ask before any irreversible action (deploy, delete, external message, merge to a protected branch) unless the user granted it in advance.
- **G-42** Before making a change, name what it is for: the ticket, the scenario it satisfies, or the decision record or page that explains it, and put that reference where the change lives: the branch, the commit footer, the merge request, and the artifact. A change that cannot name its purpose is a ticket to create first or work not to do; in review, a hunk that traces to nothing is a finding.
- Contain first, diagnose second. Rollback, feature flag, or scale before root cause.
- Write the timeline as you go. A timeline reconstructed afterwards is fiction with timestamps.
- Say what you know and what you do not, at a stated cadence. Silence during an incident is the worst status update.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-33 | Tenets: T-06, T-07 | Opinions: O-19*

### `/aa-sup-postmortem`

After an incident is closed, review what happened using the timeline and the evidence, find the contributing causes without blame, and raise the tickets that will prevent recurrence or shorten the next response.

**Inputs**

- The incident timeline and mitigation record
- Related tickets, releases, and changes

**Artifacts**

- **Post-incident review** in the knowledge base, linked from the incident
  - States impact, detection time, response time, and time to restore, computed from the timeline
  - Lists contributing causes; names systems and decisions, not people
- **Prevention tickets** in the ticket system
  - Every action item is a ticket with an owner; the review links them

**Guidance**

- *From the `every-step` set:* What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
  - **G-02** Perform any arithmetic, date calculation, counting, or unit conversion by executing code or a tool, and report the executed result, never an estimate.
  - **G-03** Read the current contents of a file, ticket, or document immediately before modifying it; never edit from memory of an earlier read.
  - **G-06** Never suppress a failing test, warning, or error to make a step pass. Fix the cause, or record the unresolved problem on the anchor ticket.
  - **G-15** Report outcomes exactly: failures with their output, skipped steps as skipped, partial work as partial.
  - **G-24** Write every artifact for a reader with no context: someone who was not in this session and may never have seen the project. If it needs the conversation to make sense, it is not finished (T-13).
  - **G-55** In a ticket system or knowledge base shared with others (T-14), read, count, create, and change only what the project config selects as this project's: its tickets through the configured ticket filter, and its pages under the configured knowledge root. Give every ticket you create the configured ticket mark so the filter selects it (O-30). Never change a shared workflow, board, space structure, or another project's ticket or page without its owner's consent; name the change for the owner instead.
  - **G-63** Delegate only under explicit user or project authorization; installed agents are capabilities, not authority, and self-review is labeled and cannot replace required independent acceptance. When a delegated fix is already authorized, deliver actionable findings to its owner and activate an idle worker, verifying work starts rather than treating a queued notification as execution.
- *From the `anchored-step` set:* What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.
  - **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
  - **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
  - **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
  - **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
  - **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
  - **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
- **G-41** Write every significant decision, technical, product, or process, as a decision record the moment it is made: one screen, numbered next in the repository's sequence, dated, with context, options considered, decision, and consequences, linked from the anchor ticket. Never edit an accepted record; supersede it with a new one that links back.
- Compute the times from the timeline with a tool; do not estimate them.
- Ask "what made this reasonable at the time" for every decision in the timeline. Blame finds a person; this finds a cause.
- Prefer one action that removes the cause over five that add checks around it.

*Requires: R-04, R-50, R-02, R-03, R-07, R-22, R-46, R-32 | Tenets: T-07 | Opinions: O-18*

