<!-- Generated from ldl/requirements/framework/ldl-project.requirements.ton by scripts/Sync-Ldl.ps1 -->

# Select the project requirements source · F-095

**Source**  `ldl-requirements-draft/1` · LDL 1.1 · SHA-256 `7f219d4d468c57377d1c5c9415721e49fc9095ba3782bf197f8a97b8611ead6e`

## Feature

<a id="ldl:F-095:feature:F-095"></a>

### F-095

**Output path**  framework/ldl-project.feature

**Tags**  @agent

## Scenarios

<a id="ldl:F-095:scenario:F-095-01"></a>

### F-095-01 · Publish only approved behavior

**Status**  Draft

- Given an empty project initialized with LDL
- When a stakeholder reviews a Draft
- Then its review page is available
- And only approval enables executable output

<a id="ldl:F-095:scenario:F-095-02"></a>

### F-095-02 · Preserve existing page projects

**Status**  Draft

- Given an existing page project
- When I update the framework
- Then page authoring remains active

<a id="ldl:F-095:scenario:F-095-03"></a>

### F-095-03 · Reject a stale approval

**Status**  Draft

- Given a previously approved scenario
- When someone changes its steps and keeps its approval
- Then comparing the candidate to its trusted base fails
