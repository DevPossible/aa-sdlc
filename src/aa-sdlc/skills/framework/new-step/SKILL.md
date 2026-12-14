---
name: new-step
description: Add a step to an existing AA-SDLC discipline with all of its plumbing (definition, command, skill scaffold, scenarios, guidance, requirements, process membership, documents), in the aa-sdlc repository only.
aa:
  discipline: framework
  step: new-step
  guidance_sets: [every-step, framework-authoring]
---

# /aa-internal-new-step

Adds one step to an existing discipline. A step is a definition, a command, a skill, scenarios,
guidance, and requirements, listed by its discipline and any process it belongs to. This skill
creates all of it or none of it.

## Precondition

Run only in the aa-sdlc repository. Confirm `src/aa-sdlc/workflow/steps/` exists; otherwise
stop and say so.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
In this SDK edit requirements and governance under ldl/. Regenerate registries before skills, agents and website content.
Page-specific instructions apply only to `pages` or an absent setting.

## Inputs to gather

1. The discipline it belongs to (an id from `src/aa-sdlc/workflow/disciplines/`).
2. The unit of work it performs, in one or two sentences.
3. Whether it anchors on a ticket: `required`, `optional`, or `none`.
4. The artifacts it produces, each with a location and acceptance criteria.
5. The guidance it needs, and the requirements that guidance implies.
6. Any process it belongs to and where in the order.

## Procedure

1. **Name it.** Imperative, by the work, kebab-case: `implement`, `fix-bug`, not
   `development-work`. Read every file name in `src/aa-sdlc/workflow/steps/`; refuse an id that
   exists in any discipline, because ids are unique across the framework and cannot change
   later.
2. **Derive the command.** Read the discipline's `code:`; the command is
   `/aa-<code>-<id>`. Nothing else is accepted.
3. **Write the definition** at `src/aa-sdlc/workflow/steps/<id>.yaml` with `id`, `name`,
   `discipline`, `command`, `summary`, `methodology` (only if it traces to the methodology),
   `anchor`, `inputs`, `artifacts` (each with `name`, `location`, `acceptance`), `guidance`
   ids, `guidance_inline`, `requires`, `tenets`, `opinions`. Copy the shape from
   `implement.yaml`. Quote any list item containing a colon followed by a space.
4. **Guidance rules.** Name tool categories, never tools (T-01); if the step needs a tool
   category, add a requirement and cite it. Promote an inline item to a `G-nn` in
   `ldl/framework.governance.ldl` with a slot in `ldl/guidance.template.md` only when a
   second step shares it. Otherwise keep it inline. For an
   anchored step, always cite G-22 (read the ticket first) and G-12 (update it last). The
   skill's Guidance section is written by `scripts/Sync-SkillGuidance.ps1` from these lists;
   run it rather than typing guidance text into the skill.
5. **Add requirements** the guidance implies as rows in `docs/requirements.md` with met and
   unmet scenarios in the matching record under `ldl/requirements/requirements/`, if
   they do not already exist.
6. **List it.** Add the id to `steps:` in `src/aa-sdlc/workflow/disciplines/<discipline>.yaml`
   and, if it belongs to a process, at the right position in
   `src/aa-sdlc/workflow/processes/<process>.yaml`.
7. **Scaffold the skill** at `src/aa-sdlc/skills/<discipline>/<id>/SKILL.md`: frontmatter
   `name` equal to the id, a one-sentence `description`, and an `aa:` block whose `requires`
   equals the step's `requires` and whose `guidance` equals the step's `guidance`. Body: a
   heading with the command, the precondition, inputs to gather, a numbered procedure that
   begins with reading the anchor ticket and verifying the requirement sources it links to (G-54) when
   anchor is required and ends with updating it,
   the artifacts and their locations, and a report section. Cite guidance by id.
8. **Draft the feature** in `ldl/requirements/<discipline>/<id>.requirements.ldl`
   following `ldl/README.md`. Tag the discipline, step and executor. Cover the command
   with an anchor, without one if optional, each artifact and a reported failure.
   Run `./scripts/Sync-Ldl.ps1` to publish the review page and approved scenarios.
9. **Update the design** if the step traces to the methodology: add a row to the step map in
   `docs/design.md` section 4. Update the command count for the discipline in
   `docs/plan-discipline-review.md`.
10. **Verify.** Run `./scripts/Test-WorkflowStructure.ps1` and fix every problem; a step the
    validator rejects is not added. Then run `./test.ps1 -Tier unit` and
    `./scripts/Build-DisciplineReview.ps1`.
11. **Stage and present.** Stage every changed file as one change set and present the staged
    summary with the message `feat(workflow): add <discipline> step <id>`. Honor existing explicit task commit authorization (O-17, G-40). No attribution trailers.

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/framework-authoring.md`: What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.

*For this step:*

- Name the step by the work, in the imperative, unique across all disciplines: implement, not development-work; fix-bug, not bugfix. The id is the last segment of the command and the skill folder name, so it cannot change later.
- Guidance names categories, never tools (T-01). If the step needs a tool category, declare the requirement and cite it; if it needs a specific tool, the step belongs in a plugin.
- Promote guidance to an id only when a second step shares it; otherwise keep it inline on the step. Do not create G-nn ids speculatively.
- Check every anchor: a step with anchor required must read the ticket and verify the requirement sources it links to first (G-22, G-54) and update it last (G-12); write both into the skill body.
- Run the validator before regenerating the review; a step the validator rejects is not added.

## Report

Every file changed, the command, the guidance promoted to ids, the requirements created, the
process it joined, and the test result quoted from the run.
