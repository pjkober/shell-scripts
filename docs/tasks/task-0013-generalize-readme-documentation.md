---
id: task-0013
status: done
priority: medium
type: task
category: docs
parent_story: user-story-0013
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0013: Generalize README Documentation

## Description
Refactor `README.md` to be fully general and script-agnostic. Remove hardcoded script tables, specific usage commands, and script-specific test examples. Direct users to `docs/modules/<script-name>.md` and `-h` flags for script details in compliance with Single Source of Truth (SSOT).

**Justification & Goal:** Prevent documentation drift and duplication between the root `README.md` and dedicated module specifications in `docs/modules/`.

## Acceptance Criteria
- [x] Remove `## Script Inventory` table and `### Using scripts/yt-sub.sh` section from `README.md`.
- [x] Add general documentation and script usage section pointing to `docs/modules/`.
- [x] Generalize testing section with generic `./tests/test_<script-name>.sh` syntax.
- [x] Validate markdown links.
- [x] Conclude task with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Removed script inventory table and specific `scripts/yt-sub.sh` usage block from [README.md](../../README.md).
  - Added general documentation policy delegating script usage and parameters to [docs/modules/](../modules/) and inline CLI `-h`/`--help`.
  - Replaced script-specific test command with generic `./tests/test_<script-name>.sh`.
  - Linked [user-story-0013](../user-stories/user-story-0013-decouple-readme-from-individual-scripts.md) under [feature-0003](../features/feature-0003-ssot-specifications.md).
- **Test Results:**
  - Executed `tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Decisions/Notes:**
  - Preserved Single Source of Truth by ensuring `README.md` serves solely as repository-level overview, keeping script-specific specs isolated to `docs/modules/`.
