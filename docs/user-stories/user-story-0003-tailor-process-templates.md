---
id: user-story-0003
title: "Tailor Process Templates for Shell Scripts"
type: user-story
change_type: improvement
status: done
priority: high
parent_feature: feature-0002
dependencies: []
---

# User Story: Tailor Process Templates for Shell Scripts

## Parent Feature
- [[feature-0002 — Shell Script Process Templates]]

## User Story Statement
- **As a** developer creating automation tasks
- **I want** process templates in `templates/` to reflect CLI and Bash standards
- **so that** generated epics, features, user stories, and tasks are focused on shell deliverables rather than desktop GUI apps

## Business Rules
- **BR-01:** Templates must not mention PyWebView or GUI i18n catalogs.
- **BR-02:** Test sections must refer to Bash test scripts (`tests/test_<name>.sh`).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Cleaned Templates
- **Given** `templates/user-story.md`, `templates/feature.md`, and `templates/epic.md`
- **When** reviewing their content
- **Then** all test instructions and Definition of Done items target shell scripts.

## Definition of Done (DoD)
- [x] PyWebView and GUI references removed from `templates/user-story.md`.
- [x] `templates/feature.md` updated with shell test notes.
- [x] `templates/epic.md` updated with CLI test suites.

## Related Tasks
- [[task-003 — Tailor Process Templates for Shell Scripts]]

---

## Implementation Notes
- **Tests:**
  - Audited templates for external GUI terms.
- **Verification Walkthrough:**
  All templates verified clean of unrelated framework terms.
