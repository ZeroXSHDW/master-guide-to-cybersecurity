#!/usr/bin/env bash
# shellcheck disable=SC1090,SC1091,SC2012
# health-check.sh — Health check for the cybersecurity master guide project.
#
# Verifies: FreeLLMAPI availability, source coverage, project structure, git
# status, and the compiled guide.
#
# Usage: ./loop/health-check.sh [--json] [--strict]
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

# Shared helpers (functions only)
# shellcheck source=lib.sh
source "$SCRIPT_DIR/lib.sh"

JSON_MODE=0
STRICT=0
for arg in "$@"; do
  case "$arg" in
    --json) JSON_MODE=1 ;;
    --strict) STRICT=1 ;;
    *) ;;
  esac
done

if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck source=loop/freellmapi.env
  source "$ENV_FILE"
  set +a
fi

API_BASE="${FREELLM_API_BASE_URL:-http://127.0.0.1:3003/v1}"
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

# Check review log completeness and the coverage report.
review_log="$PROJECT_DIR/compiled/review-log.md"
review_windows=0
per_domain_reviews=0
if [ -f "$review_log" ]; then
  review_windows=$(grep -c '^### Window' "$review_log" 2>/dev/null || true)
  per_domain_reviews=$(grep -c '^### Domain:' "$review_log" 2>/dev/null || true)
fi
coverage_ok="no"
if [ -f "$PROJECT_DIR/compiled/coverage.md" ] && [ -z "$weak_domains" ]; then
  if grep -q 'All domains meet the minimum of 5 sources' "$PROJECT_DIR/compiled/coverage.md" 2>/dev/null; then
    coverage_ok="yes"
  fi
fi

# Build freshness: the loop rewrites compiled/build.log each iteration.
BUILD_MAX_AGE_MINUTES="${BUILD_MAX_AGE_MINUTES:-30}"
build_age=""
build_fresh="no"
if [ -f "$PROJECT_DIR/compiled/build.log" ]; then
  build_age="$(file_age_minutes "$PROJECT_DIR/compiled/build.log" 2>/dev/null || true)"
  if [ -n "${build_age:-}" ] && [ "$build_age" -lt "$BUILD_MAX_AGE_MINUTES" ]; then
    build_fresh="yes"
  fi
fi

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
    'coverage_ok': '$coverage_ok',
    'review_windows': $review_windows,
    'per_domain_reviews': $per_domain_reviews,
    'compiled_guide': '$compiled_exists',
    'git_clean': '$git_clean',
    'build_age_minutes': ${build_age:-null},
    'build_fresh': '$build_fresh',
    'build_max_age_minutes': $BUILD_MAX_AGE_MINUTES,
    'remote': '$remote_url',
    'timestamp': '$(date -u +%Y-%m-%dT%H:%M:%SZ)'
}, indent=2))
"
else
  echo "=== Project Health Check ==="
  echo "FreeLLMAPI:     $api_status ($API_BASE)"
  echo "Source files:    $source_count/18 domains"
  echo "Coverage:       $coverage_status ($total_titles entries)"
  echo "Coverage ok:    $coverage_ok"
  echo "Compiled guide: $compiled_exists"
  echo "Review log:     ${review_windows} windows / ${per_domain_reviews} domains"
  echo "Build age:      ${build_age:-unknown}m (max ${BUILD_MAX_AGE_MINUTES}m, fresh: $build_fresh)"
  echo "Git clean:      $git_clean"
  echo "Remote:         $remote_url"
  echo "Timestamp:      $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo ""
  degraded_reasons=""
  [ "$api_status" != "up" ] && degraded_reasons="${degraded_reasons}FreeLLMAPI is unreachable;"
  [ -n "$weak_domains" ] && degraded_reasons="${degraded_reasons}Thin/missing domains:${weak_domains};"
  [ "$coverage_ok" != "yes" ] && degraded_reasons="${degraded_reasons}Coverage report missing/stale;"
  [ "$compiled_exists" != "yes" ] && degraded_reasons="${degraded_reasons}Compiled guide missing;"
  [ "$build_fresh" != "yes" ] && degraded_reasons="${degraded_reasons}Build log missing or stale (${build_age:-unknown}m > ${BUILD_MAX_AGE_MINUTES}m);"
  if [ -z "$degraded_reasons" ]; then
    echo "Status: HEALTHY ✅"
  else
    echo "Status: DEGRADED ⚠️"
    echo "  - ${degraded_reasons%;}"
  fi
  if [ "$STRICT" = "1" ] && [ -n "$degraded_reasons" ]; then
    exit 1
  fi
fi