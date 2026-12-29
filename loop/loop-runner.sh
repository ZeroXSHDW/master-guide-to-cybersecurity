#!/usr/bin/env bash
# shellcheck disable=SC1090
# loop-runner.sh — Main FreeLLM API-powered coding loop for the Master Guide
# to Cybersecurity.
#
# Runs the continuous loop: gather → compile → review → commit → push.
# Each iteration gathers cybersecurity book sources via FreeLLMAPI, compiles
# them into the master guide, reviews with FreeLLMAPI, commits, and pushes
# to GitHub (ZeroXSHDW/master-guide-to-cybersecurity).
#
# Usage: ./loop/loop-runner.sh [--once] [--interval SECONDS] [--max-iterations N]
#
# Env (sourced from loop/freellmapi.env if present):
#   FREELLM_API_KEY       FreeLLMAPI API key
#   FREELLM_API_BASE_URL  FreeLLMAPI base URL (default http://127.0.0.1:3003/v1)
#   GITHUB_REPO           GitHub repo (default ZeroXSHDW/master-guide-to-cybersecurity)
#   GITHUB_BRANCH         GitHub branch (default main)
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
fi

API_BASE="${FREELLM_API_BASE_URL:-http://127.0.0.1:3003/v1}"
API_KEY="${FREELLM_API_KEY:-}"
INTERVAL="${LOOP_INTERVAL:-300}"
MAX_ITER="${LOOP_MAX_ITERATIONS:--1}"
ONCE=0
GITHUB_REPO="${GITHUB_REPO:-ZeroXSHDW/master-guide-to-cybersecurity}"
GITHUB_BRANCH="${GITHUB_BRANCH:-main}"

# Parse args
while [ $# -gt 0 ]; do
  case "$1" in
    --once) ONCE=1; shift ;;
    --interval) INTERVAL="${2:-300}"; shift 2 ;;
    --max-iterations) MAX_ITER="${2:-1}"; shift 2 ;;
    --help|-h)
      echo "Usage: $0 [--once] [--interval SECONDS] [--max-iterations N]"
      exit 0 ;;
    *) shift ;;
  esac
done

ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }
log() { echo "[$(ts)] $*"; }

# Ensure FreeLLMAPI is reachable (supervised restart if needed).
if bash "$SCRIPT_DIR/ensure-api.sh" --timeout "${API_RESTART_TIMEOUT:-60}"; then
  log "FreeLLMAPI ensured available"
else
  log "⚠️  FreeLLMAPI unavailable after restart attempt; continuing with retries"
fi

# Re-source the env in case ensure-api adapted to the gateway's actual port.
if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
  API_BASE="${FREELLM_API_BASE_URL:-$API_BASE}"
fi

# Verify FreeLLMAPI backend is reachable (with retries)
API_WAIT_RETRIES=5
API_WAIT_DELAY=10
api_ok=0
for i in $(seq 1 "$API_WAIT_RETRIES"); do
  if curl -sf "$API_BASE/models" -H "Authorization: Bearer $API_KEY" >/dev/null 2>&1; then
    api_ok=1
    break
  fi
  log "FreeLLMAPI not reachable (attempt $i/$API_WAIT_RETRIES), waiting ${API_WAIT_DELAY}s..."
  sleep "$API_WAIT_DELAY"
done

if [ "$api_ok" -ne 1 ]; then
  log "ERROR: FreeLLMAPI backend not reachable at $API_BASE after $API_WAIT_RETRIES attempts"
  log "Start FreeLLMAPI and ensure FREELLM_API_KEY is set in loop/freellmapi.env"
  exit 1
fi
log "FreeLLMAPI backend reachable at $API_BASE"

# Verify we are in a git repo
if ! git -C "$PROJECT_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  log "ERROR: $PROJECT_DIR is not a git repository"
  exit 1
fi

# Configure git user if not set
git -C "$PROJECT_DIR" config user.name >/dev/null 2>&1 || git -C "$PROJECT_DIR" config user.name "ZeroXSHDW"
git -C "$PROJECT_DIR" config user.email >/dev/null 2>&1 || git -C "$PROJECT_DIR" config user.email "zeroxshdw@example.com"

# Ensure remote exists
if ! git -C "$PROJECT_DIR" remote get-url origin >/dev/null 2>&1; then
  git -C "$PROJECT_DIR" remote add origin "https://github.com/$GITHUB_REPO.git"
  log "Added remote origin: https://github.com/$GITHUB_REPO.git"
fi

# Ensure we are on the right branch
git -C "$PROJECT_DIR" checkout -B "$GITHUB_BRANCH" >/dev/null 2>&1
git -C "$PROJECT_DIR" branch --set-upstream-to=origin/"$GITHUB_BRANCH" "$GITHUB_BRANCH" 2>/dev/null || true

iteration=0
while true; do
  iteration=$((iteration + 1))
  log "=== Loop iteration $iteration started ==="

  # --- Stage 1: Gather ---
  log "Stage 1/5: Gathering cybersecurity book sources via FreeLLMAPI..."
  if bash "$SCRIPT_DIR/gather-books.sh"; then
    log "  ✅ Gather complete"
  else
    log "  ❌ Gather failed — continuing with existing sources"
  fi

  # --- Stage 2: Compile ---
  log "Stage 2/5: Compiling master guide..."
  if bash "$SCRIPT_DIR/compile-master.sh"; then
    log "  ✅ Compile complete"
  else
    log "  ❌ Compile failed"
  fi

  # --- Stage 3: Review (FreeLLMAPI pass) ---
  log "Stage 3/5: FreeLLMAPI review pass..."
  if bash "$SCRIPT_DIR/compile-master.sh" --review; then
    log "  ✅ Review complete"
  else
    log "  ⚠️  Review pass had issues — proceeding with compiled content"
  fi

  # --- Stage 4: Commit ---
  log "Stage 4/5: Committing to git..."
  cd "$PROJECT_DIR" || exit 1
  # Rebase onto the latest remote state to avoid push rejections from concurrent commits.
  git pull --rebase origin "$GITHUB_BRANCH" >/dev/null 2>&1 || true
  git add -A
  if git diff --cached --name-only | grep -qv 'compiled/build.log$'; then
    if git -c core.editor=true commit --no-gpg-sign --no-verify -m "chore(loop): iteration $iteration — gather + compile cybersecurity master guide ($(ts))" >/dev/null 2>&1; then
      log "  ✅ Committed iteration $iteration"
    else
      log "  ⚠️  Commit failed"
    fi
  else
    log "  ℹ️  No substantive changes (build.log only) — skipping commit"
  fi

  # --- Stage 5: Push ---
  log "Stage 5/5: Pushing to GitHub ($GITHUB_REPO / $GITHUB_BRANCH)..."
  if git push origin "$GITHUB_BRANCH" >/dev/null 2>&1; then
    log "  ✅ Pushed to GitHub"
  else
    log "  ⚠️  Push failed — will retry next iteration"
  fi

  log "=== Loop iteration $iteration complete ==="

  if [ "$ONCE" = 1 ]; then
    log "Running in --once mode. Exiting."
    break
  fi

  if [ "$MAX_ITER" -ge 0 ] && [ "$iteration" -ge "$MAX_ITER" ]; then
    log "Reached max iterations ($MAX_ITER). Exiting."
    break
  fi

  log "Sleeping ${INTERVAL}s before next iteration..."
  sleep "$INTERVAL"
done

log "Loop-runner stopped."
