#!/usr/bin/env bash
# shellcheck disable=SC1090,SC1091,SC2012
# health-check.sh — Health check for the cybersecurity master guide project.
#
# Verifies: FreeLLMAPI availability, source coverage, project structure, git
# status, and the compiled guide.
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

# Check source coverage (minimum 5 validated entries per domain)
total_titles=0
weak_domains=""
for src in "$PROJECT_DIR"/books/*/sources.md; do
  [ -f "$src" ] || continue
  titles=$(grep -c '\*\*Title:\*\*' "$src" 2>/dev/null || true)
  if [ "${titles:-0}" -lt 5 ]; then
    alt=$(grep -cE '^\*+\s+\*\*' "$src" 2>/dev/null || true)
    if [ "${alt:-0}" -gt "${titles:-0}" ]; then titles=$alt; fi
  fi
  total_titles=$((total_titles + titles))
  if [ "${titles:-0}" -lt 5 ]; then
    weak_domains="$weak_domains $(basename "$(dirname "$src")")(${titles})"
  fi
done
weak_domains="${weak_domains# }"
if [ -n "$weak_domains" ]; then coverage_status="thin:$weak_domains"; else coverage_status="ok"; fi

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
    'coverage': '$coverage_status',
    'total_entries': $total_titles,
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
  echo "Coverage:       $coverage_status ($total_titles entries)"
  echo "Compiled guide: $compiled_exists"
  echo "Git clean:      $git_clean"
  echo "Remote:         $remote_url"
  echo "Timestamp:      $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo ""
  if [ "$api_status" = "up" ] && [ -z "$weak_domains" ]; then
    echo "Status: HEALTHY ✅"
  else
    echo "Status: DEGRADED ⚠️"
    [ "$api_status" != "up" ] && echo "  - FreeLLMAPI is unreachable"
    [ -n "$weak_domains" ] && echo "  - Thin/missing domains:$weak_domains"
  fi
fi