<!-- Generated from ldl/requirements/framework/shared-ticket-project.requirements.ldl by scripts/Sync-Ldl.ps1 -->

# A shared ticket project · F-096

**Source**  `ldl-requirements-draft/1` · LDL 1.0 · SHA-256 `d957289b5fa8fe6166ec70fd145eafbb3af9b7b05caffa27b82fcfa34c0f7e64`

## Feature

<a id="ldl:F-096:feature:F-096"></a>

### F-096

**Output path**  framework/shared-ticket-project.feature

**Tags**  @framework · @agent · @O-30 · @T-14 · @G-51 · @G-55

**Description**  Where the ticket project, its workflow, or its board serve others, the framework holds it to a<br>minimum and reads the rest. Steps mark the tickets they create so the project's filter selects<br>them, read the states a shared workflow merges from the evidence on the ticket, and change a<br>shared workflow or board only through its owner.

**Background**

- Given the project config sets conventions.ticket.filter and conventions.ticket.mark
- And the ticket project's workflow and board belong to another team

## Scenarios

<a id="ldl:F-096:scenario:F-096-01"></a>

### F-096-01 · A created ticket carries the mark

**Status**  Draft

**Tags**  @G-55 · @R-50

- When "/aa-rf-plan-work" creates a story for the epic
- Then the story carries every field and value the mark sets
- And the ticket filter selects the story

<a id="ldl:F-096:scenario:F-096-02"></a>

### F-096-02 · A move within one workflow state records evidence and leaves the state

**Status**  Draft

**Tags**  @G-51 · @R-51

- Given the project config maps Refined and Planned to the same workflow state
- And a refined story has a plan the user has just confirmed
- When "/aa-ip-plan-implementation" makes the story Planned
- Then the confirmed plan is recorded on the story
- And the story's workflow state is not changed

<a id="ldl:F-096:scenario:F-096-03"></a>

### F-096-03 · A move to a different workflow state is made

**Status**  Draft

**Tags**  @G-51 · @R-51

- Given the project config maps Planned to To Do and In progress to In Progress
- When "/aa-dev-implement" starts work on a planned story
- Then the story moves to In Progress

<a id="ldl:F-096:scenario:F-096-04"></a>

### F-096-04 · The next step is chosen from the evidence on a merged state

**Status**  Draft

**Tags**  @R-51

- Given the project config maps New, Refined and Planned to To Do
- And the highest-priority story in To Do links its scenarios and has no confirmed plan
- When "/aa-fw-whatsnext" chooses the next ticket
- Then it reads the story as Refined
- And it recommends "/aa-ip-plan-implementation" for that story

<a id="ldl:F-096:scenario:F-096-05"></a>

### F-096-05 · Init lists workflow changes for the owner and offers a board of the project's own

**Status**  Draft

**Tags**  @R-43 · @R-51 · @T-14

- Given the shared workflow has fewer states than the life cycle and meets the minimum
- When "/aa-fw-init" checks the ticket project
- Then it changes nothing in the shared workflow or board
- And it lists the states and moves R-43 would add, for the workflow's owner
- And it offers to create a board of the project's own on the ticket filter
