---
id: task-0020
status: done
priority: high
type: task
category: bug
parent_story: user-story-0020
owner: pjk
created: 2026-12-11
updated: 2026-12-11
dependencies: []
---

# Task-0020: Fix Leading-Dash Filename Handling in yt-sub.sh

## Description
Fix option-parsing failures in `scripts/yt-sub.sh` when a YouTube video ID starts with `-` (e.g., `-_aZAt5TOSo`), which previously caused `rm -f "$BIG_JSON"` to fail with `rm: illegal option -- _` and put `mv`/`jq` at risk of misinterpreting filenames as flags.

**Justification & Goal:** Ensure `yt-sub.sh` reliably processes any valid YouTube video ID, including IDs beginning with `-` and containing `_`.

## Acceptance Criteria
- [x] Add `--` end-of-options guards to `rm`, `mv`, `jq`, `grep`, `mkdir`, and `cd` calls in `scripts/yt-sub.sh`.
- [x] Add regression test in `tests/test_yt-sub.sh` covering video ID `-_aZAt5TOSo`.
- [x] Verify syntax with `bash -n scripts/yt-sub.sh` and run `./tests/test_yt-sub.sh`.
- [x] Update user story and task status and conclude with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Updated [scripts/yt-sub.sh](../../scripts/yt-sub.sh) to pass `--` before positional arguments in `mkdir`, `cd`, `rm`, `mv`, `jq`, and `grep`.
  - Added regression test for `-_aZAt5TOSo` in [tests/test_yt-sub.sh](../../tests/test_yt-sub.sh).
- **Test Results:**
  - `bash -n scripts/yt-sub.sh` & `bash -n tests/test_yt-sub.sh`: Passed (exit code 0).
  - `./tests/test_yt-sub.sh`: 23 passed (Groups 1–4), 2 failed (Group 5 live downloads failed with `SSL: CERTIFICATE_VERIFY_FAILED` in `yt-dlp`).
