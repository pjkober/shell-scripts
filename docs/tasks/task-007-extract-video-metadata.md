---
id: task-007
status: done
priority: high
type: task
category: feature
parent_story: user-story-0007
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-007: Extract Video Metadata Pipeline

## Description
Implement the single-request metadata retrieval and slim JSON generation in `scripts/yt-sub.sh`.

**Justification & Goal:** Provide comprehensive, structured video metadata without redundant field overhead.

## Acceptance Criteria
- [x] Fetch full metadata into `<video_id>.BIG.json`.
- [x] Parse core attributes into `<video_id>.json` using `jq`.

## Verification
- **Changes Made:** Verified metadata routines in `scripts/yt-sub.sh`.
- **Test Results:** `bash -n scripts/yt-sub.sh` clean.
- **Decisions/Notes:** Temporary file created with `mktemp` and cleaned up with `trap`.
