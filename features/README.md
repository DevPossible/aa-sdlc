# Features

The SDK generates these files from [LDL](../ldl/README.md). The tests read the
approved scenarios. `ldl-gherkin.json` tracks the source, omissions, and output digests.

## Layout

```
features/
  framework/      how the framework itself behaves (requirements sync, test responsibility, extensibility)
  cli/            one feature per aa CLI verb
  agent/          one feature per agent-only command
  requirements/   the requirements registry as scenarios, one file per kind
  <discipline>/   one feature per step
```

Each topic maps `ldl/requirements/<topic>/<name>.requirements.ldl` to its configured
output path under `features/`.

## Conventions

- One feature per LDL document. Its description explains why the feature exists.
- Every scenario is tagged with the framework IDs it realises: `@T-nn`, `@O-nn`, `@R-nn`,
  `@G-nn`. Requirement scenarios also carry their level: `@required`, `@recommended`,
  `@informational`.
- Every feature carries a stable id, `F-nnn`, and every scenario one derived from it, `F-nnn-nn`
  (G-49). Allocate IDs in the source and retain them through retirement.
- Review pages include all statuses. Only Approved scenarios generate Gherkin.
- Scenarios describe observable behaviour in plain language. They name tool categories, never
  tools (T-01).

## Changing a requirement

Edit the corresponding LDL record and run `./scripts/Sync-Ldl.ps1`. Review the diff
and run `./scripts/Sync-Ldl.ps1 -Check` before committing.
