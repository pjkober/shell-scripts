---
id: feature-0007
title: "Rate Limit Mitigation"
type: feature
status: completed
priority: high
parent_epic: epic-0003
dependencies: []
---

# Feature-0007: Rate Limit Mitigation

## Parent Epic
- [[epic-0003 — YouTube Subtitle Downloader]]

## Purpose & Description
Mitigate YouTube HTTP 429 (Too Many Requests) rate limit errors through browser cookie reuse and exponential backoff retry policies.

## User Value
Ensures high extraction success rates even when YouTube applies strict throttling to automatic caption queries.

## Business Rules
- Browser session parameter handling defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#22-options--parameters).
- Rate-limiting avoidance and retry policy defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#rate-limiting-http-429-strategy).

## User Stories
- [[user-story-0009 — Reuse Browser Session Cookies]]

## Acceptance Criteria
- [x] Supports `-b <browser>` flag.
- [x] Implements backoff retry loops for transient 429 errors.

---

## Implementation Notes
- **Tests:**
  - **Unit / Function Tests:** `tests/test_yt-sub.sh` tests flag `-b` parsing and rejects unknown flags.
- **Verification Walkthrough:**
  1. `## Purpose & Description`: Verified cookie extraction and retry loop in `scripts/yt-sub.sh`.
  2. `## User Value`: Robust handling of YouTube throttling.
  3. `## Business Rules`: Verified against SSOT in `docs/modules/yt-sub.md`.
  4. `## Acceptance Criteria`: 100% verified.
