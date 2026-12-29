#!/usr/bin/env bash
# shellcheck disable=SC1090,SC1091,SC2012
# health-check.sh — Health check for the cybersecurity master guide project.
#
# Verifies: FreeLLMAPI availability, project structure, git status, compiled guide.
#
# Usage: ./loop/health-check.sh [--json]
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

JSON_MODE=0
[ "${1:-}" = "--json" ] && JSON_MODE=1

if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck source=loop/freellmapi.env
  source "$ENV_FILE"
  set +a
fi

API_BASE="${FREELLM_API_BASE_URL:-http://127.0.0.1:3002/v1}"
API_KEY="${FREELLM_API_KEY:-}"

# Check FreeLLMAPI
api_status="down"
if curl -sf "$API_BASE/models" -H "Authorization: Bearer $API_KEY" >/dev/null 2>&1; then
  api_status="up"
fi

# Check project structure
# shellcheck disable=SC2012
source_count=$(ls "$PROJECT_DIR"/books/*/sources.md 2>/dev/null | wc -l)
compiled_exists="no"
[ -f "$PROJECT_DIR/compiled/master-guide.md" ] && compiled_exists="yes"
git_clean="no"
cd "$PROJECT_DIR" && git diff --quiet 2>/dev/null && git diff --cached --quiet 2>/dev/null && git_clean="yes"

# Check git remote
remote_url=$(git -C "$PROJECT_DIR" remote get-url origin 2>/dev/null || echo "none")

if [ "$JSON_MODE" = "1" ]; then
  python3 -c "
import json
print(json.dumps({
    'freellmapi': '$api_status',
    'api_base': '$API_BASE',
    'source_files': $source_count,
    'domains_total': 18,
    'compiled_guide': '$compiled_exists',
    'git_clean': '$git_clean',
    'remote': '$remote_url',
    'timestamp': '$(date -u +%Y-%m-%dT%H:%M:%SZ)'
}, indent=2))
"
else
  echo "=== Project Health Check ==="
  echo "FreeLLMAPI:     $api_status ($API_BASE)"
  echo "Source files:    $source_count/18 domains"
  echo "Compiled guide: $compiled_exists"
  echo "Git clean:      $git_clean"
  echo "Remote:         $remote_url"
  echo "Timestamp:      $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo ""
  if [ "$api_status" = "up" ]; then
    echo "Status: HEALTHY ✅"
  else
    echo "Status: DEGRADED (FreeLLMAPI down) ⚠️"
  fi
fi
