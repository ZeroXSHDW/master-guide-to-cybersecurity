#!/usr/bin/env bash
# ensure-api.sh — Ensure the FreeLLMAPI gateway is reachable, restarting the
# desktop app under Xvfb when it is down.
#
# Usage: ./loop/ensure-api.sh [--check] [--timeout SECONDS] [--base URL]
#                             [--app PATH] [--log PATH]
#
# Env (sourced from loop/freellmapi.env if present):
#   FREELLM_API_KEY       FreeLLMAPI API key
#   FREELLM_API_BASE_URL  FreeLLMAPI base URL (default http://127.0.0.1:3003/v1)
#   FREELLM_APPIMAGE      Path to the FreeLLMAPI AppImage
#   FREELLM_RESTART_LOG   Restart log file (default /tmp/freellmapi-restart.log)
#
# Exit codes: 0 = reachable (or successfully restarted), 1 = unavailable.
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

# shellcheck disable=SC1091
if [ -f "$ENV_FILE" ]; then
  set -a
  # shellcheck source=freellmapi.env
  source "$ENV_FILE"
  set +a
fi

API_BASE="${FREELLM_API_BASE_URL:-http://127.0.0.1:3003/v1}"
API_KEY="${FREELLM_API_KEY:-}"
TIMEOUT=60
CHECK_ONLY=0
SKIP_KILL=0
NO_XVFB=0
BASE_EXPLICIT=0
APPIMAGE="${FREELLM_APPIMAGE:-/home/user/Applications/FreeLLMAPI.AppImage}"
LOG_FILE="${FREELLM_RESTART_LOG:-/tmp/freellmapi-restart.log}"

while [ $# -gt 0 ]; do
  case "$1" in
    --check) CHECK_ONLY=1; shift ;;
    --skip-kill) SKIP_KILL=1; shift ;;
    --no-xvfb) NO_XVFB=1; shift ;;
    --timeout) TIMEOUT="${2:-60}"; shift 2 ;;
    --base) API_BASE="${2:-}"; BASE_EXPLICIT=1; shift 2 ;;
    --app) APPIMAGE="${2:-}"; shift 2 ;;
    --log) LOG_FILE="${2:-}"; shift 2 ;;
    *) shift ;;
  esac
done

ALT_BASE=""
case "$API_BASE" in
  *:3002/v1*) ALT_BASE="http://127.0.0.1:3003/v1" ;;
  *:3003/v1*) ALT_BASE="http://127.0.0.1:3002/v1" ;;
esac

ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }
log() { echo "[$(ts)] $*"; }

api_up() {
  curl -sf -m 5 "$API_BASE/models" -H "Authorization: Bearer $API_KEY" >/dev/null 2>&1
}

# Persist the working base URL so subsequent runs/processes use it.
update_env_base() {
  local base="$1"
  [ -f "$ENV_FILE" ] || return 0
  if grep -q '^FREELLM_API_BASE_URL=' "$ENV_FILE"; then
    sed -i "s#^FREELLM_API_BASE_URL=.*#FREELLM_API_BASE_URL=$base#" "$ENV_FILE"
  else
    printf 'FREELLM_API_BASE_URL=%s\n' "$base" >> "$ENV_FILE"
  fi
}

alt_up() {
  [ -n "$ALT_BASE" ] || return 1
  curl -sf -m 5 "$ALT_BASE/models" -H "Authorization: Bearer $API_KEY" >/dev/null 2>&1
}

if api_up; then
  log "FreeLLMAPI already up at $API_BASE"
  exit 0
fi

if [ "$CHECK_ONLY" = "1" ]; then
  log "FreeLLMAPI down at $API_BASE (check mode)"
  exit 1
fi

if [ "$BASE_EXPLICIT" = "0" ] && alt_up; then
  log "FreeLLMAPI is up at $ALT_BASE; configured $API_BASE is down — updating env and using $ALT_BASE"
  update_env_base "$ALT_BASE"
  exit 0
fi

log "FreeLLMAPI down at $API_BASE; attempting restart..."
if [ ! -f "$APPIMAGE" ]; then
  log "ERROR: AppImage not found: $APPIMAGE"
  exit 1
fi

# Stop any stale desktop instances before starting a fresh one.
if [ "$SKIP_KILL" != "1" ]; then
  # Bracketed pattern avoids matching the caller's command line.
  pkill -f 'freellmapi[-]desktop' 2>/dev/null || true
  sleep 2
fi

if [ "$NO_XVFB" = "1" ]; then
  nohup setsid "$APPIMAGE" >>"$LOG_FILE" 2>&1 &
else
  nohup setsid xvfb-run -a "$APPIMAGE" \
    --disable-gpu --no-sandbox \
    --disable-software-rasterizer --disable-dev-shm-usage \
    >>"$LOG_FILE" 2>&1 &
fi
log "Started FreeLLMAPI AppImage (log: $LOG_FILE); waiting up to ${TIMEOUT}s..."

deadline=$((SECONDS + TIMEOUT))
while [ "$SECONDS" -lt "$deadline" ]; do
  if api_up; then
    log "FreeLLMAPI restarted and reachable at $API_BASE"
    exit 0
  fi
  if [ "$BASE_EXPLICIT" = "0" ] && alt_up; then
    API_BASE="$ALT_BASE"
    update_env_base "$ALT_BASE"
    log "FreeLLMAPI restarted and reachable at $ALT_BASE (updated env)"
    exit 0
  fi
  sleep 2
done

log "ERROR: FreeLLMAPI did not come back within ${TIMEOUT}s (see $LOG_FILE)"
exit 1