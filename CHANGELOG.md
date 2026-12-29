# Changelog

All notable changes to the Master Guide to Cybersecurity project.

## [1.10.0] - 2026-12-29

### Added
- `make ci` target replicating the remaining CI steps (bash/Python rebuilds + coverage, coverage gate, artifact/placeholder checks) and rebuilding `compiled/`; listed in `make help`
- Build-freshness monitoring in `loop/health-check.sh`: `compiled/build.log` older than `BUILD_MAX_AGE_MINUTES` (default 30 minutes) is degraded and `--strict` exits 1; new `file_age_minutes`/`is_stale` helpers in `loop/lib.sh` with JSON fields (`build_age_minutes`, `build_fresh`, `build_max_age_minutes`)
- File-age/staleness unit tests (old flagged, fresh not, missing treated stale) — bash logic suite now 32 assertions

### Verified
- New staleness tests pass (5/5); `make check` green: 21 smoke, 20 unit/integration, 32 bash, 64 coverage, ruff clean, ShellCheck clean
- `health-check.sh --strict` exits 0 and emits `build_age_minutes`/`build_fresh` in JSON

## [1.9.0] - 2026-12-29

### Added
- Hermetic gatherer integration tests (`tests/test_gather_integration.py`) with a fake FreeLLMAPI: bold-title and `**Title:**` lists are accepted, thin output writes a placeholder when no file exists, and thin output keeps an existing valid file; covers the format-drift regression end to end
- `GATHER_MAX_RETRIES` / `GATHER_RETRY_DELAY` overrides in `gather-books.sh` (defaults 5 / 5s unchanged) for fast, controllable retries
- `make lint-py` (ruff `E9,F` on `src`/`tests`) wired into `make check`, and CI now installs/runs ruff before the aggregate check

### Verified
- New integration suite: 4/4 pass (hermetic, no network)
- `make check` green: 27 bash assertions, 64 coverage assertions, 20 unit/integration tests, 21 smoke assertions, ruff clean, ShellCheck clean

## [1.8.1] - 2026-12-29

### Fixed
- Accept bold-titled source lists from FreeLLMAPI format drift: `content_entry_count` in `loop/lib.sh` counts `**Title:**` markers and falls back to top-level bold-titled bullets when markers are sparse, so gather accepts responses that use `*   **Title**` with nested metadata bullets instead of rejecting them after 5 retries and keeping stale sources
- Refactor `file_title_count` to share the same counting logic (parity with `src/compile.py::file_title_count`)

### Added
- Regression tests for the bold-title format (bash logic suite 27 assertions; Python suite 16 tests)

### Verified
- Fake-API gather with bold-title responses succeeds: 10 sources saved atomically, mode 644, no temp leftovers or placeholders
- `make parity` and the canonical bash compile on a temp copy with an alt-format network-security file: coverage 180 entries, network-security 10, no thin domains, 64/64 coverage assertions
- `make check` green: 27 bash assertions, 64 coverage assertions, 16 unit tests, 21 smoke assertions, ShellCheck clean

## [1.8.0] - 2026-12-29

### Added
- Pin the gateway base URL/default to port 3003 (the app's active/configured port) across loop scripts, `loop/freellmapi.env`, README, and architecture docs
- `ensure-api.sh` port-drift adaptation: when the configured base is down but the alternate (3002/3003) is up, it updates `loop/freellmapi.env` and exits 0; during restart it accepts either port and persists the working base. Explicit `--base` bypasses adaptation for isolated tests
- `loop-runner.sh` re-sources the env after `ensure-api` so the loop uses the adapted base

### Verified
- FreeLLMAPI confirmed listening on 3003; `ensure-api --check` exits 0
- Alternate-port fallback tested in a temp copy (env 3002 → detected 3003 → env updated, exit 0)
- `make check` green: 22 bash assertions, 64 coverage assertions, 14 unit tests, 21 smoke assertions, ShellCheck clean

## [1.7.0] - 2026-12-29

### Added
- Atomic source writes: `gather-books.sh` writes to a temp file and `mv`s it into place via a new `atomic_write` helper in `lib.sh`, so readers never see partial source lists
- `atomic_write` tests for create/overwrite/no-temp-leftovers (bash logic suite now 22 assertions)
- Coverage-summary assertion for `compiled/review-log.md` (coverage suite now 64 assertions)
- `docs/loop-architecture.md` accuracy pass: 3002 API endpoint, 5 retries, bash-canonical compile with Python parity, report/rewrite review behavior, git commit/push flags, health/CI, and actual config files

### Verified
- Fake-API integration test: successful gather writes 10 sources atomically (no temp leftovers, mode 644); failed gathers keep existing valid sources with no placeholder or temp leftovers
- `make check` green: 22 bash assertions, 64 coverage assertions, 14 unit tests, 21 smoke assertions, ShellCheck clean

## [1.6.0] - 2026-12-29

### Added
- `src/compile.py` parity with the bash compiler: 3 x 2,500-char review windows plus per-domain 1,200-char reviews (25s timeout, one retry with 3s backoff), and `compiled/coverage.md` generation
- `health-check.sh --strict` exit codes, review-log completeness counters, and explicit degraded reasons (coverage report missing/stale, compiled guide missing)
- CI hardening: aggregate `make check`, Python compile parity step, `compile-master.sh --check` coverage gate, and failure-placeholder checks on compiled artifacts
- `tests/test_coverage.sh` coverage of per-domain review completeness (>=18), index/build artifacts, no failure placeholders, and coverage.md domain rows (63 assertions total)
- `make parity` target for Python compilation plus coverage verification

### Verified
- Python `--review` end-to-end in an isolated copy: 3 windows, 18/18 domains, 0 unavailable, 63/63 coverage assertions
- `make check` green: 14 unit tests, 19 bash assertions, 21 smoke assertions, ShellCheck clean, 63 coverage assertions

## [1.5.0] - 2026-12-29

### Added
- Per-domain review passes in `compile-master.sh --review`: each of the 18 domains gets a short excerpt (up to 1,200 chars), a bounded 25s call, and one retry with 3s backoff for transient rate limits
- `compiled/review-log.md` now includes both the 3 sampled windows and a `## Per-Domain Reviews` section (18 entries)
- `llm_chat` accepts an optional per-call timeout so per-domain calls stay bounded

### Verified
- A full review pass completes in ~52s with 3 windows and 18/18 domain reviews, 0 unavailable

## [1.4.0] - 2026-12-29

### Added
- `ensure-api.sh --skip-kill` and `--no-xvfb` flags for isolated/testing use
- `tests/test_bash_logic.sh` restart-path test using a fake HTTP app on a dynamic port (no real API or Xvfb required), validating that `ensure-api` starts a process and waits for readiness
- Bash logic suite now has 19 assertions

### Fixed
- Test fixture now includes a Python shebang so the fake app executes correctly under `--no-xvfb`

## [1.3.0] - 2026-12-29

### Verified
- `ensure-api.sh` restart path tested end-to-end: gateway stopped → helper restarted the AppImage under Xvfb → reachable within ~4s → `health-check.sh` HEALTHY

### Fixed
- `ensure-api.sh` now uses a bracketed `pkill` pattern (`freellmapi[-]desktop`) so it cannot match/kill a caller whose command line contains the process name

## [1.2.0] - 2026-12-29

### Added
- `loop/ensure-api.sh` — checks FreeLLMAPI and, when down, restarts the desktop app under Xvfb (`xvfb-run -a`, `--disable-gpu --no-sandbox`) with `nohup setsid`, then waits for readiness; supports `--check`, `--timeout`, `--base`, `--app`, `--log`
- `loop-runner.sh` calls `ensure-api.sh` at the start of every iteration (`API_RESTART_TIMEOUT`, default 60s) before the retry wait
- Makefile `api-check` target (read-only) and help entry
- `tests/test_bash_logic.sh` asserts `ensure-api.sh --check` exits 1 for a dead port
- README "FreeLLMAPI availability" section documenting the watchdog/restart behavior

### Fixed
- ShellCheck SC1091 in `ensure-api.sh` for the relative env-file source

## [1.1.0] - 2026-12-29

### Added
- `loop/compile-master.sh --check` mode: recompiles and exits nonzero if any domain has fewer than 5 validated entries
- `is_thin_count()` and `file_title_count()` in `loop/lib.sh`; compile-master now sources the shared lib instead of duplicating logic
- Makefile `coverage-check` target; README "Testing and CI" section
- CI now recompiles before running coverage assertions (catches stale committed reports)

### Fixed
- `compile-master.sh` was calling coverage helpers without sourcing `lib.sh`; this has been corrected (previously it could silently treat undefined functions as non-thin)
- Inverted `is_thin_count` assertions in `tests/test_bash_logic.sh`
- Verified the negative path: truncating a domain makes `--check` exit 1 with a clear `CHECK FAILED` message

## [1.0.0] - 2026-12-29

### Added
- `loop/lib.sh` with shared gathering helpers (`content_title_count`, `content_is_usable`, `file_title_count`, `existing_is_valid`, `write_gather_placeholder`)
- `tests/test_bash_logic.sh` — 14 unit tests for the bash helpers (no API required)
- Makefile `test-bash` target; `check` now includes bash logic tests; CI runs them

### Changed
- `loop/gather-books.sh` refactored to source `loop/lib.sh` and use the shared validators/placeholder writer (behavior preserved: 5 retries, >=5-title validation, non-destructive keep-existing)

## [0.9.0] - 2026-12-29

### Added
- `tests/test_python_logic.py` — unit tests for gather/compile helpers (`is_usable`, `existing_is_valid`, `rewrite_accepted`)
- Refactored `src/gather.py` to use `existing_is_valid()` and `src/compile.py` to use `rewrite_accepted()`, making the logic testable without API calls
- Makefile `test-logic` target; CI now runs Python unit tests and Ruff (E9/F: errors/undefined names)

### Changed
- `make check` now includes Python logic tests

## [0.8.0] - 2026-12-29

### Added
- `compiled/coverage.md` and per-domain coverage validation in `compile-master.sh` (flags domains with <5 entries, falls back to bold-title counting for formats like cryptography)
- `tests/test_coverage.sh` (57 assertions) covering source content, absence of failure placeholders, compiled sections, coverage report, and review windows
- Hardened CI: strict ShellCheck (no `|| true`), Python syntax checks, smoke + coverage tests, and compiled-artifact checks
- `loop/health-check.sh` now reports total entries and thin/missing domains, and marks the project DEGRADED when coverage is incomplete
- Makefile `coverage` and `check` targets; `clean` removes coverage/review artifacts

### Fixed
- ShellCheck findings in `tests/test_scripts.sh` (SC2015/SC2012) so `make shellcheck` and CI pass strictly
- Fixed a malformed `coverage_rows` assignment in the new coverage block

## [0.7.0] - 2026-12-29

### Added
- Multi-window review: large guides are reviewed in 3 sampled windows (beginning/middle/end, 2,500 chars each) so reports cover the whole document without oversized prompts
- `loop-runner.sh` now `git pull --rebase` before committing and skips commits when the only change is `compiled/build.log`

### Fixed
- Removed an accidental trailing quote in the `llm_chat` helper that broke `compile-master.sh` syntax
- Replaced the unused `mode` variable flagged by ShellCheck

## [0.6.0] - 2026-12-29

### Added
- Python implementations (`src/gather.py`, `src/compile.py`) with parity to the bash loop: 5 retries, source-list validation, non-destructive placeholders, size-aware review, `compiled/review-log.md`, and `REVIEW_TIMEOUT`
- Makefile targets: `py-check`, `test`, and `shellcheck`; `clean` now removes `compiled/review-log.md`
- Robust handling of `RemoteDisconnected`/connection errors in Python chat clients
- Default FreeLLMAPI base URL corrected to the working `127.0.0.1:3002/v1`; smoke tests now cover Python syntax and loop constants

### Fixed
- `gather.py` crashed on `RemoteDisconnected` instead of retrying; now catches `http.client.HTTPException` and connection/timeout errors
- Python compiler previously rewrote the full guide unconditionally and could clobber valid output; now uses the same report/validate-and-keep logic as the bash script

## [0.5.0] - 2026-12-29

### Added
- `compiled/review-log.md` — structured FreeLLMAPI review report (size-aware report mode)
- Loop hardening: 5 gather retries, source-list validation, non-destructive failure placeholders
- `loop-runner.sh` commits with `--no-gpg-sign --no-verify` for headless environments

### Fixed
- Review pass previously failed on large prompts (OVH 1000-char limit / pinned model); now uses `auto` routing with an 8,000-char excerpt
- Full-guide rewrites are rejected when too short or missing `##` sections, preserving valid content
- Failed gathers no longer clobber previously valid domain sources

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
