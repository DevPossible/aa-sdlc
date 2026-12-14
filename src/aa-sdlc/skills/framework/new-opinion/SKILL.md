---
name: new-opinion
description: Add an opinion to the AA-SDLC framework with all of its plumbing (entry, implied requirements and guidance, scenarios, documents, decision log), in the aa-sdlc repository only.
aa:
  discipline: framework
  step: new-opinion
  guidance_sets: [every-step, framework-authoring]
---

# /aa-internal-new-opinion

Adds one opinion and everything that makes it real. An opinion nothing depends on is a slogan;
this skill traces the stance forward into requirements, guidance, scenarios, and documents, and
stages every change as one change set for the user to commit.

## Precondition

Run only in the aa-sdlc repository. Confirm `src/aa-sdlc/workflow/` and `docs/opinions.md`
exist; if not, stop and say this command applies to the framework repository only.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
In this SDK edit requirements and governance under ldl/. Regenerate registries before skills, agents and website content.
Page-specific instructions apply only to `pages` or an absent setting.

## Inputs to gather

Ask for anything missing before writing:

1. The stance, in one sentence.
2. Why the framework holds it.
3. The alternatives it rejects.
4. What would change the framework's mind.
5. Any capability the stance assumes (becomes a requirement) and any practice it demands
   (becomes guidance).

## Procedure

1. **Check the stance against the tenets** in `docs/tenets.md`. It must name no tool or
   language (T-01) and assume no team size or hand-off (T-13). If it does, rewrite it with the
   user until it does not. If it is really guidance or a tenet, say so and stop.
2. **Take the next id.** Read `docs/opinions.md`, find the highest `O-nn`, use the next
   number. Never reuse or renumber.
3. **Write the entry** as a policy in `ldl/framework.governance.ldl`. Include the stance,
   rationale, rejected alternatives and what would prompt review. Add the ID to the
   opinions set. In `ldl/opinions.template.md` add a heading, `{{O-nn}}` and the references
   in the relevant group. Update its lead sentence.
4. **List it up front.** Add the new id and its few words to the group's line in the
   `README.md` opinions list and to the group's sentence in `docs/design.md` section 2.
5. **Create implied requirements.** For each capability the stance assumes, add a row to the
   right table in `docs/requirements.md` with the next `R-nn`, then add a met scenario and an
   unmet scenario to the matching record under `ldl/requirements/requirements/`,
   tagged `@R-nn`, the level, and `@O-nn`. If `aa init` should lay it down, add a scenario to
   `ldl/requirements/cli/init.requirements.ldl`.
6. **Create implied guidance.** For each practice the stance demands, add the next
   `G-nn` rule to `ldl/framework.governance.ldl` with a slot in `ldl/guidance.template.md`.
   Cite it from every step it applies to by
   editing that step's `guidance:` list in `src/aa-sdlc/workflow/steps/<step>.yaml`. Add the
   new requirement ids to those steps' `requires:` lists. Run `./scripts/Sync-Ldl.ps1`
   followed by `./scripts/Sync-SkillGuidance.ps1` to refresh the registry and skills.
7. **Update the config format** in `docs/formats.md` if the stance needs a new
   `aa.config.yaml` key, with a comment citing `O-nn`.
8. **Draft the feature** in `ldl/requirements/framework/<slug>.requirements.ldl`.
   Follow `ldl/README.md`, tag it `@framework @agent @O-nn` and give at least three
   scenarios with observable results. Link the policy to the scenarios and run
   `./scripts/Sync-Ldl.ps1`.
9. **Log the decision.** Add the next row to the decision log in `docs/design.md`, citing
   `O-nn` and the ids it created.
10. **Verify.** Run `./test.ps1 -Tier unit`; fix every problem it reports. Run
    `./scripts/Build-DisciplineReview.ps1`.
11. **Stage and present.** Stage every changed file as one change set and present the staged
    summary with a conventional message such as `docs(opinions): O-nn <short statement>`.
    honor existing explicit task commit authorization (O-17, G-40).
    No attribution trailers.

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/framework-authoring.md`: What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.

*For this step:*

- Check the opinion against the tenets before writing it. An opinion that names a tool violates T-01; an opinion that assumes a team size violates T-13. Rewrite until it does not.
- Ids are permanent. Take the next O-nn; never reuse or renumber, even if an earlier opinion was withdrawn.
- Trace forward, all of it. List what the opinion implies for requirements, guidance, disciplines, steps, and the health command, and stage each change in the same change set for the user to commit (O-17). An opinion nothing depends on is a slogan.
- Say what it rejects with the same care as what it holds. The rejected alternatives are what make the opinion reviewable.
- Finish by running the unit tier and regenerating docs/discipline-review.md. Report what changed, file by file.

## Report

List every file changed, one line each, then the new ids created (O, R, G), then the test
result quoted from the run. Report faithfully: if something was skipped or could not be done,
say so and why.
