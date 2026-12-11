# Shell Scripts

A repository of modular, production-grade shell scripts designed for UNIX-like environments (macOS, Linux). Each script is engineered to perform a self-contained automation task with strict error handling, robust validation, and predictable exit behavior.

## Directory Structure

* [`scripts/`](scripts/) — Executable standalone shell scripts (`chmod +x`).
* [`docs/`](docs/) — Single Source of Truth (SSOT) architecture, system requirements, and module specifications.
  * [`docs/modules/`](docs/modules/) — Authoritative technical specifications and usage guides for individual scripts.
  * [`docs/requirements.md`](docs/requirements.md) — Authoritative repository engineering and version control standards.
* [`knowledge/`](knowledge/) — Core software design principles ([KISS](knowledge/kiss.md), [SOLID](knowledge/solid.md)).
* [`templates/`](templates/) — Standardized blueprints for Epics, Features, User Stories, and Tasks.
* [`tests/`](tests/) — Automated Bash test suites verifying CLI arguments, execution flows, and exit codes.
* [`MANIFEST.md`](MANIFEST.md) — Living project structure map indexing all repository files.

## Available Scripts

| Script | Description | Documentation |
| :--- | :--- | :--- |
| [`yt-sub.sh`](scripts/yt-sub.sh) | Downloads curated YouTube video JSON metadata and prioritized SRT subtitles while avoiding HTTP 429 rate limits. | [Module Spec](docs/modules/yt-sub.md) |

## Documentation & Script Usage

To adhere to the Single Source of Truth (SSOT) principle, usage instructions, options, and operational caveats are documented independently for each script:
* Refer to `docs/modules/<script-name>.md` for comprehensive technical specifications and usage details.
* Each script provides inline documentation and usage syntax via its help flag:
  ```bash
  ./scripts/<script-name>.sh -h
  ```

## Engineering Standards

All scripts in this repository strictly adhere to the engineering standards defined in [docs/requirements.md](docs/requirements.md):
1. **Error Safety:** Strict execution mode (`set -euo pipefail`).
2. **Robust Quoting:** All variable expansions quoted to eliminate word splitting and pathname expansion bugs.
3. **Header Documentation:** Standardized commentary detailing purpose, usage syntax, options, and dependencies.
4. **Exit Codes:** Deterministic exit status (0 for success, non-zero on error) with informative status messages directed to `stderr`.

## Testing

Automated verification is performed via isolated Bash test scripts:
```bash
# Execute test suite for a given script
./tests/test_<script-name>.sh
```