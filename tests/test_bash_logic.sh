#!/usr/bin/env bash
# shellcheck disable=SC1091,SC2015,SC2012
# test_bash_logic.sh — Unit tests for loop/lib.sh gathering helpers.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
# shellcheck source=../loop/lib.sh
source "$PROJECT_DIR/loop/lib.sh"

PASS=0
FAIL=0
pass() { echo "  ✅ $1"; PASS=$((PASS + 1)); }
fail() { echo "  ❌ $1"; FAIL=$((FAIL + 1)); }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

source_list() {
  local n="$1" i out=""
  for ((i = 0; i < n; i++)); do out+="**Title:** Source $i"$'\n'; done
  printf '%s' "$out"
}

echo "=== content_title_count / content_is_usable ==="
[ "$(content_title_count '')" = "0" ] && pass "empty string counts 0" || fail "empty string count != 0"
[ "$(content_title_count "$(source_list 4)")" = "4" ] && pass "4 titles counted" || fail "4 titles not counted"
[ "$(content_title_count "$(source_list 10)")" = "10" ] && pass "10 titles counted" || fail "10 titles not counted"

content_is_usable "$(source_list 4)" && fail "4 titles incorrectly accepted" || pass "4 titles rejected"
content_is_usable "$(source_list 5)" && pass "5 titles accepted" || fail "5 titles rejected"
content_is_usable "" && fail "empty string accepted" || pass "empty string rejected"

echo "=== file_title_count ==="
BOLT_STYLE="$TMP/bolts.md"
cat > "$BOLT_STYLE" <<'EOF'
# Sources
*   **NIST SP 800-57**
    *   **Type:** Publication
*   **OWASP Cheat Sheet**
    *   **Type:** Cheat Sheet
*   **CIS Controls**
    *   **Type:** Framework
*   **MITRE ATT&CK**
    *   **Type:** Knowledge Base
*   **SANS Whitepaper**
    *   **Type:** Report
EOF
count="$(file_title_count "$BOLT_STYLE")"
[ "$count" -ge 5 ] && pass "bold-title file counted ($count)" || fail "bold-title file count is $count"

MARKER_STYLE="$TMP/markers.md"
source_list 7 > "$MARKER_STYLE"
[ "$(file_title_count "$MARKER_STYLE")" = "7" ] && pass "**Title:** file counted (7)" || fail "**Title:** file count != 7"

[ "$(file_title_count "$TMP/missing.md")" = "0" ] && pass "missing file counts 0" || fail "missing file count != 0"

echo "=== is_thin_count ==="
if is_thin_count 4; then pass "4 counted as thin"; else fail "4 not counted as thin"; fi
if is_thin_count 5; then fail "5 incorrectly counted as thin"; else pass "5 not thin"; fi
if is_thin_count 0; then pass "0 counted as thin"; else fail "0 not counted as thin"; fi

echo "=== existing_is_valid ==="
VALID="$TMP/valid.md"
printf '# Sources\n\n**Title:** A\n' > "$VALID"
existing_is_valid "$VALID" && pass "valid file accepted" || fail "valid file rejected"

PLACEHOLDER="$TMP/placeholder.md"
printf '_Gathering failed — retry._\n' > "$PLACEHOLDER"
existing_is_valid "$PLACEHOLDER" && fail "placeholder accepted" || pass "placeholder rejected"

existing_is_valid "$TMP/missing.md" && fail "missing file accepted" || pass "missing file rejected"

echo "=== write_gather_placeholder ==="
PLACEHOLDER_OUT="$TMP/out.md"
write_gather_placeholder "$PLACEHOLDER_OUT" "test-domain" "Test description" "http://127.0.0.1:3002/v1"
grep -q 'Gathering failed' "$PLACEHOLDER_OUT" && pass "placeholder written with failure marker" || fail "placeholder missing failure marker"
grep -q 'test-domain' "$PLACEHOLDER_OUT" && pass "placeholder includes domain" || fail "placeholder missing domain"

echo "=== ensure-api.sh (check mode) ==="
if bash "$PROJECT_DIR/loop/ensure-api.sh" --check --base http://127.0.0.1:9/v1 --timeout 2 >/dev/null 2>&1; then
  fail "ensure-api check returned 0 for a dead port"
else
  pass "ensure-api check exits 1 for a dead port"
fi

echo ""
echo "=== Results ==="
echo "Passed: $PASS"
echo "Failed: $FAIL"
echo ""
if [ "$FAIL" -eq 0 ]; then
  echo "All bash logic tests passed! ✅"
  exit 0
else
  echo "Some bash logic tests failed. ❌"
  exit 1
fi
