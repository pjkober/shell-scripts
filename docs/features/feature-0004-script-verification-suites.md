---
id: feature-0004
title: "Subtitle Script Verification"
type: feature
status: completed
priority: high
parent_epic: epic-0003
dependencies: []
---

# Feature-0004: Subtitle Script Verification

## Parent Epic
- [[epic-0003 — YouTube Subtitle Downloader]]

## Purpose & Description
Provide automated regression and live verification suites for `scripts/yt-sub.sh` in `tests/test_yt-sub.sh`.

## User Value
Ensures `yt-sub.sh` operates predictably, rejects invalid arguments gracefully, and successfully downloads live subtitles in Polish and English.

## Business Rules
- Testing standards defined in [docs/requirements.md](../requirements.md#4-testing--verification).
- Input contracts and expected exit codes defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#2-interface-contract).
- Subtitle naming and priority contracts defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#3-subtitle-selection--language-priority).

## User Stories
- [[user-story-0006 — Verify YouTube Subtitle Script]]
- [[user-story-0011 — Live Subtitle Download Tests]]
- [[user-story-0019 — Comprehensive Test Coverage for yt-sub.sh]]

## Acceptance Criteria
- [x] Test suite `tests/test_yt-sub.sh` verifies input parameters and failure modes.
- [x] Live tests verify subtitle extraction for Polish (`*-pl.srt`) and English (`*-en.srt`) videos.
- [x] Syntax checking passes via `bash -n`.

---

## Implementation Notes
- **Tests:**
  - **Automated Tests:** `tests/test_yt-sub.sh` (5 tests passing).
- **Verification Walkthrough:**
  1. `## Purpose & Description`: Regression and live test suites verified.
  2. `## User Value`: Automated stability guarantee for real-world downloads.
  3. `## Business Rules`: Validated against SSOT in `docs/modules/yt-sub.md`.
  4. `## Acceptance Criteria`: 100% verified.
