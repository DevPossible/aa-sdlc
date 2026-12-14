---
name: new-tenet
description: Add a tenet to the AA-SDLC framework with its scenarios, citations from the disciplines and steps it governs, and a consistency pass over existing opinions and guidance, in the aa-sdlc repository only.
aa:
  discipline: framework
  step: new-tenet
  guidance_sets: [every-step, framework-authoring]
---

# /aa-internal-new-tenet

Adds one tenet. Tenets are few and govern everything, so adding one means showing it in
action, citing it from what it governs, and proving nothing already written contradicts it.

## Precondition

Run only in the aa-sdlc repository. Confirm `docs/tenets.md` and `src/aa-sdlc/workflow/`
exist; otherwise stop and say so.

## Requirements source

Read this project's `aa.config.yaml` first. With `requirements: ldl`, follow the LDL workflow in
`src/aa-sdlc/skills/aa-guidance/SKILL.md`. Skip page authoring, pulls and header checks.
In this SDK edit requirements and governance under ldl/. Regenerate registries before skills, agents and website content.
Page-specific instructions apply only to `pages` or an absent setting.

## Inputs to gather

1. The principle, in one sentence.
2. The reasoning behind it, in a short paragraph.
3. Which existing disciplines, steps, opinions, or guidance it governs or contradicts, if the
   user knows.

## Procedure

1. **Classify it.** A tenet is framework-level: it governs how the framework and its content
   are designed. If the statement is about how to perform a step, it is guidance: redirect to
   `docs/guidance.md`. If it chooses between defensible alternatives, it is an opinion:
   redirect to `/aa-internal-new-opinion`. Stop in either case and say why.
2. **Check for overlap.** Read every tenet in `docs/tenets.md`. If an existing tenet already
   covers the principle, propose strengthening its text instead of adding a new one, and stop
   unless the user insists.
3. **Draft the scenarios first.** Follow `ldl/README.md` and create
   `ldl/requirements/framework/<slug>.requirements.ldl` with the next public IDs.
   Tag it `@framework @agent @T-nn` and show at least three concrete applications.
   If you cannot write three, the principle is too abstract to govern anything.
4. **Record the tenet.** Add its statement, rationale and Draft status under the next
   `T-nn` in `ldl/framework.governance.ldl`. Add `{{T-nn}}` in `ldl/tenets.template.md`,
   update the grouping sentence and run `./scripts/Sync-Ldl.ps1`.
5. **Update ranges.** In `docs/design.md` section 2, extend the cited tenet range. Search
   the docs for any other list of tenets and add it.
6. **Cite it from what it governs.** For each discipline or step the tenet governs, add
   `T-nn` to the `tenets:` list in `src/aa-sdlc/workflow/disciplines/<id>.yaml` or
   `src/aa-sdlc/workflow/steps/<step>.yaml`.
7. **Consistency pass.** Read every entry in `docs/opinions.md` and every row in
   `docs/guidance.md` against the new tenet. For each contradiction, either fix the opinion or
   guidance in this change or stop and report that the tenet cannot be added as written.
8. **Log the decision** in the `docs/design.md` decision log, citing `T-nn`.
9. **Verify.** Run `./test.ps1 -Tier unit` and fix every problem. Run
   `./scripts/Build-DisciplineReview.ps1`.
10. **Stage and present.** Stage every changed file as one change set and present the staged
    summary with the message `docs(tenets): T-nn <short statement>`. Honor existing explicit task commit authorization (O-17, G-40). No attribution trailers.

## Guidance

Read these guidance sets before starting; each is one file, installed beside this skill:

- `src/aa-sdlc/skills/aa-guidance/sets/every-step.md`: What every step does regardless of discipline: compute rather than estimate, read before writing, never suppress a failure, report exactly, write for a reader with no context, and touch only what is this project's in systems shared with others.
- `src/aa-sdlc/skills/aa-guidance/sets/framework-authoring.md`: What the framework authoring commands do in the aa-sdlc repository: prove with the unit tier, produce each artifact where the workflow names it, and honor explicit task commit authorization.

*For this step:*

- A tenet is framework-level or it is not a tenet. If the statement is about how to do a step, it is guidance; if it is a choice among alternatives, it is an opinion. Redirect it to /aa-internal-new-opinion or docs/guidance.md and stop.
- Tenets are few. Before adding one, check whether an existing tenet already covers it; if so, strengthen that tenet's text instead.
- Draft scenarios before the tenet text. If you cannot show the principle applied in three situations, it is too abstract to govern anything.
- Read every opinion and every guidance item against the new tenet and fix what conflicts. A tenet that existing content contradicts is not yet true.
- Ids are permanent. Take the next T-nn; never renumber.

## Report

Every file changed, the new id, the disciplines and steps that now cite it, any contradictions
found and how each was resolved, and the test result quoted from the run.
