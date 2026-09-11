---
id: epic-0001
title: "Project Scaffolding"
type: epic
status: completed
priority: high
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Epic-0001: Project Scaffolding

## Purpose & Summary
Establish a structured directory layout, living manifest index, and user documentation for standalone shell scripts.

## Business Goal & Value
Provide an organized repository structure where scripts, tests, and documentation are discoverable and indexed.

## Scope
### In Scope
- Canonical `scripts/` directory layout.
- Living `MANIFEST.md` index.
- Project overview in `README.md`.

### Out of Scope
- Process workflow governance rules.

## Features
- [[feature-0001 — Repository Directory Layout]]

## Success Criteria & Definition of Done
- Directory layout matches repository conventions without obsolete `bin/` paths.
- `MANIFEST.md` indexes all top-level directories and key files.

---

## Implementation Notes
- **Tests:**
  - **Script Test Suites:** Verified directory links in `README.md` and `MANIFEST.md`.
- **Verification Walkthrough:**
  1. `## Purpose & Summary`: Established clean scaffolding.
  2. `## Business Goal & Value`: Discoverable project tree.
  3. `### In Scope`: Validated `scripts/`, `MANIFEST.md`, and `README.md`.
  4. `## Success Criteria & Definition of Done`: Met all criteria.
- **Key Decision / Finding:** Scoped strictly to repository structural scaffolding.
