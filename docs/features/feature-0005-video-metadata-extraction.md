---
id: feature-0005
title: "Video Metadata Extraction"
type: feature
status: completed
priority: high
parent_epic: epic-0003
dependencies: []
---

# Feature-0005: Video Metadata Extraction

## Parent Epic
- [[epic-0003 — YouTube Subtitle Downloader]]

## Purpose & Description
Fetch comprehensive video metadata from YouTube via `yt-dlp` in a single network request and parse essential attributes into a slim JSON format.

## User Value
Provides structured video metadata (title, channel, upload date, chapters, description) without bloated or redundant fields.

## Business Rules
- Output payload contracts and file formats defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#23-output-artifacts).

## User Stories
- [[user-story-0007 — Extract Video Metadata]]

## Acceptance Criteria
- [x] Initial request generates `<video_id>.BIG.json`.
- [x] Subsequent `jq` transformation produces `<video_id>.json`.

---

## Implementation Notes
- **Tests:**
  - **Unit / Function Tests:** `tests/test_yt-sub.sh` validating arguments and URL format.
- **Verification Walkthrough:**
  1. `## Purpose & Description`: Verified metadata pipeline in `scripts/yt-sub.sh` lines 82-132.
  2. `## User Value`: Generates clean JSON artifacts.
  3. `## Business Rules`: Verified against SSOT in `docs/modules/yt-sub.md`.
  4. `## Acceptance Criteria`: 100% satisfied.
