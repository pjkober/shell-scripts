---
id: user-story-0008
title: "Download Prioritized Subtitles"
type: user-story
change_type: feature
status: done
priority: high
parent_feature: feature-0006
dependencies: []
---

# User Story: Download Prioritized Subtitles

## Parent Feature
- [[feature-0006 — Subtitle Track Download]]

## User Story Statement
- **As a** transcriber and analyst
- **I want** to automatically download the best available subtitle track in SRT format
- **so that** I have ready-to-read subtitles without manual language selection or format conversion

## Business Rules
- Subtitle track prioritization, language precedence, and output format defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#3-subtitle-selection--language-priority).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Subtitle Priority Resolution
- **Given** video metadata containing multiple subtitle tracks
- **When** the subtitle selector evaluates available languages
- **Then** exactly one track is chosen according to precedence rules in `docs/modules/yt-sub.md` and converted to SRT.

## Definition of Done (DoD)
- [x] Subtitle selection logic selects single track.
- [x] Downloaded track is converted to `.srt`.

## Related Tasks
- [[task-008 — Download Prioritized Subtitles Pipeline]]

---

## Implementation Notes
- **Tests:**
  - Syntax check and input verification in `tests/test_yt-sub.sh`.
- **Verification Walkthrough:**
  Confirmed subtitle prioritization and SRT conversion logic in `scripts/yt-sub.sh` against `docs/modules/yt-sub.md`.
