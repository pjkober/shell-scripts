---
id: user-story-0015
title: "Transient Scratch Directory"
type: user-story
change_type: feature
status: done
priority: medium
parent_feature: feature-0001
dependencies: []
---

# User Story: Transient Scratch Directory

## Parent Feature
- [[feature-0001 — Repository Directory Layout]]

## User Story Statement
- **As a** script developer and automation user
- **I want** a designated `tmp/` directory for temporary script outputs and runtime files that is ignored by Git
- **so that** intermediate and disposable artifacts do not clutter the working tree or get accidentally committed to version control

## Business Rules
- Comply with directory structure policies in [docs/requirements.md](../requirements.md#2-directory-structure-conventions).
- Contents of `tmp/` must be excluded from Git version control via `.gitignore`, preserving only `.gitkeep` so the directory structure is maintained.

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Directory Availability
- **Given** the repository workspace
- **When** scripts or developers generate temporary files
- **Then** a dedicated `tmp/` directory exists and is available for transient operations.

### Scenario 2: Git Exclusion of Temporary Artifacts
- **Given** a newly created file inside `tmp/` (e.g. `tmp/test.json`)
- **When** `git status` is executed
- **Then** the file is ignored by Git and does not appear in untracked files.

## Definition of Done (DoD)
- [x] `tmp/` directory created with `.gitkeep`.
- [x] `.gitignore` configured to ignore all contents of `tmp/` while preserving `.gitkeep`.
- [x] `docs/requirements.md` and `MANIFEST.md` synchronized with the `tmp/` directory convention.
- [x] Verification tests confirm files in `tmp/` are ignored by Git.
- [x] Conclude task with a dedicated Git commit.

## Related Tasks
- [[task-0015 — Create Transient tmp Directory and Configure Git Exclusion]]

---

## Implementation Notes
- **Tests:**
  - Validated git exclusion by creating temporary files in `tmp/` and verifying `git status`.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Dedicated `tmp/` scratch directory established.
  2. `## Business Rules`: Validated against directory structure policy and git exclusion rules.
  3. `## Acceptance Criteria (Gherkin Format)`: Verified Scenarios 1 and 2.
  4. `## Definition of Done (DoD)`: 100% of checklist items satisfied.
- **Key Decision / Finding:** Tracked `tmp/.gitkeep` while ignoring `/tmp/*` to maintain clean repository checkouts across environments.
