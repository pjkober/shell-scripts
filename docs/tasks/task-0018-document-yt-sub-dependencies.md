---
id: task-0018
status: done
priority: medium
type: task
category: docs
parent_story: user-story-0018
owner: pjk
created: 2026-09-11
updated: 2026-09-11
dependencies: []
---

# Task-0018: Document yt-sub Dependencies

## Description
Update `docs/modules/yt-sub.md` Section 4 and `scripts/yt-sub.sh` header comments to document all required CLI tools and recommended Python packages (specifically `curl-cffi` for browser impersonation).

**Justification & Goal:** Ensure comprehensive dependency documentation to prevent runtime errors, throttling, or missing tool diagnostics.

## Acceptance Criteria
- [x] Document core CLI tools (`bash`, `yt-dlp`, `jq`) and Python dependencies (`curl-cffi`) in `docs/modules/yt-sub.md`.
- [x] Update `scripts/yt-sub.sh` header requirements commentary.
- [x] Validate bash syntax with `bash -n`.
- [x] Run test suite.
- [x] Conclude task with a dedicated Git commit.

## Verification
- **Changes Made:**
  - Expanded Section 4 in [docs/modules/yt-sub.md](../../docs/modules/yt-sub.md) with separate subsections for core CLI tools (`bash`, `yt-dlp`, `jq`) and recommended Python dependencies (`curl-cffi` with install command).
  - Updated requirements header in [scripts/yt-sub.sh](../../scripts/yt-sub.sh).
  - Linked [user-story-0018](../user-stories/user-story-0018-document-yt-sub-dependencies.md) under [feature-0008](../features/feature-0008-module-specification.md).
- **Test Results:**
  - `bash -n scripts/yt-sub.sh`: Passed with exit code 0.
  - `./tests/test_yt-sub.sh`: 5 passed, 0 failed.
- **Decisions/Notes:**
  - Emphasized `curl-cffi` role in TLS browser fingerprint impersonation to avoid rate limits and connection drops.
