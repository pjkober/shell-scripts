---
id: task-008
status: done
priority: high
type: task
category: feature
parent_story: user-story-0008
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-008: Download Prioritized Subtitles Pipeline

## Description
Implement subtitle track prioritization, retrieval, and conversion to SubRip (.srt) in `scripts/yt-sub.sh`.

**Justification & Goal:** Deliver automated subtitle extraction favoring the video's original spoken language to prevent rate limit failures.

## Acceptance Criteria
- [x] Prioritize manual captions over auto captions.
- [x] Select original spoken language before falling back to `en` or `pl`.
- [x] Save formatted output as `<video_id>-<lang>.srt`.

## Verification
- **Changes Made:** Verified subtitle resolution and download commands in `scripts/yt-sub.sh`.
- **Test Results:** Syntax check passed.
- **Decisions/Notes:** Used yt-dlp `--convert-subs srt` flag.
