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

alt_source_list() {
  local n="$1" i out=""
  for ((i = 0; i < n; i++)); do
    out+="*   **Resource $i**"$'\n'
    out+="    *   **Type:** Guide"$'\n'
    out+="    *   **Author/Org:** Example Org"$'\n'
    out+="    *   **URL:** https://example.com/$i"$'\n'
    out+="    *   **Description:** Test resource $i"$'\n'
  done
  printf '%s' "$out"
}

echo "=== content_title_count / content_is_usable ==="
[ "$(content_title_count '')" = "0" ] && pass "empty string counts 0" || fail "empty string count != 0"
[ "$(content_title_count "$(source_list 4)")" = "4" ] && pass "4 titles counted" || fail "4 titles not counted"
[ "$(content_title_count "$(source_list 10)")" = "10" ] && pass "10 titles counted" || fail "10 titles not counted"

content_is_usable "$(source_list 4)" && fail "4 titles incorrectly accepted" || pass "4 titles rejected"
content_is_usable "$(source_list 5)" && pass "5 titles accepted" || fail "5 titles rejected"
content_is_usable "" && fail "empty string accepted" || pass "empty string rejected"

echo "=== bold-title (no **Title:** marker) format ==="
[ "$(content_title_count "$(alt_source_list 10)")" = "10" ] && pass "10 bold-title entries counted" || fail "10 bold-title entries not counted"
content_is_usable "$(alt_source_list 10)" && pass "bold-title 10 accepted" || fail "bold-title 10 rejected"
content_is_usable "$(alt_source_list 4)" && fail "bold-title 4 incorrectly accepted" || pass "bold-title 4 rejected"
[ "$(content_title_count "$(alt_source_list 2)")" = "2" ] && pass "2 bold-title entries counted (no inflation)" || fail "bold-title count inflated by sub-bullets"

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

ALT_FILE="$TMP/alt.md"
alt_source_list 8 > "$ALT_FILE"
[ "$(file_title_count "$ALT_FILE")" = "8" ] && pass "bold-title file counted (8)" || fail "bold-title file count != 8"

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

echo "=== atomic_write ==="
ATOMIC_DEST="$TMP/atomic-sources.md"
atomic_write "$ATOMIC_DEST" "$(source_list 6)"
if [ "$(grep -c '\*\*Title:\*\*' "$ATOMIC_DEST" 2>/dev/null)" = "6" ]; then
  pass "atomic_write creates a complete file"
else
  fail "atomic_write did not write a complete file"
fi
leftovers="$(find "$(dirname "$ATOMIC_DEST")" -maxdepth 1 -name "$(basename "$ATOMIC_DEST").*" 2>/dev/null | wc -l)"
if [ "$leftovers" -eq 0 ]; then
  pass "atomic_write leaves no temporary files"
else
  fail "atomic_write left $leftovers temporary file(s)"
fi
atomic_write "$ATOMIC_DEST" "$(source_list 3)"
if [ "$(grep -c '\*\*Title:\*\*' "$ATOMIC_DEST" 2>/dev/null)" = "3" ]; then
  pass "atomic_write overwrites an existing file"
else
  fail "atomic_write did not overwrite the existing file"
fi

echo "=== ensure-api.sh (check mode) ==="
if bash "$PROJECT_DIR/loop/ensure-api.sh" --check --base http://127.0.0.1:9/v1 --timeout 2 >/dev/null 2>&1; then
  fail "ensure-api check returned 0 for a dead port"
else
  pass "ensure-api check exits 1 for a dead port"
fi

echo "=== ensure-api.sh (restart path with fake app) ==="
FAKE_PORT=$((45000 + RANDOM % 10000))
FAKE_PIDFILE="$TMP/fake.pid"
cat > "$TMP/fake_server.py" <<'FAKEEOF'
#!/usr/bin/env python3
import os
from http.server import BaseHTTPRequestHandler, HTTPServer

port = int(os.environ.get("APP_PORT", "45999"))
pidfile = os.environ.get("APP_PIDFILE", "")
if pidfile:
    with open(pidfile, "w") as f:
        f.write(str(os.getpid()))

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b'{"object":"list","data":[]}'
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):
        pass

HTTPServer(("127.0.0.1", port), Handler).serve_forever()
FAKEEOF
chmod +x "$TMP/fake_server.py"

ensure_status=0
APP_PORT="$FAKE_PORT" APP_PIDFILE="$FAKE_PIDFILE" \
  bash "$PROJECT_DIR/loop/ensure-api.sh" \
  --base "http://127.0.0.1:$FAKE_PORT/v1" \
  --app "$TMP/fake_server.py" \
  --skip-kill --no-xvfb --timeout 20 >/dev/null 2>&1 || ensure_status=$?
if [ "$ensure_status" -eq 0 ] && [ -s "$FAKE_PIDFILE" ]; then
  pass "ensure-api starts an app and waits for readiness"
  kill "$(cat "$FAKE_PIDFILE")" 2>/dev/null || true
else
  fail "ensure-api restart path did not come up"
fi

echo "=== file age / staleness ==="
OLD_LOG="$TMP/old-build.log"
touch -d '2 hours ago' "$OLD_LOG"
NEW_LOG="$TMP/new-build.log"
touch "$NEW_LOG"
OLD_AGE="$(file_age_minutes "$OLD_LOG")"
[ "${OLD_AGE:-0}" -ge 110 ] && pass "old build log age computed (${OLD_AGE:-empty}m)" || fail "old build log age is ${OLD_AGE:-empty}"
NEW_AGE="$(file_age_minutes "$NEW_LOG")"
[ "${NEW_AGE:-999}" -lt 10 ] && pass "fresh build log age computed (${NEW_AGE:-empty}m)" || fail "fresh build log age is ${NEW_AGE:-empty}"
if is_stale "$OLD_LOG" 30; then pass "2h-old build log flagged stale"; else fail "2h-old build log not flagged"; fi
if is_stale "$NEW_LOG" 30; then fail "fresh build log incorrectly flagged stale"; else pass "fresh build log not stale"; fi
if is_stale "$TMP/missing-build.log" 30; then pass "missing build log treated stale"; else fail "missing build log not treated stale"; fi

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
