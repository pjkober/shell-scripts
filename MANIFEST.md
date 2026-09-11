# Project Structure Map

This file is a living index. Update it as new directories and files are added to the project.

├── [docs/](docs/)                       # Single Source of Truth (SSOT) requirements and architecture
│   ├── [docs/epics/](docs/epics/)       # High-level business epics
│   ├── [docs/features/](docs/features/) # Functional feature specifications
│   ├── [docs/modules/](docs/modules/)   # Per-script technical specifications
│   ├── [docs/requirements.md](docs/requirements.md) # System requirements and engineering standards
│   ├── [docs/tasks/](docs/tasks/)       # Concrete implementation tasks
│   └── [docs/user-stories/](docs/user-stories/) # User stories and acceptance criteria
├── [knowledge/](knowledge/)             # Domain knowledge, concept definitions, and architecture principles
├── [scripts/](scripts/)                 # Executable standalone shell scripts
│   └── [scripts/yt-sub.sh](scripts/yt-sub.sh) # YouTube metadata and subtitle extraction utility
├── [templates/](templates/)             # Standardized blueprints for epics, features, stories, tasks
├── [tests/](tests/)                     # Automated Bash test suites
├── [tmp/](tmp/)                         # Transient scratch directory for runtime artifacts (git-ignored)
├── [.gitignore](.gitignore)               # Git ignore patterns for OS and temporary artifacts
├── [AGENTS.md](AGENTS.md)               # AI agent rules, constraints, and conventions
├── [MANIFEST.md](MANIFEST.md)           # Living project structure map and index
└── [README.md](README.md)               # Project documentation and script descriptions
