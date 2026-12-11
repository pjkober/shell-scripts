---
id: user-story-0021
title: "Add GitHub-Friendly Script Index to README"
type: user-story
change_type: docs
status: done
priority: medium
parent_feature: feature-0003
dependencies:
  - user-story-0013
---

# User Story: Add GitHub-Friendly Script Index to README

## Parent Feature
- [[feature-0003 — Single Source of Truth Standards]]

## User Story Statement
- **As a** visitor browsing the repository on GitHub
- **I want** `README.md` to provide a concise, clickable index of available scripts (starting with `yt-sub.sh`) and clickable directory links
- **so that** I can discover `yt-sub.sh` and navigate directly to its source and module specification without duplicating SSOT usage details

## Business Rules
- Maintain Single Source of Truth (SSOT) per [AGENTS.md](../../AGENTS.md) and [docs/requirements.md](../requirements.md): `README.md` must not duplicate CLI flags, dependencies, or usage examples from `docs/modules/yt-sub.md`.
- All links in `README.md` must use valid relative repository paths compatible with GitHub rendering.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: GitHub Script Discovery
- **Given** a user viewing `README.md` on GitHub
- **When** reading the `## Available Scripts` section
- **Then** they see a 3-column table (`Script`, `Description`, `Documentation`) with a one-sentence summary of `yt-sub.sh` and clickable links to `scripts/yt-sub.sh` and `docs/modules/yt-sub.md`.

### Scenario 2: Clickable Directory Structure
- **Given** the `## Directory Structure` section in `README.md`
- **When** viewing directory entries on GitHub
- **Then** repository paths (`scripts/`, `docs/`, `docs/modules/`, `knowledge/`, `templates/`, `tests/`, `MANIFEST.md`) are clickable relative links.

## Definition of Done (DoD)
- [x] `## Available Scripts` 3-column table added to `README.md` before `## Documentation & Script Usage`.
- [x] `## Directory Structure` entries converted to clickable relative links.
- [x] No CLI flags or usage examples duplicated from `docs/modules/yt-sub.md`.
- [x] All relative links verified to exist on disk.
- [x] Task concluded with a dedicated Git commit.

## Related Tasks
- [[task-0021 — Add GitHub-Friendly Script Index to README]]

---

## Implementation Notes
- **Verification:**
  - Verified all 12 relative links in `README.md` resolve to existing files/directories on disk.
