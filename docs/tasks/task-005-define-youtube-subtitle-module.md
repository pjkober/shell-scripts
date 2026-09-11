---
id: task-005
status: done
priority: high
type: task
category: docs
parent_story: user-story-0005
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-005: Define YouTube Subtitle Module Specification

## Description
Author `docs/modules/yt-sub.md` documenting parameters, output artifacts, dependencies, and HTTP 429 rate limit mitigation for `scripts/yt-sub.sh`.

**Justification & Goal:** Provide comprehensive module-level technical contracts for `yt-sub.sh`.

## Acceptance Criteria
- [x] `docs/modules/yt-sub.md` created.
- [x] Documented CLI parameters, cookies option `-b`, JSON/SRT outputs, and rate limiting strategy.

## Verification
- **Changes Made:** Created `docs/modules/yt-sub.md`.
- **Test Results:** Interface details verified against `scripts/yt-sub.sh`.
- **Decisions/Notes:** Included explanation of original audio language prioritization.
