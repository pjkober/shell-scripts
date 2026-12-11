---
id: task-0021
status: done
priority: medium
type: task
category: docs
parent_story: user-story-0021
owner: pjk
created: 2026-12-11
updated: 2026-12-11
dependencies: []
---

# Task-0021: Add GitHub-Friendly Script Index to README

## Description
Add a concise, SSOT-compliant `## Available Scripts` 3-column index table (`Script` | `Description` | `Documentation`) for `yt-sub.sh` and convert `## Directory Structure` entries into clickable GitHub relative links in `README.md`.

**Justification & Goal:** Improve GitHub discoverability for `yt-sub.sh` while preserving the SSOT boundary established in `user-story-0013`.

## Acceptance Criteria
- [x] Add `## Available Scripts` table with `yt-sub.sh` before `## Documentation & Script Usage` in `README.md`.
- [x] Convert `## Directory Structure` paths to clickable relative Markdown links.
- [x] Verify all referenced relative paths exist.
- [x] Update user story and task status and conclude with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Updated [README.md](../../README.md) with clickable directory links and the `## Available Scripts` table indexing `yt-sub.sh`.
- **Test Results:**
  - Verified all relative Markdown links in `README.md` resolve to existing files/directories.
