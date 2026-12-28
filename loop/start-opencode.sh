#!/usr/bin/env bash
# shellcheck disable=SC1090
# start-opencode.sh — Launch an OpenCode session bound to FreeLLMAPI for the
# Master Guide to Cybersecurity project.
#
# Usage: ./start-opencode.sh [task]
#
# Env (sourced from loop/freellmapi.env if present):
#   FREELLM_API_KEY       FreeLLMAPI API key
#   FREELLM_API_BASE_URL  FreeLLMAPI base URL (default http://127.0.0.1:3001/v1)
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
fi

export FREELLM_API_BASE_URL="${FREELLM_API_BASE_URL:-http://127.0.0.1:3001/v1}"
export FREELLM_API_KEY="${FREELLM_API_KEY:-}"
export OPencode_WORKDIR="$PROJECT_DIR"

cd "$PROJECT_DIR" || exit 1

TASK="${*:-}"
if [ -z "$TASK" ]; then
  TASK="You are the coder daemon for the Master Guide to Cybersecurity project. Your job is to run the continuous coding loop: gather cybersecurity book sources via FreeLLMAPI, compile them into the master guide, review, commit, and push to GitHub. Stay running and acknowledge tasks via the agent bus."
fi

echo "=== OpenCode Session: master-guide-to-cybersecurity ==="
echo "Project: $PROJECT_DIR"
echo "FreeLLMAPI: $FREELLM_API_BASE_URL"
echo ""

exec opencode run --provider freellmapi --model auto "$TASK"
