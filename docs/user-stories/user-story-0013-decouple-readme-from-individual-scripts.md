---
id: user-story-0013
title: "Decouple README From Individual Scripts"
type: user-story
change_type: docs
status: done
priority: medium
parent_feature: feature-0003
dependencies: []
---

# User Story: Decouple README From Individual Scripts

## Parent Feature
- [[feature-0003 — Single Source of Truth Standards]]

## User Story Statement
- **As a** developer and project maintainer
- **I want** the root `README.md` to provide a general repository overview decoupled from specific script entries and usage examples
- **so that** documentation maintains a Single Source of Truth (SSOT), preventing stale usage details in the root overview and directing users to dedicated module specifications in `docs/modules/`

## Business Rules
- Enforce the Single Source of Truth convention defined in [AGENTS.md](../../AGENTS.md) and [docs/requirements.md](../requirements.md).
- Root `README.md` must remain general and must not duplicate script-specific syntax, parameters, or dedicated examples.
- Script-specific usage and documentation must reside exclusively in `docs/modules/<script-name>.md` and CLI `--help` text.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: General Project Overview
- **Given** the root `README.md` file
- **When** reviewed for repository structure and policies
- **Then** it describes general purpose, directory roles, engineering standards, and testing procedures without script-specific execution snippets.

### Scenario 2: Script Documentation Delegation
- **Given** a user seeking usage instructions for a specific script
- **When** reading `README.md`
- **Then** the user is directed to `docs/modules/<script-name>.md` and `./scripts/<script-name>.sh -h` rather than reading embedded script examples.

## Definition of Done (DoD)
- [x] Script-specific usage examples and tables removed from `README.md`.
- [x] Generic pointers to `docs/modules/<script-name>.md` and `./scripts/<script-name>.sh -h` added.
- [x] Generic testing instructions (`./tests/test_<script-name>.sh`) provided without hardcoding a single script.
- [x] Relative links to `docs/` and `knowledge/` verified.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0013 — Generalize README Documentation]]

---

## Implementation Notes
- **Tests:**
  - Audited links in `README.md`.
  - Executed `tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Verification Walkthrough:**
  1. `## User Story Statement`: `README.md` generalized as repository-wide architectural overview.
  2. `## Business Rules`: Validated SSOT enforcement; all script-specific usage is delegated to `docs/modules/` and CLI help.
  3. `## Acceptance Criteria (Gherkin Format)`: Verified Scenarios 1 and 2.
  4. `## Definition of Done (DoD)`: 100% of checklist items satisfied.
- **Key Decision / Finding:** Fully decoupled root documentation from individual script lifecycles.
