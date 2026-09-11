---
id: task-009
status: done
priority: high
type: task
category: feature
parent_story: user-story-0009
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-009: Implement Browser Session Cookie Option

## Description
Add support for the `-b <browser>` CLI option in `scripts/yt-sub.sh` to forward browser cookies to `yt-dlp`.

**Justification & Goal:** Provide a reliable fallback when aggressive YouTube throttling triggers HTTP 429 rate limit errors.

## Acceptance Criteria
- [x] Parse `-b` via `getopts`.
- [x] Append `--cookies-from-browser` option array to all `yt-dlp` requests.

## Verification
- **Changes Made:** Verified `getopts` block and array handling in `scripts/yt-sub.sh`.
- **Test Results:** `tests/test_yt-sub.sh` verified argument and flag parsing.
- **Decisions/Notes:** Supported browsers include chrome, firefox, safari, brave, edge.
