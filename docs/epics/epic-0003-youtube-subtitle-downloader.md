---
id: epic-0003
title: "YouTube Subtitle Downloader"
type: epic
status: completed
priority: high
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Epic-0003: YouTube Subtitle Downloader

## Purpose & Summary
Provide an automated CLI pipeline in `scripts/yt-sub.sh` to download structured video metadata and prioritized subtitles from YouTube.

## Business Goal & Value
Enable content consumers and researchers to reliably extract clean subtitle transcripts and video metadata without encountering YouTube rate limiting barriers.

## Scope
### In Scope
- Metadata retrieval and transformation into curated JSON files.
- Subtitle selection prioritizing native audio captions and conversion to SRT format.
- Reusable browser cookie sessions to circumvent HTTP 429 rate limit blocks.
- Authoritative module specification in `docs/modules/yt-sub.md`.
- Automated test suites in `tests/test_yt-sub.sh`.

### Out of Scope
- Direct video or audio stream media downloading.

## Features
- [[feature-0005 — Video Metadata Extraction]]
- [[feature-0006 — Subtitle Track Download]]
- [[feature-0007 — Rate Limit Mitigation]]
- [[feature-0008 — Module Specification Documentation]]
- [[feature-0004 — Subtitle Script Verification]]

## Success Criteria & Definition of Done
- Single-request metadata extraction producing `<id>.BIG.json` and `<id>.json`.
- Automatic selection of one subtitle track saved as `<id>-<lang>.srt`.
- Support for `-b <browser>` to load existing browser session credentials.
- Module contract defined in `docs/modules/yt-sub.md`.
- Automated test suite passing in `tests/test_yt-sub.sh`.

---

## Implementation Notes
- **Tests:**
  - **Script Test Suites:** `tests/test_yt-sub.sh` validating CLI arguments and syntax.
- **Verification Walkthrough:**
  1. `## Purpose & Summary`: Complete standalone pipeline delivered in `scripts/yt-sub.sh`.
  2. `## Business Goal & Value`: Automated metadata and subtitle extraction operational.
  3. `### In Scope`: Verified metadata parsing, subtitle prioritization, and cookie support.
  4. `## Success Criteria & Definition of Done`: 100% verified against `docs/modules/yt-sub.md`.
- **Key Decision / Finding:** Subtitle prioritization selects original spoken language captions first to prevent YouTube auto-translation 429 rate limits.
