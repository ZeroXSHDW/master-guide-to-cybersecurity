# Loop Architecture

## Overview

The Master Guide to Cybersecurity project uses an autonomous coding loop powered by FreeLLMAPI. The loop runs continuously, gathering cybersecurity book sources, compiling them into a master guide, reviewing with AI, and pushing to GitHub.

## Components

### FreeLLMAPI (127.0.0.1:3001)

FreeLLMAPI is a local LLM provider gateway that routes requests to various free LLM providers (Gemini, Qwen, GLM, GPT, etc.). It provides an OpenAI-compatible API at `http://127.0.0.1:3001/v1`.

### OpenWork

OpenWork orchestrates workspaces and engine roles. Each workspace is bound to a FreeLLMAPI engine (planner, architect, coder, reviewer, builder) and an OpenCode project directory.

### OpenCode

OpenCode is the AI coding agent interface. It runs sessions bound to FreeLLMAPI models and can execute coding tasks, file operations, and git commands.

## Loop Flow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   GATHER    │────▶│   COMPILE   │────▶│   REVIEW    │
│  (FreeLLM)  │     │  (Python)   │     │  (FreeLLM)  │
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
       │                              │   (gh)     │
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
- Retries up to 3 times per domain with rate-limiting delays

### 2. Compile
- Aggregates all domain sources from `books/*/sources.md`
- Generates `compiled/master-guide.md` (the massive compiled book)
- Generates `compiled/index.md` (master index)
- Uses Python for deterministic compilation

### 3. Review
- Sends compiled guide to FreeLLMAPI for AI review
- Reorganizes for logical flow, adds cross-references
- Ensures consistent formatting, fixes duplication
- Optional stage (can be skipped with `--no-review`)

### 4. Commit
- Stages all changes with `git add -A`
- Creates commit with iteration metadata
- Uses `--no-verify` to bypass pre-commit hooks if needed

### 5. Push
- Pushes to GitHub (`origin/main`)
- Uses `gh auth setup-git` for authentication
- Retries on failure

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

### Python Alternative
```bash
python3 src/gather.py          # Gather all domains
python3 src/compile.py --review # Compile with review
```

## Configuration

- `loop/freellmapi.env` — FreeLLMAPI credentials
- `opencode-session.json` — OpenCode session config
- `openwork-workspaces.json` — OpenWork workspace registry
- `kilo.jsonc` — Kilo agent permissions

## Monitoring

- `compiled/build.log` — Last build log
- `loop/loop-runner.log` — Loop runner output (if redirected)
- `compiled/master-guide.md` — Latest compiled guide
- GitHub commits — Each iteration creates a commit
