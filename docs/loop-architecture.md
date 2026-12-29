# Loop Architecture

## Overview

The Master Guide to Cybersecurity project uses an autonomous coding loop powered by FreeLLMAPI. The loop runs continuously, gathering cybersecurity book sources, compiling them into a master guide, reviewing with AI, and pushing to GitHub.

## Components

### FreeLLMAPI (127.0.0.1:3003)

FreeLLMAPI is a local LLM provider gateway that routes requests to various free LLM providers (Gemini, Qwen, GLM, GPT, etc.). It provides an OpenAI-compatible API at `http://127.0.0.1:3003/v1`.

### OpenWork

OpenWork orchestrates workspaces and engine roles. Each workspace is bound to a FreeLLMAPI engine (planner, architect, coder, reviewer, builder) and an OpenCode project directory.

### OpenCode

OpenCode is the AI coding agent interface. It runs sessions bound to FreeLLMAPI models and can execute coding tasks, file operations, and git commands.

## Loop Flow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   GATHER    │────▶│   COMPILE   │────▶│   REVIEW    │
│  (FreeLLM)  │     │ (Bash/Python)│     │  (FreeLLM)  │
└─────────────┘     └─────────────┘     └─────────────┘
       │                                       │
       │                                       ▼
       │                              ┌─────────────┐
       │                              │   COMMIT    │
       │                              │    (git)    │
       │                              └─────────────┘
       │                                       │
       │                                       ▼
       │                              ┌─────────────┐
│                              │    PUSH     │
│                              │   (git)     │
       │                              └─────────────┘
       │                                       │
       └───────────────────────────────────────┘
                    (sleep interval)
```

## Stages

### 1. Gather
- Queries FreeLLMAPI for publicly available cybersecurity book sources per domain
- 18 domains: network-security, application-security, cloud-security, cryptography, etc.
- Saves structured results to `books/<domain>/sources.md`
- Retries up to 5 times per domain (`MAX_RETRIES`) with 5s backoff (`GATHER_MAX_RETRIES` / `GATHER_RETRY_DELAY` override the defaults)
- Keeps existing valid sources on total failure instead of overwriting with a placeholder
- Writes each list atomically (temp file + `mv`) so readers never see partial content
- Accepts both `**Title:**` marker lists and top-level bold-titled lists (`*   **Title**` with nested metadata bullets) via `content_entry_count`, which mirrors `src/compile.py::file_title_count`

### 2. Compile
- Aggregates all domain sources from `books/*/sources.md`
- Generates `compiled/master-guide.md` (the massive compiled book)
- Generates `compiled/index.md` (master index)
- Generates `compiled/coverage.md` with per-domain counts and thin-domain warnings
- `loop/compile-master.sh` is canonical; `src/compile.py` mirrors it for parity

### 3. Review
- Runs in every loop iteration via `compile-master.sh --review`
- For guides >12,000 chars: 3 sampled 2,500-char windows plus per-domain 1,200-char reviews (25s timeout, one retry with 3s backoff), written to `compiled/review-log.md` under `## Per-Domain Reviews`
- For small guides: attempts a full rewrite but only accepts it if it contains `## ` sections and is at least half the original length
- Includes a coverage summary in the review log header

### 4. Commit
- Stages all changes with `git add -A`
- Creates a commit with iteration metadata when substantive changes exist (skips if only `compiled/build.log` changed)
- Commits with `--no-gpg-sign --no-verify` because SSH commit signing is disabled in this environment

### 5. Push
- Pushes to GitHub (`origin/main`) with `git push --no-verify origin main`
- Retries on failure on the next iteration

## Running the Loop

### Single Iteration
```bash
./loop/loop-runner.sh --once
```

### Continuous (5-minute interval)
```bash
./loop/loop-runner.sh --interval 300
```

### Background
```bash
nohup ./loop/loop-runner.sh --interval 300 > loop/loop-runner.log 2>&1 &
```

### Python Parity

`src/compile.py` mirrors `loop/compile-master.sh` (3 review windows, per-domain reviews, and `coverage.md`), but the bash loop remains canonical.
```bash
python3 src/gather.py          # Gather all domains
python3 src/compile.py --review # Compile with review
```

## Configuration

- `loop/freellmapi.env` — FreeLLMAPI credentials
- `opencode-session.json` — OpenCode session config

## Health Checks and CI

- `loop/health-check.sh` reports API, source, compiled, review-log, and git status; `--json` emits machine-readable output and `--strict` exits 1 when degraded. It also flags a stale `compiled/build.log` (older than `BUILD_MAX_AGE_MINUTES`, default 30 minutes) as degraded
- `make check` runs smoke, Python syntax/logic (including hermetic gatherer integration tests against a fake API), bash logic, ruff lint (`E9,F`), ShellCheck, and coverage assertions
- `make ci` replicates the remaining CI steps (bash/Python rebuilds + coverage, coverage gate, artifact/placeholder checks) and rebuilds `compiled/`
- `make parity` compiles with `src/compile.py` and re-runs coverage assertions
- `.github/workflows/ci.yml` runs `make check` (including the ruff lint gate), a Python parity step, a coverage gate (`compile-master.sh --check`), and failure-placeholder checks; ShellCheck runs without `|| true`
- `tests/test_gather_integration.py` runs `gather-books.sh` against a fake FreeLLMAPI: bold-title and marker lists are accepted, thin output writes a placeholder when no file exists, and thin output keeps an existing valid file without partial writes

## Monitoring

- `compiled/build.log` — Last build log
- `loop/loop-runner.log` — Loop runner output (if redirected)
- `compiled/master-guide.md` — Latest compiled guide
- GitHub commits — Each iteration creates a commit
