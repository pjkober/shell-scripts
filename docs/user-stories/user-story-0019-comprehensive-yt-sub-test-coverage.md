---
id: user-story-0019
title: "Comprehensive Test Coverage for yt-sub.sh"
type: user-story
change_type: test
status: done
priority: high
parent_feature: feature-0004
dependencies: []
---

# User Story: Comprehensive Test Coverage for yt-sub.sh

## Parent Feature
- [[feature-0004 — Subtitle Script Verification]]

## User Story Statement
- **As a** test engineer
- **I want** comprehensive automated test suites covering all CLI validation, browser cookie delegation, metadata parsing, subtitle prioritization, retry logic, and error boundaries in `scripts/yt-sub.sh`
- **so that** 100% of user story requirements and code branches are automatically verified without regression risks

## Business Rules
- Testing standards defined in [docs/requirements.md](../requirements.md#4-testing--verification).
- Interface contracts and CLI parameters defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#2-interface-contract).
- Subtitle selection precedence and naming contracts defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#3-subtitle-selection--language-priority).
- Verification requirements spanning [user-story-0006](user-story-0006-verify-youtube-subtitle-script.md), [user-story-0007](user-story-0007-extract-video-metadata.md), [user-story-0008](user-story-0008-download-prioritized-subtitles.md), [user-story-0009](user-story-0009-reuse-browser-session-cookies.md), and [user-story-0011](user-story-0011-live-subtitle-download-tests.md).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: CLI Argument and Option Error Handling
- **Given** `scripts/yt-sub.sh`
- **When** invoked with missing arguments, unknown flags (`-z`), missing flag values (`-b`), non-URL arguments, or missing system tools (`yt-dlp`, `jq`)
- **Then** the script exits with code 1 and writes diagnostic errors to stderr.

### Scenario 2: Metadata Extraction, Schema Validation, and Output Directory
- **Given** a valid YouTube video URL and optional custom output directory
- **When** `scripts/yt-sub.sh` processes the video
- **Then** the output directory is created if missing, and curated metadata `<id>.json` contains all required schema fields (`id`, `title`, `duration`, `language`, etc.).

### Scenario 3: Subtitle Selection and Language Precedence
- **Given** metadata with various subtitle track combinations (author exact match, base match, prefix match, `en` fallback, `pl` fallback, first available, auto-only, or none)
- **When** `scripts/yt-sub.sh` resolves the subtitle track
- **Then** exactly one track is chosen adhering to precedence rules, or exits with code 0 when no subtitles exist.

### Scenario 4: Browser Session Cookie Delegation
- **Given** flag `-b chrome`
- **When** `scripts/yt-sub.sh` is invoked
- **Then** `--cookies-from-browser chrome` is passed to all underlying `yt-dlp` invocations.

### Scenario 5: Retry Handling and Failure Boundaries
- **Given** failing network or subtitle download calls
- **When** subtitle downloading is attempted
- **Then** retries up to 5 attempts before exiting with code 1 upon exhaustion.

### Scenario 6: Live Integration Download
- **Given** live Polish (`8t914NVon6s`) and English (`mP8topQl1l8`) YouTube videos
- **When** `tests/test_yt-sub.sh` runs live integration tests
- **Then** both scenarios download metadata and SRT files successfully with exit code 0.

## Definition of Done (DoD)
- [x] Comprehensive test suite implemented in `tests/test_yt-sub.sh`.
- [x] 100% of CLI argument handling, browser cookies, metadata extraction, language prioritization, and failure branches covered.
- [x] All tests pass cleanly with exit code 0.
- [x] Documentation synchronized in `docs/features/feature-0004-script-verification-suites.md` and `MANIFEST.md`.

## Related Tasks
- [[task-0019 — Implement Comprehensive Tests for yt-sub.sh]]

---

## Implementation Notes
- **Tests:**
  - **Group 1: CLI Arguments & Input Validation (7 tests):** Verified missing arguments, unknown option (`-z`), missing argument for `-b`, invalid URLs, non-http protocols, and missing `yt-dlp` and `jq` binaries.
  - **Group 2: Metadata Extraction & Output Directory (3 tests):** Verified metadata fetch error handling, curated JSON schema validation via `jq`, and recursive output directory creation (`mkdir -p`).
  - **Group 3: Browser Session Cookies Delegation (1 test):** Verified `-b` flag propagates `--cookies-from-browser` across both metadata fetch and subtitle download operations.
  - **Group 4: Subtitle Selection Precedence & Error Boundaries (11 tests):** Verified author exact match, base match (`pt` for `pt-BR`), prefix match (`pt-BR` for `pt`), fallback to `en`, fallback to `pl`, fallback to first available, auto-captions original language match, clean exit code 0 when video has no subtitles, retry on transient HTTP 429 errors, retry exhaustion exit 1, and missing `.srt` file error handling.
  - **Group 5: Live Integration Downloads (2 tests):** Validated live downloads for Polish (`8t914NVon6s`) and English (`mP8topQl1l8`) videos.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Full regression safety and branch coverage established.
  2. `## Business Rules`: Validated against SSOT in `docs/modules/yt-sub.md` and `docs/requirements.md`.
  3. `## Acceptance Criteria (Gherkin Format)`: All 6 scenarios verified across 24 tests.
  4. `## Definition of Done (DoD)`: 100% of checklist items verified and passing (24 passed, 0 failed).
