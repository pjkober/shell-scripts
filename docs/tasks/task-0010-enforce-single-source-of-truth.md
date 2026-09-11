---
id: task-0010
status: done
priority: high
type: task
category: refactor
parent_story: user-story-0010
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0010: Enforce Single Source of Truth across Documentation

## Description
Eliminate domain rule duplication and align Epic/Feature boundaries so that `epic-0002` manages framework governance, `epic-0003` manages `yt-sub.sh` end-to-end, and all business rules link to SSOT files.

**Justification & Goal:** Achieve 100% compliance with the SSOT rule in `AGENTS.md`.

## Acceptance Criteria
- [x] Point 1: Shift script-specific features/stories (`user-story-0005`, `user-story-0006`) under `epic-0003`.
- [x] Point 2: Replace duplicated business rules in features and user stories with relative links to `docs/requirements.md` and `docs/modules/yt-sub.md`.
- [x] Point 3: Update `epic-0002`, `epic-0003`, and `MANIFEST.md` accordingly.

## Verification
- **Changes Made:**
  - Decoupled `epic-0002` from script deliverables.
  - Linked all `yt-sub.sh` features (`feature-0004`, `feature-0005`, `feature-0006`, `feature-0007`, `feature-0008`) to `epic-0003`.
  - Replaced duplicate business rule definitions with relative links to `docs/modules/yt-sub.md` and `docs/requirements.md`.
- **Test Results:**
  - Audited relative links across all files in `docs/`.
  - Automated tests `./tests/test_yt-sub.sh` passing: 3 passed, 0 failed.
- **Decisions/Notes:**
  - Verified zero duplicated domain rules remaining in features or user stories.
