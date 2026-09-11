---
id: task-0012
status: done
priority: high
type: task
category: chore
parent_story: user-story-0012
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0012: Configure Git Version Control and Commit Workflow Rules

## Description
Initialize Git repository, create repository baseline commit, configure `.gitignore`, update `AGENTS.md` and `docs/requirements.md` with commit workflow rules (including `one-by-one` mode), and establish dedicated per-task commit execution.

**Justification & Goal:** Ensure full version control coverage, protect against tracking unwanted OS/transient files, and enforce deterministic, isolated commits per task across AI agent sessions.

## Acceptance Criteria
- [x] Initialize Git repository on default branch `main`.
- [x] Record initial baseline commit containing existing project files.
- [x] Create `.gitignore` for `.DS_Store`, temporary files, and test output caches.
- [x] Add Git commit granularity rule to `AGENTS.md`.
- [x] Add version control specification to `docs/requirements.md`.
- [x] Update `MANIFEST.md` and `docs/epics/epic-0002-engineering-governance.md`.
- [x] Commit task-0012 deliverables as a separate commit.

## Verification
- **Changes Made:**
  - Initialized empty Git repository (`git init -b main`).
  - Created initial repository baseline commit (`Initial commit`).
  - Created [.gitignore](../../.gitignore) with exclusion patterns for macOS artifacts, editor backups, and temporary files.
  - Added Git Commit Granularity Rule to [AGENTS.md](../../AGENTS.md).
  - Documented Section 5 (Version Control & Commit Workflow) in [docs/requirements.md](../requirements.md).
  - Registered [feature-0009](../features/feature-0009-git-version-control.md) in [docs/epics/epic-0002-engineering-governance.md](../epics/epic-0002-engineering-governance.md).
  - Updated [MANIFEST.md](../../MANIFEST.md) with `.gitignore` entry.
- **Test Results:**
  - `tests/test_yt-sub.sh` executed: 5 passed, 0 failed.
- **Decisions/Notes:**
  - Enforced separate Git commit creation upon task completion and on every atomic step when `one-by-one` is requested.
