---
id: feature-0006
title: "Subtitle Track Download"
type: feature
status: completed
priority: high
parent_epic: epic-0003
dependencies: []
---

# Feature-0006: Subtitle Track Download

## Parent Epic
- [[epic-0003 — YouTube Subtitle Downloader]]

## Purpose & Description
Identify, download, and convert exactly one optimal subtitle track for the target YouTube video.

## User Value
Users obtain ready-to-use `.srt` subtitles without manually selecting language codes or managing subtitle format conversions.

## Business Rules
- Subtitle track prioritization, language precedence, and output format defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#3-subtitle-selection--language-priority).

## User Stories
- [[user-story-0008 — Download Prioritized Subtitles]]
- [[user-story-0017 — Fix Completion Output Trailing Newline Formatting]]


## Acceptance Criteria
- [x] Selects single optimal subtitle track based on language priority.
- [x] Downloads and outputs clean SubRip `.srt` file.

---

## Implementation Notes
- **Tests:**
  - **Unit / Function Tests:** `tests/test_yt-sub.sh` input validation and `bash -n` syntax check.
- **Verification Walkthrough:**
  1. `## Purpose & Description`: Verified subtitle extraction logic in `scripts/yt-sub.sh` lines 134-210.
  2. `## User Value`: Automated priority resolution.
  3. `## Business Rules`: Verified against SSOT in `docs/modules/yt-sub.md`.
  4. `## Acceptance Criteria`: 100% verified.
