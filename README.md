# Shell Scripts

Standalone, production-grade shell scripts designed to perform specific, self-contained automation tasks.

## Directories

* `scripts/` — Executable shell scripts that perform specific tasks.
* `docs/` — Single Source of Truth (SSOT) architecture, requirements, and module specifications.
* `knowledge/` — Core architectural guidelines and software design principles ([KISS](knowledge/kiss.md), [SOLID](knowledge/solid.md)).
* `templates/` — Blueprints for Epics, Features, User Stories, and Tasks.
* `tests/` — Automated Bash test suites used to verify script correctness and error handling.

## Script Inventory

| Script | Purpose | Dependencies | Documentation |
| :--- | :--- | :--- | :--- |
| [`scripts/yt-sub.sh`](scripts/yt-sub.sh) | Downloads JSON metadata and prioritized SRT subtitles for YouTube videos. | `bash`, `yt-dlp`, `jq` | [docs/modules/yt-sub.md](docs/modules/yt-sub.md) |

### Using `scripts/yt-sub.sh`

```bash
# Basic usage
./scripts/yt-sub.sh "https://www.youtube.com/watch?v=Ym1-di03qvo" [output_dir]

# Reusing browser cookies to avoid HTTP 429 rate limits
./scripts/yt-sub.sh -b chrome "https://www.youtube.com/watch?v=Ym1-di03qvo"
```

## Script Engineering Standards

Every script in `scripts/` must strictly comply with the following standards:
1. **Header Block:** Include a descriptive header containing purpose, usage examples, available options, and external tool dependencies.
2. **Error Safety:** Execute with strict error flags (`set -euo pipefail`).
3. **Quoting:** Quote all variable expansions to prevent globbing and word splitting.
4. **Single Responsibility:** Perform one well-defined task with appropriate exit codes (0 for success, non-zero for failures).

## Testing

Automated testing is organized in `tests/` using standalone Bash test scripts (`tests/test_<script_name>.sh`):
```bash
# Run tests for a specific script
./tests/test_yt-sub.sh
```