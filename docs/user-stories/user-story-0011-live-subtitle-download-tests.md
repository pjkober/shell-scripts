---
id: user-story-0011
title: "Live Subtitle Download Tests"
type: user-story
change_type: test
status: done
priority: medium
parent_feature: feature-0004
dependencies: []
---

# User Story: Live Subtitle Download Tests

## Parent Feature
- [[feature-0004 — Subtitle Script Verification]]

## User Story Statement
- **As a** test engineer
- **I want** automated live download tests for videos with native manual subtitles in Polish and English
- **so that** real-world subtitle extraction and language tag accuracy (`*-pl.srt` and `*-en.srt`) are automatically validated

## Business Rules
- Testing standards defined in [docs/requirements.md](../requirements.md#4-testing--verification).
- Subtitle selection precedence and naming contracts defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#3-subtitle-selection--language-priority).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Polish Video Subtitle Extraction
- **Given** video URL `https://www.youtube.com/watch?v=8t914NVon6s` (Polish audio with manual Polish subtitles)
- **When** `yt-sub.sh` runs targeting a temporary directory
- **Then** `8t914NVon6s.BIG.json`, `8t914NVon6s.json`, and `8t914NVon6s-pl.srt` are produced.

### Scenario 2: English Video Subtitle Extraction
- **Given** video URL `https://www.youtube.com/watch?v=mP8topQl1l8` (English audio with manual English subtitles)
- **When** `yt-sub.sh` runs targeting a temporary directory
- **Then** `mP8topQl1l8.BIG.json`, `mP8topQl1l8.json`, and `mP8topQl1l8-en.srt` are produced.

## Definition of Done (DoD)
- [x] Automated live test function added to `tests/test_yt-sub.sh`.
- [x] Tests verify output files exist and are non-empty.
- [x] Test artifacts cleaned up from temporary directory upon test completion.
- [x] Both live scenarios pass with exit code 0.

## Related Tasks
- [[task-0011 — Add Live Subtitle Download Tests]]

---

## Implementation Notes
- **Tests:**
  - `tests/test_yt-sub.sh`: Both live test cases executed and passed.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Live extraction verified for Polish and English sources.
  2. `## Business Rules`: Confirmed subtitle naming and priority contracts against `docs/modules/yt-sub.md`.
  3. `## Acceptance Criteria (Gherkin Format)`: Both scenarios verified.
  4. `## Definition of Done (DoD)`: 100% of DoD checklist items satisfied.
- **Key Decision / Finding:** Fixed `language` field omission in `scripts/yt-sub.sh` to allow reliable detection of original spoken audio language.
