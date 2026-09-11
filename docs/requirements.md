# System Requirements & Architecture Specification

Authoritative Single Source of Truth (SSOT) for requirements, architectural conventions, and engineering standards across the `shell-scripts` repository.

---

## 1. Scope & Objective

The repository contains modular, standalone shell scripts engineered for UNIX-like environments (macOS, Linux). Each script is designed to fulfill an atomic automation task with minimal coupling, robust input validation, and predictable exit behavior.

---

## 2. Directory Structure Conventions

| Directory | Purpose | Policy |
| :--- | :--- | :--- |
| `scripts/` | Executable shell scripts. | Scripts must have `chmod +x` set and POSIX/Bash shebangs. |
| `docs/` | Authoritative SSOT requirements, module specifications, and work breakdown tracking. | Subdirectories for `epics/`, `features/`, `user-stories/`, `tasks/`, and `modules/`. |
| `knowledge/` | Shared domain and design principles. | Houses foundational guides like [KISS](../knowledge/kiss.md) and [SOLID](../knowledge/solid.md). |
| `templates/` | Standardized templates for project artifacts. | Standardized blueprints for epics, features, user stories, and tasks. |
| `tests/` | Automated test suites. | Standalone Bash test scripts (`test_<script>.sh`). |
| `tmp/` | Transient scratch directory for temporary outputs and intermediate script artifacts. | Contents ignored by Git (`.gitignore`); directory tracked via `.gitkeep`. AI agent is pre-authorized for unattended cleanup. |


---

## 3. Script Engineering Standards

### 3.1. Shebang & Execution Mode
- All bash scripts must use `#!/usr/bin/env bash`.
- Strict execution options must be set at the top of the script:
  ```bash
  set -euo pipefail
  ```
  - `-e`: Exit immediately if any command exits with a non-zero status.
  - `-u`: Treat unset variables and parameters as errors.
  - `-o pipefail`: The return value of a pipeline is the status of the last command to exit with a non-zero status.

### 3.2. Script Header Block
Every script must begin with a standardized header comments block detailing:
1. Short name and one-line description.
2. High-level execution flow.
3. Usage syntax and required arguments.
4. Available CLI options and flags.
5. External dependencies and requirements.
6. Known caveats, environmental considerations, or rate limits.

### 3.3. Argument Parsing & CLI Ergonomics
- CLI flags must be parsed using `getopts` or standard POSIX case matching.
- A `usage()` function must display clear syntax to stderr and exit with code `1` when arguments are invalid or missing.
- Informative status and error messages must be sent to stderr (`>&2`).

### 3.4. Code Safety & Robustness
- All variable expansions must be quoted (e.g. `"${target_file}"`, `"$@"`).
- Temporary files must be created via `mktemp` and cleaned up with a `trap '...' EXIT INT TERM` handler.

---

## 4. Testing & Verification

Automated testing is performed via standalone Bash test scripts located in `tests/`:
- Test scripts must be named `tests/test_<script_name>.sh`.
- Tests must verify command line syntax, flag handling, expected exit codes, and output artifacts.
- Tests should mock or simulate network/external calls where practical to allow isolated, reproducible runs.

---

## 5. Version Control & Commit Workflow

Repository changes are tracked using Git under the following conventions:
- **Default Branch:** `main`.
- **Commit Granularity:** Every completed task must conclude with its own separate Git commit.
- **One-By-One Execution Mode:** When the user explicitly requests `one-by-one` execution, an individual commit must be created immediately following each atomic change or step.
- **Commit Messages:** Follow Conventional Commits format (`feat:`, `fix:`, `chore:`, `docs:`, `test:`, `refactor:`) referencing the task or story ID where applicable.
- **Repository Hygiene:** All transient, editor, and OS-specific files (`.DS_Store`, swap files, test temp directories) must be excluded via `.gitignore`.

