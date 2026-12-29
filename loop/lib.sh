#!/usr/bin/env bash
# lib.sh — Shared helpers for gathering/validating cybersecurity source lists.
#
# Sourced by loop/gather-books.sh and tests/test_bash_logic.sh. Defines
# functions only; sourcing this file has no side effects.
#
# Env: MIN_SOURCES (default 5) — minimum entries required to accept a list.

MIN_SOURCES="${MIN_SOURCES:-5}"

# Count entries in a string: "**Title:**" markers, or top-level bold-titled
# bullets when markers are sparse (some models emit "*   **Title**" with nested
# metadata bullets instead of the **Title:** marker). Prints an integer
# (0 when absent). Mirrors src/compile.py::file_title_count.
content_entry_count() {
  local content="${1:-}" count alt
  count="$(printf '%s' "$content" | grep -c '\*\*Title:\*\*' 2>/dev/null || true)"
  if [ "${count:-0}" -lt "$MIN_SOURCES" ]; then
    alt="$(printf '%s' "$content" | grep -cE '^\*+\s+\*\*' 2>/dev/null || true)"
    if [ "${alt:-0}" -gt "${count:-0}" ]; then
      count="$alt"
    fi
  fi
  echo "${count:-0}"
}

# Count entries in a string. Prints an integer (0 when absent).
content_title_count() {
  content_entry_count "${1:-}"
}

# True when a string looks like a real source list (>= MIN_SOURCES entries).
content_is_usable() {
  local count
  count="$(content_title_count "${1:-}")"
  [ -n "${count:-0}" ] && [ "$count" -ge "$MIN_SOURCES" ]
}

# Count entries in a source file. Uses the same marker/bold-title logic as
# content_entry_count (e.g. cryptography). Prints an integer.
file_title_count() {
  local file="${1:-}" content
  [ -f "$file" ] || { echo 0; return 0; }
  content="$(cat "$file" 2>/dev/null || true)"
  content_entry_count "$content"
}

# Print the age of a file in whole minutes; exits 1 when missing.
file_age_minutes() {
  local file="${1:-}" mtime now
  [ -f "$file" ] || return 1
  mtime="$(stat -c %Y "$file" 2>/dev/null || date -r "$file" +%s 2>/dev/null)" || return 1
  now="$(date +%s)"
  echo $(( (now - mtime) / 60 ))
}

# True when a file is missing or at least MAX_MINUTES old.
is_stale() {
  local file="${1:-}" max="${2:-0}" age
  [ -f "$file" ] || return 0
  age="$(file_age_minutes "$file")" || return 0
  [ "$age" -ge "$max" ]
}

# True when a domain's entry count is below the minimum.
is_thin_count() {
  [ "${1:-0}" -lt "$MIN_SOURCES" ]
}


# True when a file exists and does not contain a failure placeholder.
existing_is_valid() {
  local file="${1:-}"
  [ -f "$file" ] || return 1
  if grep -q 'Gathering failed' "$file" 2>/dev/null; then
    return 1
  fi
  return 0
}

# Write a failure placeholder for a domain.
write_gather_placeholder() {
  local out_file="$1" domain="$2" description="$3" api_base="$4"
  {
    echo "# Cybersecurity Book Sources — $domain"
    echo ""
    echo "Domain description: $description"
    echo "Gathered at: $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
    echo "Source: FreeLLMAPI ($api_base)"
    echo ""
    echo "## Sources"
    echo ""
    echo "_Gathering failed — FreeLLMAPI temporarily unavailable for this domain._"
    echo "_Re-run ./loop/gather-books.sh --domain $domain to retry._"
    echo ""
    echo "---"
  } > "$out_file"
}

# Write content to a temporary file and atomically replace the destination, so
# readers never observe a partially written source list.
atomic_write() {
  local dest="$1" content="$2" tmp
  [ -n "$dest" ] || return 1
  tmp="$(mktemp "${dest}.XXXXXX" 2>/dev/null)" || return 1
  if printf '%s\n' "$content" > "$tmp"; then
    chmod 0644 "$tmp" 2>/dev/null || true
    if mv -f "$tmp" "$dest"; then
      return 0
    fi
  fi
  rm -f "$tmp"
  return 1
}