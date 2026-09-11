---
id: task-0011
status: done
priority: medium
type: task
category: test
parent_story: user-story-0011
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0011: Add Live Subtitle Download Tests

## Description
Extend `tests/test_yt-sub.sh` with live integration tests for Polish (`8t914NVon6s -> *-pl.srt`) and English (`mP8topQl1l8 -> *-en.srt`) YouTube videos, verifying file generation and cleanup.

**Justification & Goal:** Validate real-world extraction against YouTube's live API and verify that manual subtitles are correctly identified and prioritized by language.

## Acceptance Criteria
- [x] Add live test helper asserting presence and non-zero size of generated `.json` and `.srt` files.
- [x] Add test for `https://www.youtube.com/watch?v=8t914NVon6s` verifying `*-pl.srt` and `.json`.
- [x] Add test for `https://www.youtube.com/watch?v=mP8topQl1l8` verifying `*-en.srt` and `.json`.
- [x] Ensure all test directories and files are isolated in temporary folders.

## Verification
- **Changes Made:**
  - Preserved `language` field in `scripts/yt-sub.sh` slim JSON projection to ensure `ORIG_LANG` is accurately resolved.
  - Added `assert_live_download` function to `tests/test_yt-sub.sh`.
  - Added live integration test for Polish video (`8t914NVon6s` -> `8t914NVon6s.json` + `8t914NVon6s-pl.srt`).
  - Added live integration test for English video (`mP8topQl1l8` -> `mP8topQl1l8.json` + `mP8topQl1l8-en.srt`).
- **Test Results:**
  - Executed `./tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Decisions/Notes:**
  - Ensured all downloads occur in isolated `mktemp -d` directories with cleanup.
