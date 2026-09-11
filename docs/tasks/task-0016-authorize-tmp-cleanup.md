---
id: task-0016
status: done
priority: medium
type: task
category: docs
parent_story: user-story-0016
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0016: Authorize Unattended Cleanup for tmp Directory

## Description
Document and codify autonomous cleanup authorization for the `tmp/` directory in `AGENTS.md` and `docs/requirements.md`, empowering the AI agent to remove and overwrite transient files within `tmp/` without seeking user confirmation.

**Justification & Goal:** Prevent interactive prompt blocks and facilitate automated script runs and testing.

## Acceptance Criteria
- [x] Add `Transient Directory Auto-Cleanup Authorization` rule to `AGENTS.md`.
- [x] Update `docs/requirements.md` directory table entry for `tmp/`.
- [x] Conclude task with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Added `Transient Directory Auto-Cleanup Authorization` constraint to [AGENTS.md](../../AGENTS.md).
  - Updated directory structure table in [docs/requirements.md](../requirements.md#2-directory-structure-conventions) to specify unattended cleanup authorization for `tmp/`.
  - Linked [user-story-0016](../user-stories/user-story-0016-tmp-cleanup-preauthorization.md) in [feature-0001](../features/feature-0001-directory-layout.md).
- **Test Results:**
  - Verified document formatting and cross-references.
- **Decisions/Notes:**
  - Preauthorization is strictly confined to `tmp/` while safeguarding `tmp/.gitkeep` and all other workspace paths.
