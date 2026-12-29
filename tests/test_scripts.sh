#!/usr/bin/env bash
# shellcheck disable=SC2015,SC2012
# test_scripts.sh — Smoke tests for loop scripts and project structure.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PASS=0
FAIL=0

pass() { echo "  ✅ $1"; PASS=$((PASS + 1)); }
fail() { echo "  ❌ $1"; FAIL=$((FAIL + 1)); }

echo "=== Project Structure Tests ==="
test -f "$PROJECT_DIR/README.md" && pass "README.md exists" || fail "README.md missing"
test -f "$PROJECT_DIR/LICENSE" && pass "LICENSE exists" || fail "LICENSE missing"
test -f "$PROJECT_DIR/Makefile" && pass "Makefile exists" || fail "Makefile missing"
test -f "$PROJECT_DIR/opencode-session.json" && pass "opencode-session.json exists" || fail "opencode-session.json missing"
test -d "$PROJECT_DIR/books" && pass "books/ directory exists" || fail "books/ missing"
test -d "$PROJECT_DIR/compiled" && pass "compiled/ directory exists" || fail "compiled/ missing"
test -d "$PROJECT_DIR/loop" && pass "loop/ directory exists" || fail "loop/ missing"
test -d "$PROJECT_DIR/src" && pass "src/ directory exists" || fail "src/ missing"
test -d "$PROJECT_DIR/docs" && pass "docs/ directory exists" || fail "docs/ missing"
test -d "$PROJECT_DIR/categories" && pass "categories/ directory exists" || fail "categories/ missing"

echo ""
echo "=== Loop Script Tests ==="
for script in gather-books.sh compile-master.sh loop-runner.sh start-opencode.sh; do
  if [ -x "$PROJECT_DIR/loop/$script" ]; then
    pass "$script is executable"
  else
    fail "$script not executable"
  fi
done

echo ""
echo "=== Python Script Syntax ==="
if python3 -m py_compile "$PROJECT_DIR/src/gather.py" "$PROJECT_DIR/src/compile.py" 2>/dev/null; then
  pass "src/gather.py and src/compile.py compile"
else
  fail "Python script syntax error"
fi

echo ""
echo "=== Python Logic Constants ==="
grep -q 'MAX_RETRIES = 5' "$PROJECT_DIR/src/gather.py" && pass "gather.py uses 5 retries" || fail "gather.py retry count unexpected"
grep -q 'REVIEW_THRESHOLD = 12000' "$PROJECT_DIR/src/compile.py" && pass "compile.py uses 12000-char review threshold" || fail "compile.py review threshold unexpected"

echo ""
echo "=== JSON Validation ==="
python3 -c "import json; json.load(open('$PROJECT_DIR/opencode-session.json'))" 2>/dev/null && pass "opencode-session.json valid JSON" || fail "opencode-session.json invalid JSON"

echo ""
echo "=== Domain Coverage ==="
expected_domains=18
actual_dirs=$(ls -d "$PROJECT_DIR/books"/*/ 2>/dev/null | wc -l)
if [ "$actual_dirs" -eq "$expected_domains" ]; then
  pass "All $expected_domains domain directories exist"
else
  fail "Expected $expected_domains domains, found $actual_dirs"
fi

echo ""
echo "=== Compiled Guide ==="
test -f "$PROJECT_DIR/compiled/master-guide.md" && pass "master-guide.md exists" || fail "master-guide.md missing"
test -f "$PROJECT_DIR/compiled/index.md" && pass "index.md exists" || fail "index.md missing"

echo ""
echo "=== Results ==="
echo "Passed: $PASS"
echo "Failed: $FAIL"
echo ""
if [ "$FAIL" -eq 0 ]; then
  echo "All tests passed! ✅"
  exit 0
else
  echo "Some tests failed. ❌"
  exit 1
fi
