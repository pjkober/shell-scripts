---
id: user-story-0002
title: "Maintain Project Manifest"
type: user-story
change_type: feature
status: done
priority: high
parent_feature: feature-0001
dependencies: []
---

# User Story: Maintain Project Manifest

## Parent Feature
- [[feature-0001 — Repository Directory Layout]]

## User Story Statement
- **As a** repository maintainer
- **I want** a living `MANIFEST.md` file tracking the directory tree
- **so that** agents and human contributors have an immediate, accurate structural map of the project

## Business Rules
- **BR-01:** `MANIFEST.md` must index all top-level directories and key files.
- **BR-02:** `AGENTS.md` must enforce updating `MANIFEST.md` on structure modifications.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Manifest Completeness
- **Given** project directories `docs/`, `knowledge/`, `scripts/`, `templates/`, `tests/`
- **When** `MANIFEST.md` is inspected
- **Then** all directories and primary files are accurately listed.

## Definition of Done (DoD)
- [x] `MANIFEST.md` created and populated.
- [x] `AGENTS.md` updated with `MANIFEST.md Update` rule.

## Related Tasks
- [[task-002 — Maintain Living Project Manifest Index]]

---

## Implementation Notes
- **Tests:**
  - Audited `MANIFEST.md` entries against filesystem tree.
- **Verification Walkthrough:**
  Confirmed every file and folder in `MANIFEST.md` exists.
