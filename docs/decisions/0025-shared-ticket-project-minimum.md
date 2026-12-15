# 0025: Hold a shared ticket project to a minimum and read merged states from evidence

**Date:** 2026-12-14 | **Status:** proposed | **Ticket:** none

## Context

T-14 and G-55 keep every step to this project's tickets and pages when the ticket system or
knowledge base is shared, but two gaps remained. The ticket filter was only read: nothing told
a step that creates a ticket to give it what the filter selects on, so new tickets could drop
out of the project's view. And R-43 required seven distinct workflow states and a board place
for each, which a team whose workflow and board belong to someone else cannot meet, with no
defined behaviour once the gap was accepted.

## Options

- **A. Require the seven-state workflow in every ticket project.** Simple, but excludes
  the teams most likely to share a ticket project.
- **B. Support any workflow and let each step interpret merged states.** Invents per-team
  meanings, which O-26 rejects.
- **C. A required minimum, with merged states read from the evidence O-26 already names.**
  Chosen.

## Decision

Option C, stated as O-30. The project config gains `conventions.ticket.mark`, the fields every
created ticket carries, and the filter must select a marked ticket (R-50). In every ticket
project New, In progress and Done map to distinct workflow states, merged states are
contiguous, consecutive mapped states have a move, and an epic can parent a story (R-51).
R-43 stays required for a workflow that is this project's alone and is recommended where the
workflow is shared. Its board clause applies to a board of the project's own, which init
offers to create on the filter.

## Consequences

- G-55 tells every step to mark the tickets it creates; G-51 tells the steps that move
  tickets how to read and move merged states.
- `/aa-fw-init` asks for the mark, checks it against the filter, and holds a shared workflow
  to R-51 while listing the R-43 changes for its owner. `/aa-fw-health` probes R-50 and R-51
  and reports R-43 as recommended in a shared workflow.
- A shared workflow or board is never changed by a step; this restates T-14 and changes it
  in no way.
