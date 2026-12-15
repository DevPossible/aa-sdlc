# AA-SDLC SDK

Agent skills and commands that implement the Agent Assisted Software Development Life Cycle
(AA-SDLC) methodology. The methodology says what a well-run agent-assisted project produces at
each step and why; this SDK gives an agent the how.

**Status:** published on npm with a Go CLI packed for six platforms and unit, integration
and installation E2E tests. Field use in Agent Possible informed the proportionate delivery
loop: one approved brief, early real integration and explicit acceptance boundaries. Sustained
delivery improvements still need measurement. See [docs/design.md](docs/design.md),
[decision 0021](docs/decisions/0021-proportionate-delivery-and-early-integration.md) and
[0.6.0 migration notes](docs/releases/0.6.0.md).

See the [0.9.0 release notes](docs/releases/0.9.0.md) for shared ticket projects:
the ticket mark, the minimum life cycle and how merged workflow states are read.

## We are opinionated, and here are the opinions

Read these before anything else. If you disagree, the framework is probably not for you, and we
would rather you know now. The opinions are grouped by what they govern; each line below is a
group's short form. Full statements, with what each rejects and what would change our mind, are
in [docs/opinions.md](docs/opinions.md).

- **The three systems** (O-02, O-03, O-04, O-09, O-27): source control, a ticket system, and a
  knowledge repository hold the state; the framework owns none; one repository, one ticket project;
  every knowledge base has the same six sections.
- **The shape of a repository** (O-05, O-06, O-07, O-16): one folder layout, four root scripts,
  three test tiers, and everything needed to build and operate the software, versioned.
- **Requirements** (O-01, O-15, O-20, O-28) come from one project source. Choose editable pages
  or versioned LDL records. Review behavior against product doctrines and generate Gherkin
  from Approved scenarios.
- **Tickets** (O-10, O-13, O-26, O-30): five kinds and one life cycle, moved by the steps that produce
  the evidence; a size is grounded in implementation thinking; a waiting ticket is checked
  against the repository before work starts; a ticket project shared with others is held to a
  minimum, and the states its workflow merges are read from evidence.
- **Commits and history** (O-14, O-17, O-19, O-22): Conventional Commits, small and cohesive,
  made under explicit user authorization, traceable to their purpose; dependencies change through the package manager.
- **The delivery path** (O-11, O-12, O-24, O-25, O-29): every pipeline step runs locally; end-to-end
  tests run against containers; build once and promote; environment settings live apart from
  functional settings; full-suite branch finish by default, integration-branch checkpoints by opt-in.
- **Practice** (O-08, O-18, O-21, O-23): Development proves the requirement and Testing goes
  beyond it; decisions are records; conventions are enforced by tools; tests are deterministic.

This SDK authors its own requirements in [LDL](ldl/README.md). Edit the
[records](ldl/requirements/) and run `./scripts/Sync-Ldl.ps1`. The same revision produces
[review pages](docs/knowledge/Requirements/) and [approved Gherkin](features/).
For a new project, `aa init -requirements ldl` opts into the
[LDL project workflow](docs/ldl-projects.md). Existing projects keep their current
authoring tools. Rehearse conversion before changing a project's requirements mode.

## Install

```
npm install -g aa-sdlc            # the newest release; Windows binaries are signed
aa setup                          # once per machine
cd c:\dev\myproject
aa init                           # once per repository
```

or, without changing directory: `aa init -path c:\dev\myproject`

The `aa` CLI bootstraps and maintains the install: `setup` for the machine, `init` for a
repository, plus `update` and `plugin`. The work itself happens inside your agent through
`/aa-<code>-<step>` commands, where the code is the discipline: `/aa-dev-implement`,
`/aa-qa-generate-tests`, `/aa-rel-release`. The framework's own code is `fw`: `/aa-fw-health`,
`/aa-fw-init`, and `/aa-fw-extend`, which walks you through building an extension when the
framework needs to know about your stack, your process, or your agent. Commands that author the
framework itself are `/aa-internal-*` and only work in this repository.

## What it will be

- One skill and command per step of the SDLC, from discovery through maintenance, each runnable
  standalone at any time.
- Opinionated for consistency, but not enforcing. The ticket system is the state store, the wiki is
  the memory, source control is the output. The SDK owns no process state.
- Target-agnostic: skills ship as `SKILL.md` folders; Claude Code is supported today, and Codex,
  Gemini CLI, OpenCode, Pi, Cursor, Hermes, and OpenClaw are planned. Only commands and hooks are
  adapted per target, and `aa setup` installs into every target it finds.
- Plugins: tech-stack packs, tool packs, and extra processes, each skill attached to a step or
  requirement. Deployable at project, user, team, or enterprise scope. Optional plugins live in
  `aa-sdlc-plugins`.
- `/aa-fw-health` checks the install, the environment, and the current project, and reports what
  is missing without blocking anything.

## Layout

```
docs/          design, tenets, opinions, vocabulary, guidance, requirements index, generated discipline review
ldl/           editable SDK requirements, governance records and review templates
features/      generated Gherkin and the LDL provenance manifest
scripts/       build and validation helpers
src/aa-sdlc/    the SDK content: skills, commands, workflow, plugins, targets
tests/         integration/ and e2e/ tiers (unit tests live with each project in src/)
initialize.ps1 bootstrap a fresh clone: tools and folders
build.ps1      validate skills and feature files, assemble the package into .build/
test.ps1       run tests by tier: -Tier unit|integration|e2e|all, -Filter
pack.ps1       version, build, test, and zip into .dist/
```

To try a release candidate before anything is published, `./scripts/Install-LocalRelease.ps1
-Version 0.1.0-rc.1` packs it, runs every test tier, and installs this platform's `aa` binary from
the packed artifact into a per-user folder on the PATH, without npm. Run it with `-Uninstall`
before installing the real package.

This is opinions 5, 6, and 7 applied to the framework's own repository.

## Licence and trademark

Licensed under the Functional Source License, version 1.1, with Apache 2.0 as the future
licence (`FSL-1.1-ALv2`): see [LICENSE.md](LICENSE.md). In short, use it for anything,
including commercial work and client projects, modify it, and contribute back; the one thing
you may not do is offer it, or a derivative of it, as a competing product. Each version becomes
Apache 2.0 two years after its release.

AA-SDLC is a trademark of DevPossible LLC. The licence grants no right to the name: a fork or
derivative may not present itself as AA-SDLC (decision record
[0009](docs/decisions/0009-functional-source-license.md)).

## Related

- Methodology and business case: https://aasdlc.com
- Source on GitHub: https://github.com/DevPossible/aa-sdlc
