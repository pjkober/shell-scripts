---
id: task-0015
status: done
priority: medium
type: task
category: chore
parent_story: user-story-0015
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0015: Create Transient tmp Directory and Configure Git Exclusion

## Description
Create repository `tmp/` directory with `.gitkeep`, configure `.gitignore` to ignore all contents of `tmp/` while tracking `.gitkeep`, and document the convention in `docs/requirements.md` and `MANIFEST.md`.

**Justification & Goal:** Provide a standardized directory for temporary script executions, logs, and downloads while preventing git pollution.

## Acceptance Criteria
- [x] Create `tmp/.gitkeep`.
- [x] Update `.gitignore` with `/tmp/*` and `!/tmp/.gitkeep`.
- [x] Synchronize `docs/requirements.md` and `MANIFEST.md`.
- [x] Verify git ignore behavior on temporary files in `tmp/`.
- [x] Conclude task with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Created [tmp/.gitkeep](../../tmp/.gitkeep) to track directory in version control.
  - Updated [.gitignore](../../.gitignore) with `/tmp/*` and `!/tmp/.gitkeep`.
  - Added `tmp/` specification to [docs/requirements.md](../requirements.md#2-directory-structure-conventions).
  - Added `tmp/` entry to [MANIFEST.md](../../MANIFEST.md).
  - Linked [user-story-0015](../user-stories/user-story-0015-transient-scratch-directory.md) under [feature-0001](../features/feature-0001-directory-layout.md).
- **Test Results:**
  - Verified git status ignores arbitrary files in `tmp/` while tracking `tmp/.gitkeep`.
- **Decisions/Notes:**
  - Standardized `tmp/` across repository as the canonical ephemeral directory for intermediate artifacts and test runs.
