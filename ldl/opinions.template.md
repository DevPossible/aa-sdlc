# AA-SDLC Opinions

**Status:** working draft. Edit [the governance source](../ldl/framework.governance.ldl) and run `./scripts/Sync-Ldl.ps1`.

The framework is opinionated, and we say so up front. An opinion is a deliberate stance the
framework takes where reasonable alternatives exist, chosen so that every project using the
framework does it the same way (T-08). Tenets say how the framework is designed; guidance says
how a step is done; an opinion says which of several defensible options the framework picks, and
why.

If you disagree with an opinion, the framework is probably not for you, and we would rather you
know that before `aa setup` than after. The opinions are grouped by what they govern so they can
be read a group at a time. Each has a stable ID, states the alternatives it rejects, and says
what would change the framework's mind. The lead sentence of each group is the short form; the
README repeats those and nothing more.

Together the opinions define what the framework treats as the truth for each kind of
information. The tooling keeps the links between them current (T-12); no one of them holds
another's truth.

| Kind of information | Source of truth |
|---------------------|-----------------|
| What the software must do | editable feature pages in the page workflow (O-01), [LDL records](../ldl/requirements/) in this SDK |
| What was built | source control (O-02) |
| What is happening, and what happened | the ticket system (O-03) |
| Why, and what was decided | the knowledge repository (O-04) and its decision records (O-18) |
| What the product is for, and what it will not be | the product's doctrines, on the knowledge base's Overview (O-28) |
---

## The three systems

The framework builds on source control, a ticket system, and a knowledge repository, and it
owns no state of its own because those three already hold it (T-04). Each repository maps to
exactly one ticket project, and every knowledge base has the same structure.

**O-02 All good development uses source control.**
{{O-02}}
*Requirements:* R-01, R-05.

**O-03 All good projects use a ticket manager.**
{{O-03}}
*Requirements:* R-02, R-08.

**O-04 All projects need a knowledge repository.**
{{O-04}}
*Requirements:* R-03, R-06.

**O-09 One repository, one ticket project.**
{{O-09}}
*Requirements:* R-02, R-07, R-22. *Guidance:* G-27.

**O-27 The knowledge base has one structure.**
{{O-27}}
*Requirements:* R-03, R-42. *Guidance:* G-53.

---

## The shape of a repository

Every repository has the same top-level layout, the same four root scripts, the same three
test tiers, and holds everything needed to build and operate the software. A fresh clone plus
the documented secrets is enough. This is what `aa init` lays down and `/aa-fw-health` checks.

**O-05 All repositories share one folder structure, whatever they contain.**
{{O-05}}
*Requirements:* R-18.

**O-06 Every repository has root scripts for initialize, build, test, and pack.**
{{O-06}}
*Requirements:* R-10, R-11, R-19, R-20, R-45.

**O-07 Every repository has unit, integration, and end-to-end tests.**
{{O-07}}
*Requirements:* R-11, R-21.

**O-16 Version everything needed to build and operate the software.**
{{O-16}}
*Requirements:* R-05, R-06, R-19, R-30. *Guidance:* G-11, G-37, G-38.

---

## Requirements

O-01 describes the page workflow installed in downstream projects. In the SDK, [decision
0023](decisions/0023-ldl-requirements.md) proposes repository records as the editable
source. Both workflows generate approved scenarios and check them against product doctrines.

**O-01 Requirements are written in Gherkin, on pages everyone can edit.**
{{O-01}}
*Requirements:* R-03, R-16, R-17. *Guidance:* G-18, G-49.

**O-15 A requirement starts with written goals; the mock-up comes after.**
{{O-15}}
*Requirements:* R-02, R-16, R-29. *Guidance:* G-35, G-36.

**O-20 The simplest design that meets the scenarios.**
{{O-20}}
*Requirements:* R-16, R-34. *Guidance:* G-43.

**O-28 Every product has doctrines, and every requirement is checked against them.**
{{O-28}}
*Requirements:* R-48. *Guidance:* G-57, G-58.

---

## Tickets

Every ticket is one of five kinds and moves through one life cycle, moved by the steps that
produce the evidence. A ticket carries the thinking behind its size, and a ticket that has waited
is checked against the repository as it is now before work starts on it. A ticket project shared
with others is held to a minimum, and the states its workflow merges are read from evidence.

**O-10 A size is grounded in implementation thinking.**
{{O-10}}
*Requirements:* R-02, R-23. *Guidance:* G-28.

**O-13 A refined ticket is checked against the repository before work starts.**
{{O-13}}
*Requirements:* R-01, R-02, R-05, R-16, R-27. *Guidance:* G-31, G-32.

**O-26 Tickets follow one hierarchy and one life cycle.**
{{O-26}}
*Requirements:* R-02, R-41, R-43. *Guidance:* G-51, G-52.

**O-30 A shared ticket project is held to a minimum; above it, merged states are read from evidence.**
{{O-30}}
*Requirements:* R-22, R-41, R-43, R-50, R-51. *Guidance:* G-51, G-55.

---

## Commits and history

The history is data: every commit is a Conventional Commit, small and cohesive, made by the
user, traceable to its purpose, and dependency changes go through the package manager so the
history is honest about what was resolved.

**O-14 Commit messages are Conventional Commits.**
{{O-14}}
*Requirements:* R-01, R-05, R-08, R-28. *Guidance:* G-08, G-09, G-33, G-34.

**O-17 Small, cohesive commits under explicit user authorization.**
{{O-17}}
*Requirements:* R-01, R-05, R-31. *Guidance:* G-11, G-39, G-40.

**O-19 Every change traces back to its purpose.**
{{O-19}}
*Requirements:* R-01, R-02, R-08, R-16, R-33. *Guidance:* G-09, G-19, G-26, G-42.

**O-22 Dependencies change through the package manager, never by hand.**
{{O-22}}
*Requirements:* R-04, R-05, R-36. *Guidance:* G-06, G-39, G-45.

---

## The delivery path

Everything the pipeline does runs locally, the end-to-end tier runs against containers, one
built artifact is promoted through every environment, and what varies by environment is kept
apart from what does not. Full-suite branch finish is the default; projects may opt into
scoped merges with full integration-branch checkpoints.

**O-11 Every pipeline step runs locally, exactly.**
{{O-11}}
*Requirements:* R-10, R-11, R-20, R-24. *Guidance:* G-29.

**O-12 End-to-end tests run against containers.**
{{O-12}}
*Requirements:* R-11, R-21, R-25, R-26. *Guidance:* G-30.

**O-24 Build once; promote the same artifact.**
{{O-24}}
*Requirements:* R-20, R-30, R-38. *Guidance:* G-47.

**O-25 Environment settings and functional settings live apart.**
{{O-25}}
*Requirements:* R-30, R-39. *Guidance:* G-38, G-48.

**O-29 Full-suite branch finish by default; checkpoints by explicit project choice.**
{{O-29}}
*Requirements:* R-11, R-49. *Guidance:* G-04, G-06, G-46, G-59.

---

## Practice

Development proves the requirement and Testing goes beyond it; decisions are records;
conventions are enforced by tools; tests are deterministic and independent.

**O-08 Development proves the requirement; Testing goes beyond it.**
{{O-08}}
*Requirements:* R-11, R-16, R-21. *Guidance:* G-20, G-21, G-60.

**O-18 Decisions are decision records.**
{{O-18}}
*Requirements:* R-02, R-03, R-06, R-32. *Guidance:* G-41.

**O-21 Conventions are enforced by tools, not by people.**
{{O-21}}
*Requirements:* R-09, R-12, R-15, R-35, R-44, R-45. *Guidance:* G-01, G-06, G-44, G-50.

**O-23 Tests are deterministic and independent.**
{{O-23}}
*Requirements:* R-11, R-21, R-25, R-37. *Guidance:* G-06, G-46.

---

## Candidates

None at present. Propose one with `/aa-internal-new-opinion`.
