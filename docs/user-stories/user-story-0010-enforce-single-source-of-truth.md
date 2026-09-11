---
id: user-story-0010
title: "Enforce Single Source of Truth"
type: user-story
change_type: refactor
status: done
priority: high
parent_feature: feature-0003
dependencies: []
---

# User Story: Enforce Single Source of Truth

## Parent Feature
- [[feature-0003 — Single Source of Truth Standards]]

## User Story Statement
- **As a** repository architect
- **I want** all features and user stories to reference authoritative SSOT documents via relative links instead of duplicating business rules
- **so that** domain knowledge is maintained in exactly one place and does not diverge

## Business Rules
- Reference authoritative SSOT requirements in [docs/requirements.md](../requirements.md) and module specifications in [docs/modules/yt-sub.md](../modules/yt-sub.md).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: No Duplicated Business Rules
- **Given** features and user stories in `docs/`
- **When** reviewing their `## Business Rules` sections
- **Then** they reference `docs/requirements.md` or `docs/modules/yt-sub.md` via relative links instead of repeating verbatim rules.

### Scenario 2: Clear Epic Boundaries
- **Given** `epic-0002` and `epic-0003`
- **When** reviewing child features and stories
- **Then** `epic-0002` contains only repository governance and `epic-0003` contains all script-specific features, specifications, and test suites.

## Definition of Done (DoD)
- [x] Epics and features organized with clean boundaries.
- [x] Duplicated business rules replaced by relative links to SSOT.
- [x] `MANIFEST.md` verified and updated.

## Related Tasks
- [[task-0010 — Enforce Single Source of Truth across Documentation]]

---

## Implementation Notes
- **Tests:**
  - Audited relative links across all files in `docs/`.
  - Automated tests `./tests/test_yt-sub.sh` passing: 3 passed, 0 failed.
- **Verification Walkthrough:**
  1. `## User Story Statement`: Enforced SSOT without divergence.
  2. `## Business Rules`: Validated SSOT referencing policy.
  3. `## Acceptance Criteria (Gherkin Format)`: 100% verified.
  4. `## Definition of Done (DoD)`: All checklist items met.
- **Key Decision / Finding:** Eliminated rule duplication in favor of relative links pointing directly to `docs/modules/yt-sub.md` and `docs/requirements.md`.
