---
id: user-story-0009
title: "Reuse Browser Session Cookies"
type: user-story
change_type: feature
status: done
priority: high
parent_feature: feature-0007
dependencies: []
---

# User Story: Reuse Browser Session Cookies

## Parent Feature
- [[feature-0007 — Rate Limit Mitigation]]

## User Story Statement
- **As a** script user encountering frequent rate limiting
- **I want** to pass my local browser cookies via a `-b <browser>` CLI flag
- **so that** my authenticated YouTube session is reused, preventing HTTP 429 errors

## Business Rules
- Browser session parameter handling defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#22-options--parameters).
- Rate-limiting avoidance and retry policy defined in [docs/modules/yt-sub.md](../modules/yt-sub.md#rate-limiting-http-429-strategy).

## Acceptance Criteria (Gherkin Format)
### Scenario 1: Reusing Browser Session
- **Given** browser option `-b chrome`
- **When** `yt-sub.sh` is invoked
- **Then** `yt-dlp` requests incorporate the browser cookies option per `docs/modules/yt-sub.md`.

## Definition of Done (DoD)
- [x] `-b` flag parsed via `getopts`.
- [x] Cookie options passed to all `yt-dlp` invocations.

## Related Tasks
- [[task-009 — Implement Browser Session Cookie Option]]

---

## Implementation Notes
- **Tests:**
  - Verified flag parsing in `tests/test_yt-sub.sh`.
- **Verification Walkthrough:**
  Confirmed `getopts` flag extraction and array expansion in `scripts/yt-sub.sh` against `docs/modules/yt-sub.md`.
