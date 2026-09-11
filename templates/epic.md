---
id: epic-0001
title: "Epic Title"
type: epic
status: planned       # draft | planned | in_progress | completed | cancelled
priority: medium      # low | medium | high | critical
owner: pjk
created: 2026-08-18
updated: 2026-08-18
dependencies: []
---

# Epic Title

## Purpose & Summary
<!-- AI AGENT INSTRUCTION: Enforce SOLID (Single Responsibility, Interface Segregation) and KISS principles (see knowledge/solid.md and knowledge/kiss.md). An Epic represents ONE cohesive high-level outcome. Do NOT combine unrelated business domains under compound titles (avoid "AND" conjunctions mixing separate systems). -->
Brief description of the major business outcome or high-level capability.

## Business Goal & Value
Explain why this outcome is important, the strategic value, or the problem being solved.

## Scope
### In Scope
- Core capability 1
- Core capability 2

### Out of Scope
- Excluded item 1

## Features
- [[feature-0001 — Feature Name]]
- [[feature-0002 — Feature Name]]

## Success Criteria & Definition of Done
Measurable business and system criteria confirming the epic has met its intended goal.

<!-- Optional Sections: Omit entirely if empty or not applicable to conserve tokens -->
## Dependencies & Constraints
External systems, architectural constraints, or prerequisite epics.

---

## Implementation Notes
<!-- Mandatory section required to achieve 'completed' status. Document tests covering epic business goals, verification walkthrough, and strategic outcomes -->
- **Tests:**
  - **Script Test Suites:** `tests/test_<name>.sh` — Description of test suites across the scripts in this epic scope.
  - **End-to-End System Tests:** `tests/test_<name>.sh` — Description of integration tests validating end-to-end tool chains and external commands.
- **Verification Walkthrough:** Summary of automated test results specifically and exclusively for the test suites covering THIS Epic (e.g. `tests/test_*.sh passed`). Must explicitly confirm that tests comprehensively verify 100% of requirements across:
  1. `## Purpose & Summary` — Delivers intended high-level business outcome and core capabilities.
  2. `## Business Goal & Value` — Solves stated user problems and fulfills strategic value.
  3. `### In Scope` — Validates all defined functional capabilities and scope boundaries.
  4. `## Success Criteria & Definition of Done` — Meets all measurable business and system criteria.
- **Key Decision / Finding (Optional):** Brief description of what was added or refined beyond the initial specification.
