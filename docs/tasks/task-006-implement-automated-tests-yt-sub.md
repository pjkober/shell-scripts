---
id: task-006
status: done
priority: high
type: task
category: test
parent_story: user-story-0006
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-006: Implement Automated Tests for yt-sub.sh

## Description
Write automated Bash test runner in `tests/test_yt-sub.sh` to test argument handling, unknown options, and non-URL inputs.

**Justification & Goal:** Guard against regressions in argument parsing and exit behavior.

## Acceptance Criteria
- [x] `tests/test_yt-sub.sh` implemented and executable.
- [x] All 3 test cases pass with exit code 0.

## Verification
- **Changes Made:** Created `tests/test_yt-sub.sh`.
- **Test Results:** Ran `./tests/test_yt-sub.sh` — 3 passed, 0 failed.
- **Decisions/Notes:** Used exit code assertion helper.
