#!/usr/bin/env bash
# test_coverage.sh — Validate domain source coverage and compiled output.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PASS=0
FAIL=0

pass() { echo "  ✅ $1"; PASS=$((PASS + 1)); }
fail() { echo "  ❌ $1"; FAIL=$((FAIL + 1)); }

echo "=== Domain Source Coverage ==="
for src in "$PROJECT_DIR"/books/*/sources.md; do
  [ -f "$src" ] || continue
  domain="$(basename "$(dirname "$src")")"
  lines=$(wc -l < "$src" 2>/dev/null || echo 0)
  if [ "$lines" -ge 20 ]; then
    pass "$domain has content ($lines lines)"
  else
    fail "$domain is too short ($lines lines)"
  fi
  if grep -q 'Gathering failed' "$src" 2>/dev/null; then
    fail "$domain contains a failure placeholder"
  else
    pass "$domain has no failure placeholder"
  fi
done

echo ""
echo "=== Compiled Guide Coverage ==="
for dir in "$PROJECT_DIR"/books/*/; do
  [ -d "$dir" ] || continue
  domain="$(basename "$dir")"
  if grep -q "^## ${domain}$" "$PROJECT_DIR/compiled/master-guide.md" 2>/dev/null; then
    pass "master-guide.md includes section: $domain"
  else
    fail "master-guide.md missing section: $domain"
  fi
done

if [ -f "$PROJECT_DIR/compiled/coverage.md" ]; then
  pass "coverage.md exists"
  if grep -q 'All domains meet the minimum of 5 sources' "$PROJECT_DIR/compiled/coverage.md"; then
    pass "coverage.md reports full coverage"
  else
    fail "coverage.md reports thin/missing domains"
  fi
else
  fail "coverage.md missing (run loop/compile-master.sh)"
fi

if [ -f "$PROJECT_DIR/compiled/review-log.md" ]; then
  windows=$(grep -c '^### Window' "$PROJECT_DIR/compiled/review-log.md" 2>/dev/null || echo 0)
  if [ "$windows" -ge 3 ]; then
    pass "review-log.md contains $windows review windows"
  else
    fail "review-log.md has only $windows window(s)"
  fi
else
  fail "review-log.md missing (run loop/compile-master.sh --review)"
fi

echo ""
echo "=== Results ==="
echo "Passed: $PASS"
echo "Failed: $FAIL"
echo ""
if [ "$FAIL" -eq 0 ]; then
  echo "All coverage tests passed! ✅"
  exit 0
else
  echo "Some coverage tests failed. ❌"
  exit 1
fi