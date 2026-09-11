---
id: user-story-0017
title: "Fix Completion Output Trailing Newline Formatting"
type: user-story
change_type: fix
status: done
priority: low
parent_feature: feature-0006
dependencies: []
---

# User Story: Fix Completion Output Trailing Newline Formatting

## Parent Feature
- [[feature-0006 — Subtitle Track Download]]

## User Story Statement
- **As a** CLI user running `yt-sub.sh`
- **I want** the script's completion message to output an empty line instead of the literal text `/n`
- **so that** terminal output formatting is clean, readable, and free of typos

## Business Rules
- CLI output ergonomics and messaging defined in [docs/requirements.md](../requirements.md#33-argument-parsing--cli-ergonomics).
- Informative status messages should terminate with clean spacing.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Clean Completion Output
- **Given** a successful execution of `yt-sub.sh`
- **When** the script outputs the final completion message
- **Then** it prints `==> Done: <json> + <srt>` followed by an empty line, without printing literal `/n`.

## Definition of Done (DoD)
- [x] Literal `/n` removed from completion echo in `scripts/yt-sub.sh`.
- [x] Blank line output cleanly after completion message.
- [x] Script syntax validated with `bash -n`.
- [x] Existing test suite passing.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0017 — Fix Completion Output Trailing Newline Formatting]]

---

## Implementation Notes
- **Tests:**
  - `bash -n scripts/yt-sub.sh`: Syntax validation passed.
  - `tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Output cleanly terminates with a blank line.
  2. `## Business Rules`: Confirmed CLI output messaging standards.
  3. `## Acceptance Criteria (Gherkin Format)`: Verified Scenario 1.
  4. `## Definition of Done (DoD)`: 100% of checklist items satisfied.
- **Key Decision / Finding:** Replaced literal `/n` typo with explicit `echo ""` newline call.
