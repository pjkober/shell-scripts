---
id: feature-0001
title: "Feature Title"
type: feature
status: planned       # draft | planned | in_progress | completed | cancelled
priority: medium      # low | medium | high | critical
parent_epic: epic-0001
dependencies: []
---

# Feature Title

## Parent Epic
- [[epic-0001 — Epic Name]]

## Purpose & Description
<!-- AI AGENT INSTRUCTION: Strictly enforce SOLID (Single Responsibility, OCP, ISP) and KISS principles (see knowledge/solid.md and knowledge/kiss.md). Each Feature must represent exactly ONE atomic capability (no compound scopes, no mixing of separate subsystems; avoid "AND" / "and" in titles unless part of an indivisible domain term). -->
Clear description of what functional capability the product should provide (focused on a single responsibility).

## User Value
How this capability directly benefits the end user or workflow.

## Business Rules
- **BR-01:** Rule definition and constraint.
- **BR-02:** Rule definition and constraint.

## User Stories
- [[user-story-0001 — User Story Name]]
- [[user-story-0002 — User Story Name]]

## Acceptance Criteria
High-level criteria required for the entire feature to be considered complete:
- [ ] Criterion 1
- [ ] Criterion 2

<!-- Optional Sections: Omit entirely if empty or not applicable to conserve tokens -->
## Dependencies & Constraints
- Required modules, data contracts, or external APIs.

---

## Implementation Notes
<!-- Mandatory section required to achieve 'completed' status. Document tests covering feature capabilities, verification walkthrough, and cross-story integrations -->
- **Tests:**
  - **Unit / Function Tests:** `tests/test_<name>.sh` — Description of unit tests verifying discrete helper functions or pipelines.
  - **CLI / Integration Tests:** `tests/test_<name>.sh` — Description of integration tests covering complete script execution and exit codes.
  - **Edge Case / System Tests:** `tests/test_<name>.sh` — Description of end-to-end tests under constrained environments (e.g. missing tools, offline mode).
- **Verification Walkthrough:** Summary of automated test results specifically and exclusively for the test suites covering THIS Feature (e.g. `tests/test_<name>.sh passed`). Must explicitly confirm that tests comprehensively verify 100% of requirements across:
  1. `## Purpose & Description` — Delivers the specified functional capability and architecture.
  2. `## User Value` — Confirms direct benefit to end user workflows.
  3. `## Business Rules` — Validates enforcement of all defined business rules (BR-01, BR-02, etc.).
  4. `## Acceptance Criteria` — Verifies 100% of all acceptance criteria checklist items and scenario requirements.
- **Key Decision / Finding (Optional):** Brief description of what was added or refined beyond the initial specification.
