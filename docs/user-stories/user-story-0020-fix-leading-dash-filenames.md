---
id: user-story-0020
title: "Fix Handling of Video IDs and Filenames Starting with Dash"
type: user-story
change_type: fix
status: done
priority: high
parent_feature: feature-0005
dependencies: []
---

# User Story: Fix Handling of Video IDs and Filenames Starting with Dash

## Parent Feature
- [[feature-0005 — Video Metadata Extraction]]

## User Story Statement
- **As a** CLI user running `yt-sub.sh` on a YouTube video whose ID starts with `-` (e.g., `-_aZAt5TOSo`)
- **I want** all file operations (`rm`, `mv`, `jq`, `grep`, `mkdir`, `cd`) to treat filenames and values as positional arguments rather than CLI flags
- **so that** the script does not fail with `rm: illegal option -- _` or similar option-parsing errors

## Business Rules
- Metadata extraction and output file naming defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#23-output-artifacts).
- CLI robustness and safe quoting standards defined in [docs/requirements.md](../requirements.md#33-argument-parsing--cli-ergonomics).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Video ID Starting with Dash and Underscore
- **Given** a YouTube video with ID `-_aZAt5TOSo`
- **When** `yt-sub.sh` fetches metadata, creates slim JSON, removes `<id>.BIG.json`, and renames `<id>.<lang>.srt` to `<id>-<lang>.srt`
- **Then** all file commands (`rm`, `mv`, `jq`) use `--` end-of-options markers and complete with exit code 0, producing `-_aZAt5TOSo.json` and `-_aZAt5TOSo-<lang>.srt`.

## Definition of Done (DoD)
- [x] All file-operating commands in `scripts/yt-sub.sh` (`rm`, `mv`, `jq`, `grep`, `mkdir`, `cd`) guard positional file/pattern arguments with `--`.
- [x] Automated test in `tests/test_yt-sub.sh` verifies a video ID starting with `-_` (e.g., `-_aZAt5TOSo`) succeeds end-to-end.
- [x] Script syntax validated with `bash -n` and mock/unit test suites pass.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0020 — Fix Leading-Dash Filename Handling in yt-sub.sh]]

---

## Implementation Notes
- **Tests:**
  - `bash -n scripts/yt-sub.sh` and `bash -n tests/test_yt-sub.sh`: Syntax validation passed.
  - `./tests/test_yt-sub.sh`: 23 passed (Groups 1–4, including `-_aZAt5TOSo` regression test), 2 failed (Group 5 live integration tests failed due to local `[SSL: CERTIFICATE_VERIFY_FAILED]` in `yt-dlp`).
- **Key Decision / Finding:** Added `--` end-of-options markers before positional filename/pattern arguments in `rm`, `mv`, `jq`, `grep`, `mkdir`, and `cd` so video IDs starting with `-` (e.g., `-_aZAt5TOSo`) are never parsed as CLI flags.
