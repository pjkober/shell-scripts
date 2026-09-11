---
id: task-0019
status: done
priority: high
type: task
category: test
parent_story: user-story-0019
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0019: Implement Comprehensive Tests for yt-sub.sh

## Description
Extend `tests/test_yt-sub.sh` to provide 100% test coverage for `scripts/yt-sub.sh` across all user story requirements, including CLI argument validation, browser cookie delegation, metadata extraction and schema validation, subtitle priority resolution branches, retry backoff behavior, missing dependencies, and edge cases.

**Justification & Goal:** Ensure every functional requirement, edge case, and failure path is verified by automated tests, preventing regressions and establishing rock-solid reliability.

## Acceptance Criteria
- [x] Add unit tests for missing argument handling for option flags (e.g. `-b` without an argument).
- [x] Add tests verifying missing dependency failure paths (`yt-dlp`, `jq`).
- [x] Add tests verifying custom output directory creation and JSON placement.
- [x] Add assertions verifying generated metadata JSON adheres to the required schema.
- [x] Add unit tests verifying browser cookies option (`-b`) delegation to `yt-dlp`.
- [x] Add unit tests covering all subtitle selection branches:
  - Author exact match
  - Author base language match
  - Author prefix match
  - Fallback to `en`
  - Fallback to `pl`
  - Fallback to first available language
  - Auto-captions original language match
  - No subtitles available at all (exit code 0)
- [x] Add tests covering subtitle download retry exhaustion and missing output files.
- [x] Retain existing live integration tests.
- [x] Ensure all tests pass with 0 failures and exit code 0.

## Verification
- **Changes Made:**
  - Expanded `tests/test_yt-sub.sh` with a fast, isolated mock harness using mock `yt-dlp` and mock `sleep` binaries.
  - Implemented 22 mock-based unit and boundary tests covering all validation, metadata, precedence, cookies, and retry paths.
  - Retained 2 live integration download tests for Polish and English videos.
- **Test Results:**
  - Executed `./tests/test_yt-sub.sh`: 24 passed, 0 failed.
- **Decisions/Notes:**
  - All mock tests complete in under 2 seconds; mock `sleep` allows testing retry logic and backoff delays instantaneously.
