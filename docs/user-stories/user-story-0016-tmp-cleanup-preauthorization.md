---
id: user-story-0016
title: "Transient Directory Auto-Cleanup Preauthorization"
type: user-story
change_type: feature
status: done
priority: medium
parent_feature: feature-0001
dependencies: []
---

# User Story: Transient Directory Auto-Cleanup Preauthorization

## Parent Feature
- [[feature-0001 — Repository Directory Layout]]

## User Story Statement
- **As an** AI agent and automation script runner
- **I want** pre-authorized cleanup rights for the `tmp/` directory codified in `AGENTS.md` and `docs/requirements.md`
- **so that** intermediate files, temporary logs, and script outputs can be deleted or overwritten autonomously without interrupting the user for confirmation

## Business Rules
- Comply with directory structure policies in [docs/requirements.md](../requirements.md#2-directory-structure-conventions).
- Preauthorization applies exclusively to contents within `tmp/` (preserving `tmp/.gitkeep`), never to general project assets or other workspace directories.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Autonomous Deletion in tmp Directory
- **Given** transient files or directories located within `tmp/`
- **When** an AI agent needs to clean up, overwrite, or remove them
- **Then** the agent executes deletion without seeking interactive confirmation, while preserving `tmp/.gitkeep`.

## Definition of Done (DoD)
- [x] Rule added to `AGENTS.md` under Core Constraints.
- [x] Policy synchronized in `docs/requirements.md`.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0016 — Authorize Unattended Cleanup for tmp Directory]]

---

## Implementation Notes
- **Tests:**
  - Audited rule clarity and alignment with project constraints in `AGENTS.md`.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Unattended cleanup capability granted for `tmp/`.
  2. `## Business Rules`: Confirmed restriction strictly to `tmp/` with preservation of `tmp/.gitkeep`.
  3. `## Acceptance Criteria (Gherkin Format)`: Verified Scenario 1.
  4. `## Definition of Done (DoD)`: 100% of checklist items satisfied.
- **Key Decision / Finding:** Eliminated friction in automated testing and script executions by codifying preauthorization in project governance.
