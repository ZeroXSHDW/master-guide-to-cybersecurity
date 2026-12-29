# Makefile for Master Guide to Cybersecurity

.PHONY: gather compile review loop push clean help

help:
	@echo "Available targets:"
	@echo "  gather   - Gather cybersecurity book sources via FreeLLMAPI"
	@echo "  compile  - Compile master guide from gathered sources"
	@echo "  review   - Compile with FreeLLMAPI review pass"
	@echo "  loop     - Run full coding loop once (gather + compile + commit + push)"
	@echo "  push     - Push committed changes to GitHub"
	@echo "  clean    - Remove compiled output and source files"
	@echo "  test     - Run smoke tests (21 checks)"
	@echo "  py-check - Verify Python script syntax"
	@echo "  lint-py  - Run ruff lint (E9,F) on Python sources/tests"
	@echo "  test-logic - Run Python unit/integration tests for gather/compile logic"
	@echo "  test-bash  - Run bash unit tests for loop/lib.sh helpers"
	@echo "  shellcheck - Run ShellCheck on loop scripts"
	@echo "  coverage       - Run domain/compiled coverage tests"
	@echo "  coverage-check - Recompile and fail if any domain is thin"
	@echo "  ci        - Replicate remaining CI steps (rebuilds compiled/ artifacts)"
	@echo "  parity         - Compile with Python and verify coverage"
	@echo "  api-check      - Verify FreeLLMAPI is reachable (no restart)"
	@echo "  check    - Run all checks (tests, py-check, lint, shellcheck, coverage)"
	@echo "  status   - Show project status"

gather:
	@echo "Gathering cybersecurity book sources..."
	@bash loop/gather-books.sh

compile:
	@echo "Compiling master guide..."
	@bash loop/compile-master.sh

review:
	@echo "Compiling with FreeLLMAPI review..."
	@bash loop/compile-master.sh --review

loop:
	@echo "Running full coding loop once..."
	@bash loop/loop-runner.sh --once

push:
	@echo "Pushing to GitHub..."
	@git push --no-gpg-sign --no-verify origin main

test:
	@bash tests/test_scripts.sh

shellcheck:
	@shellcheck loop/*.sh tests/*.sh

py-check:
	@python3 -m py_compile src/gather.py src/compile.py && echo "Python syntax OK"

lint-py:
	@if command -v ruff >/dev/null 2>&1; then ruff check --select E9,F src tests; elif python3 -m ruff --version >/dev/null 2>&1; then python3 -m ruff check --select E9,F src tests; else echo "ruff not found; install with pipx install ruff" >&2; exit 1; fi

test-logic:
	@python3 -m unittest discover -s tests -p 'test_*.py' -v

test-bash:
	@bash tests/test_bash_logic.sh

coverage:
	@bash tests/test_coverage.sh

coverage-check:
	@bash loop/compile-master.sh --check

# Replicate the remaining CI steps (rebuilds compiled/ artifacts).
ci:
	@echo "== Bash compile + coverage =="
	@bash loop/compile-master.sh
	@bash tests/test_coverage.sh
	@echo "== Python parity + coverage =="
	@python3 src/compile.py
	@bash tests/test_coverage.sh
	@echo "== Coverage gate =="
	@bash loop/compile-master.sh --check
	@echo "== Compiled artifacts =="
	@test -f compiled/master-guide.md && test -f compiled/index.md && test -f compiled/coverage.md && test -f compiled/review-log.md
	@if grep -q 'Gathering failed' compiled/master-guide.md compiled/coverage.md; then echo "Failure placeholder found"; exit 1; fi
	@echo "CI parity checks passed ✅"

parity:
	@python3 src/compile.py
	@bash tests/test_coverage.sh

api-check:
	@bash loop/ensure-api.sh --check

check: test py-check lint-py test-logic test-bash shellcheck coverage
	@echo "All checks passed ✅"

clean:
	@rm -f books/*/sources.md compiled/master-guide.md compiled/index.md compiled/build.log compiled/coverage.md compiled/review-log.md
	@echo "Cleaned compiled output and source files."

status:
	@echo "=== Project Status ==="
	@echo "Source files: $$(ls books/*/sources.md 2>/dev/null | wc -l)/18 domains"
	@echo "Compiled guide: $$(test -f compiled/master-guide.md && echo 'exists' || echo 'missing')"
	@echo "Git status:"
	@git status --short
	@echo "Last commit:"
	@git log --oneline -1