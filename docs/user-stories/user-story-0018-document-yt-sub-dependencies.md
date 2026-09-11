---
id: user-story-0018
title: "Document yt-sub Dependencies"
type: user-story
change_type: docs
status: done
priority: medium
parent_feature: feature-0008
dependencies: []
---

# User Story: Document yt-sub Dependencies

## Parent Feature
- [[feature-0008 — Module Specification Documentation]]

## User Story Statement
- **As a** developer and end user of `scripts/yt-sub.sh`
- **I want** the script header and module specification in `docs/modules/yt-sub.md` to list all required system and Python package dependencies
- **so that** I know exactly which packages must be installed (including `curl-cffi` for `yt-dlp` browser impersonation) to ensure flawless execution without rate limits or warnings

## Business Rules
- Maintain dependencies authoritatively documented in [docs/modules/yt-sub.md](../modules/yt-sub.md#4-dependencies).
- Script header must reflect dependencies specified in module documentation per [docs/requirements.md](../requirements.md#32-script-header-block).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Module Specification Dependency Completeness
- **Given** the module specification `docs/modules/yt-sub.md`
- **When** the Dependencies section is inspected
- **Then** it clearly enumerates required CLI tools (`bash`, `yt-dlp`, `jq`) and recommended Python packages (`curl-cffi`) with installation commands.

### Scenario 2: Script Header Commentary
- **Given** `scripts/yt-sub.sh`
- **When** reviewing the header comment block
- **Then** all required tools and recommended Python packages are clearly noted.

## Definition of Done (DoD)
- [x] `docs/modules/yt-sub.md` updated with system tools and Python packages.
- [x] `scripts/yt-sub.sh` header comments updated.
- [x] Script syntax validated with `bash -n`.
- [x] Test suite passing.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0018 — Document yt-sub Dependencies]]

---

## Implementation Notes
- **Tests:**
  - `bash -n scripts/yt-sub.sh`: Syntax check passed.
  - `tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Full dependency chain (system + Python) documented.
  2. `## Business Rules`: Validated SSOT consistency between `docs/modules/yt-sub.md` and `scripts/yt-sub.sh`.
  3. `## Acceptance Criteria (Gherkin Format)`: Verified Scenarios 1 and 2.
  4. `## Definition of Done (DoD)`: 100% of checklist items satisfied.
- **Key Decision / Finding:** Provided exact pip install command for `curl-cffi` directly in module documentation and script header.
