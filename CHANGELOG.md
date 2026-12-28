# Changelog

All notable changes to the Master Guide to Cybersecurity project.

## [0.4.0] - 2026-12-28

### Added
- `.editorconfig` for consistent code formatting
- 18 category compilation files under `categories/`
- GitHub Actions CI workflow (`.github/workflows/ci.yml`)
- `CONTRIBUTING.md` and `SECURITY.md`
- Python scripts (`src/gather.py`, `src/compile.py`) as alternatives to bash
- `docs/loop-architecture.md` — loop architecture documentation
- `Makefile` with common tasks (gather, compile, review, loop, push, clean, status)
- API retry logic in `loop-runner.sh` (5 retries with 10s delays)
- ShellCheck directives in all loop scripts

### Fixed
- Backtick command substitution error in `compile-master.sh`
- `cd` without `|| exit` in `loop-runner.sh` and `start-opencode.sh`

## [0.3.0] - 2026-12-28

### Added
- Initial project scaffold with 18 cybersecurity domain categories
- FreeLLM API-powered loop scripts (gather, compile, runner)
- OpenWork workspace integration (`ws-master-guide-cybersecurity`)
- OpenCode session configuration
- Compiled master guide (initial version)
- README.md with project overview

## [0.1.0] - 2026-12-28

### Added
- GitHub repository created: `ZeroXSHDW/master-guide-to-cybersecurity`
- Initial commit with project structure
