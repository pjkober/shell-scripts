---
id: task-002
status: done
priority: high
type: task
category: chore
parent_story: user-story-0002
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-002: Maintain Living Project Manifest Index

## Description
Generate `MANIFEST.md` representing the repository directory tree and add the `MANIFEST.md Update` rule to `AGENTS.md`.

**Justification & Goal:** Provide quick structural navigation for agents and developers.

## Acceptance Criteria
- [x] `MANIFEST.md` lists all project directories and key files.
- [x] `AGENTS.md` contains `MANIFEST.md Update` rule.

## Verification
- **Changes Made:** Created `MANIFEST.md` and added update rule to `AGENTS.md`.
- **Test Results:** Manifest matches `find .` tree.
- **Decisions/Notes:** Ensured all relative links work properly.
