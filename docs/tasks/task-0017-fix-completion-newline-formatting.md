---
id: task-0017
status: done
priority: low
type: task
category: bug
parent_story: user-story-0017
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0017: Fix Completion Output Trailing Newline Formatting

## Description
Fix literal `/n` typo in final echo statement of `scripts/yt-sub.sh` line 231, replacing it with a clean blank line.

**Justification & Goal:** Ensure terminal output clean formatting without unintended raw escape strings.

## Acceptance Criteria
- [x] Replace literal `/n` in `scripts/yt-sub.sh` with a blank line (`echo ""`).
- [x] Verify script syntax with `bash -n`.
- [x] Run test suite.
- [x] Conclude task with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Modified [scripts/yt-sub.sh](../../scripts/yt-sub.sh) line 231 to output `==> Done: $SLIM_JSON + $DST` followed by `echo ""` on line 232.
  - Linked [user-story-0017](../user-stories/user-story-0017-fix-completion-newline-formatting.md) under [feature-0006](../features/feature-0006-subtitle-track-download.md).
- **Test Results:**
  - `bash -n scripts/yt-sub.sh`: Passed with exit code 0.
  - `./tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Decisions/Notes:**
  - Standardized terminal spacing cleanly using `echo ""` without raw literal escapes.
