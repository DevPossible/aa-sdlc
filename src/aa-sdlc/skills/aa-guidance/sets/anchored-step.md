# Guidance set `anchored-step`

What every step that anchors on a ticket does: anchor first and check requirement currency, update the ticket at meaningful checkpoints, put artifacts where the workflow says, link both ways, stay inside the one configured ticket project.

Generated from `src/aa-sdlc/workflow/guidance-sets/anchored-step.yaml` and `docs/guidance.md` by `scripts/Sync-SkillGuidance.ps1`; do not edit by hand.

- **G-12** Update the anchor ticket at work start, meaningful behavior or blocker checkpoints, and review/integration completion with what was done, produced and remains. Reference existing evidence rather than posting an unchanged update merely because another step ran.
- **G-22** Read the anchor ticket, linked scenarios and supporting decisions first. Resolve requirements from the current project config. If a required ticket is missing, create it when authorized or record the local anchor.
- **G-25** Produce each artifact in the location the workflow names for it, with the name it gives. Never invent a new location or a variant name; if the named location is wrong for this project, change the project config, not the artifact (T-08).
- **G-26** Link each artifact and its anchor ticket in both directions. Keep review links and stable scenario IDs accessible to stakeholders.
- **G-27** Create and anchor tickets only in the repository's one configured ticket project. If the work touches a ticket in another project, create or use a ticket in this project and link the two; never anchor a step on a ticket outside the configured project.
- **G-54** Resolve the project requirements mode before following any page instructions. In LDL mode read the review workspace, check the full export and compare source, policy and manifest digests to the ticket snapshot. In pages mode pull Approved scenarios and record page versions. Refresh stale or unknown inputs before relying on them.
