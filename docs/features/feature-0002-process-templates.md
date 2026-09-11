---
id: feature-0002
title: "Shell Script Process Templates"
type: feature
status: completed
priority: high
parent_epic: epic-0002
dependencies: []
---

# Feature-0002: Shell Script Process Templates

## Parent Epic
- [[epic-0002 — Engineering Governance]]

## Purpose & Description
Provide standardized blueprints in `templates/` tailored for shell scripting and CLI test suites.

## User Value
Developers and AI agents scaffold Epics, Features, User Stories, and Tasks with criteria relevant to CLI scripts.

## Business Rules
- **BR-01:** Templates must not contain desktop application or GUI framework references.
- **BR-02:** Definition of Done must require Bash test runners and argument validation.

## User Stories
- [[user-story-0003 — Tailor Process Templates for Shell Scripts]]

## Acceptance Criteria
- [x] `templates/user-story.md` stripped of PyWebView and GUI i18n artifacts.
- [x] `templates/feature.md` adapted for shell script testing notes.
- [x] `templates/epic.md` adapted for CLI test suites.

---

## Implementation Notes
- **Tests:**
  - **Template Audit:** Verified absence of PyWebView, BDLC, and desktop references.
- **Verification Walkthrough:**
  1. `## Purpose & Description`: Tailored templates for shell scripts.
  2. `## User Value`: Frictionless scaffolding.
  3. `## Business Rules`: Validated BR-01, BR-02.
  4. `## Acceptance Criteria`: 100% verified.
