---
id: user-story-0007
title: "Extract Video Metadata"
type: user-story
change_type: feature
status: done
priority: high
parent_feature: feature-0005
dependencies: []
---

# User Story: Extract Video Metadata

## Parent Feature
- [[feature-0005 — Video Metadata Extraction]]

## User Story Statement
- **As a** video researcher
- **I want** to obtain curated JSON metadata for a given YouTube URL
- **so that** I have essential video information in a structured, queryable format

## Business Rules
- Output payload contracts and file formats defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#23-output-artifacts).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Metadata Extraction Success
- **Given** a valid YouTube URL
- **When** `yt-sub.sh` fetches metadata
- **Then** `<video_id>.BIG.json` and `<video_id>.json` are generated in the destination folder.

## Definition of Done (DoD)
- [x] Metadata download executes with `--skip-download --dump-json`.
- [x] `jq` parses essential attributes into clean JSON.

## Related Tasks
- [[task-007 — Extract Video Metadata Pipeline]]

---

## Implementation Notes
- **Tests:**
  - Validated parameter handling via `tests/test_yt-sub.sh`.
- **Verification Walkthrough:**
  Confirmed `yt-sub.sh` correctly executes metadata fetch and JSON extraction against `docs/modules/yt-sub.md`.
