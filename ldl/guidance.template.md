# Guidance Registry

Generated from [framework governance](../ldl/framework.governance.ldl) and the
[registry template](../ldl/guidance.template.md). Run `./scripts/Sync-Ldl.ps1`
before regenerating skills.

Guidance is a detail on a step or process that indicates how best to perform it (see the
[vocabulary](vocabulary.md)). Guidance is specific and actionable, written against tool
categories rather than tools (tenet T-01), and exists to compensate for what agents and humans
each reliably get wrong (T-06). Anything a piece of guidance depends on is declared as a
requirement (T-11) and listed in its `Requires` column by ID from
[requirements.md](requirements.md).

This file is the registry of shared guidance. Each item has a stable ID and is cited from the
steps and processes that apply it, either directly in the step's `guidance:` list or through a
guidance set in `src/aa-sdlc/workflow/guidance-sets/`. The `Attaches to` column is descriptive;
the workflow data is the source of truth for where an item applies, and the unit tier fails if
an item is defined here and cited nowhere. An item that is folded into another is marked
*Superseded by* and keeps its row; ids are never reused.

| ID | Guidance | Attaches to | Requires |
|----|----------|-------------|----------|
| G-01 | {{G-01}} | Development: finish-branch | R-09; R-15 for enforcement |
| G-02 | {{G-02}} | all steps | R-04 |
| G-03 | {{G-03}} | all steps | none |
| G-04 | {{G-04}} | Development, Testing | R-10, R-11, R-49 |
| G-05 | {{G-05}} | Development: implement | R-11 |
| G-06 | {{G-06}} | all steps | none |
| G-07 | {{G-07}} | Testing: generate-tests; Development: implement | R-11, R-16, R-17 |
| G-08 | {{G-08}} | Implementation Planning; Development | R-01, R-05 |
| G-09 | {{G-09}} | Development: finish-branch | R-01, R-02, R-08 |
| G-10 | {{G-10}} | superseded | none |
| G-11 | {{G-11}} | all steps | R-05 |
| G-12 | {{G-12}} | all steps | R-02 |
| G-13 | {{G-13}} | Release Management: release, rollback; Development: finish-branch | none |
| G-14 | {{G-14}} | Development: finish-branch | none |
| G-15 | {{G-15}} | all steps | none |
| G-16 | {{G-16}} | Business Analysis; Technical Analysis | R-02 |
| G-17 | {{G-17}} | Development: implement | none |
| G-18 | {{G-18}} | Business Analysis: refine-requirements; Refinement: plan-work | R-16, R-02, R-03 |
| G-19 | {{G-19}} | Business Analysis: discover, refine-requirements | R-16, R-02, R-03 |
| G-20 | {{G-20}} | Development: implement | R-11, R-21 |
| G-21 | {{G-21}} | Testing: generate-tests, e2e-tests | R-11, R-16, R-21 |
| G-22 | {{G-22}} | all steps | R-02, R-16 |
| G-23 | {{G-23}} | Technical Analysis: spike, architect; Testing: explore; Implementation Planning | none |
| G-24 | {{G-24}} | all steps | none |
| G-25 | {{G-25}} | all steps | R-07, R-18 |
| G-26 | {{G-26}} | all steps | R-02, R-03 |
| G-27 | {{G-27}} | all anchored steps; Support: triage; Refinement: plan-work | R-02, R-07, R-22 |
| G-28 | {{G-28}} | Refinement: refine-ticket, plan-work; Implementation Planning: plan-implementation; Project Management: plan-iteration; Product Management: prioritise | R-02, R-23 |
| G-29 | {{G-29}} | Operations: setup-pipeline; Development: setup-environment, finish-branch, fix-bug | R-10, R-11, R-20, R-24 |
| G-30 | {{G-30}} | Testing: e2e-tests, performance-test; Development: setup-environment, implement | R-11, R-21, R-25, R-26 |
| G-31 | {{G-31}} | Refinement: refine-ticket; Implementation Planning: plan-implementation | R-01, R-02, R-05, R-27 |
| G-32 | {{G-32}} | Development: implement, fix-bug; Implementation Planning: plan-implementation | R-01, R-02, R-05, R-16, R-27 |
| G-33 | {{G-33}} | Development: implement, fix-bug, finish-branch, review | R-01, R-05, R-08, R-28 |
| G-34 | {{G-34}} | Release Management: prepare-release | R-01, R-05, R-28 |
| G-35 | {{G-35}} | Product Management: define-outcome; Business Analysis: discover, refine-requirements; UX Design: prototype | R-02, R-16, R-29 |
| G-36 | {{G-36}} | UX Design: prototype, review-ux | R-02, R-16, R-29 |
| G-37 | {{G-37}} | Development: setup-environment, implement; Operations: setup-infrastructure, setup-pipeline, observability; Documentation: document-feature, maintain-docs | R-05, R-06, R-30 |
| G-38 | {{G-38}} | Development: setup-environment; Operations: setup-infrastructure, setup-pipeline; Security: maintain-security | R-05, R-06, R-30 |
| G-39 | {{G-39}} | Development: implement, fix-bug, finish-branch, review | R-01, R-05, R-31 |
| G-40 | {{G-40}} | every step that changes the repository; Development: setup-environment, implement, fix-bug, finish-branch; Operations: setup-infrastructure, setup-pipeline; Framework: all authoring steps | R-01, R-05, R-31 |
| G-41 | {{G-41}} | Technical Analysis: architect, decide, spike; Product Management: define-outcome, prioritise, iterate; Project Management: retrospective; Support: postmortem; Security: threat-model; Operations: setup-infrastructure | R-02, R-03 or R-06, R-32 |
| G-42 | {{G-42}} | Development: implement, fix-bug, finish-branch, review, optimize; Support: respond-incident | R-01, R-02, R-05, R-08, R-16, R-33 |
| G-43 | {{G-43}} | Technical Analysis: architect, decide; Implementation Planning: plan-implementation; Development: implement, review | R-16, R-34 |
| G-44 | {{G-44}} | Development: setup-environment, implement, fix-bug, finish-branch, review; Operations: setup-pipeline | R-09, R-12, R-35 |
| G-45 | {{G-45}} | Development: implement, fix-bug, setup-environment, review; Security: maintain-security | R-04, R-05, R-36 |
| G-46 | {{G-46}} | Development: implement, fix-bug, review; Testing: generate-tests, e2e-tests, performance-test | R-11, R-21, R-25, R-37 |
| G-47 | {{G-47}} | Operations: setup-pipeline, validate-production; Release Management: prepare-release, release, rollback | R-20, R-30, R-38 |
| G-48 | {{G-48}} | Development: setup-environment, implement, review; Operations: setup-infrastructure, setup-pipeline | R-05, R-30, R-39 |
| G-49 | {{G-49}} | Business Analysis: discover, refine-requirements; Development: implement; Testing: generate-tests, e2e-tests | R-16, R-17 |
| G-50 | {{G-50}} | Framework: init; Development: setup-environment | R-12 |
| G-51 | {{G-51}} | Refinement: refine-ticket; Implementation Planning: plan-implementation; Development: implement, finish-branch; Business Analysis: uat; Release Management: release | R-02, R-41, R-51 |
| G-52 | {{G-52}} | Product Management: define-outcome; Refinement: plan-work; Implementation Planning: breakdown-tasks; Support: triage; Technical Analysis: spike | R-02, R-41 |
| G-53 | {{G-53}} | Business Analysis: refine-requirements; Technical Analysis: architect, decide; Documentation: document-feature, maintain-docs; Release Management: release | R-03, R-42 |
| G-54 | {{G-54}} | all anchored steps | R-03, R-46 |
| G-55 | {{G-55}} | all steps | R-22, R-03, R-50 |
| G-56 | {{G-56}} | all steps that change code; Development: review, finish-branch | R-46, R-47 |
| G-57 | {{G-57}} | Product Management: define-outcome, prioritise, amend-doctrines, check-doctrines; Business Analysis: discover, refine-requirements; Technical Analysis: architect, decide; Development: review | R-48 |
| G-58 | {{G-58}} | Product Management: discover-doctrines, define-doctrines, amend-doctrines, iterate; Technical Analysis: decide; Framework: init | R-32, R-48 |
| G-59 | {{G-59}} | code-change; Development: review | R-01, R-05 |
| G-60 | {{G-60}} | code-change; test-writing | R-11, R-21 |
| G-61 | {{G-61}} | code-change; test-writing | R-04 |
| G-62 | {{G-62}} | Project Management; Development process | R-02 |
| G-63 | {{G-63}} | steps with independent review or testing handoffs | none |

## Conventions for writing guidance

- One sentence where possible, two at most. The example G-01 is the model.
- Say what to do and, where it matters, what not to do.
- Name a tool category only if the guidance cannot be followed without one, and when you do,
  declare it as a requirement and cite the ID.
- If the guidance only makes sense for one stack or one team, it belongs in a plugin, not here.
