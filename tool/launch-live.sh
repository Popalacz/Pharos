#!/usr/bin/env bash
# One-click launcher: Pharos web app together with the live shop (pharos-api.tech) through a local proxy.
# The hosting certificate does not cover the domain, so the proxy (tool/live-proxy.py) talks to the shop
# with verification off and the browser talks plain http to 127.0.0.1.
#
# Usage:
#   tool/launch-live.sh           serve the existing live build and open the app window
#   tool/launch-live.sh rebuild   rebuild first
#   tool/launch-live.sh stop      stop the proxy
#
# Needs the WebService key in ~/.config/pharos/api-key (one line, chmod 600).
# Environment: PORT (default 8081), FLUTTER (path to the flutter binary).
set -euo pipefail

PROJECT_DIRECTORY="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIRECTORY"

PORT="${PORT:-8081}"
APP_URL="http://127.0.0.1:${PORT}/"
WEB_ROOT="build/web-live"
KEY_FILE="$HOME/.config/pharos/api-key"
# Optional: PHAROS_TEST_EMAIL=... and PHAROS_TEST_PASSWORD=... (prefills the login form).
TEST_ACCOUNT_FILE="$HOME/.config/pharos/test-account"
STATE_DIRECTORY="$HOME/.cache/pharos-live"
PID_FILE="$STATE_DIRECTORY/proxy.pid"
mkdir -p "$STATE_DIRECTORY"

find_flutter() {
  if [[ -n "${FLUTTER:-}" ]]; then
    echo "$FLUTTER"
  elif command -v flutter >/dev/null 2>&1; then
    command -v flutter
  elif [[ -x "$HOME/tools/flutter/bin/flutter" ]]; then
    echo "$HOME/tools/flutter/bin/flutter"
  fi
}

find_chrome() {
  local candidate
  for candidate in google-chrome google-chrome-stable chromium chromium-browser; do
    if command -v "$candidate" >/dev/null 2>&1; then
      command -v "$candidate"
      return 0
    fi
  done
  return 1
}

stop_proxy() {
  if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    kill "$(cat "$PID_FILE")"
    echo "Zatrzymano proxy sklepu."
  else
    echo "Proxy sklepu nie był uruchomiony."
  fi
  rm -f "$PID_FILE"
}

build_web() {
  local flutter_binary
  flutter_binary="$(find_flutter)"
  if [[ -z "$flutter_binary" ]]; then
    echo "Nie znaleziono Fluttera. Ustaw FLUTTER=/sciezka/do/flutter." >&2
    exit 1
  fi

  local test_account_defines=()
  if [[ -s "$TEST_ACCOUNT_FILE" ]]; then
    # shellcheck disable=SC1090
    source "$TEST_ACCOUNT_FILE"
    test_account_defines=(
      --dart-define=PHAROS_TEST_EMAIL="${PHAROS_TEST_EMAIL:-}"
      --dart-define=PHAROS_TEST_PASSWORD="${PHAROS_TEST_PASSWORD:-}"
    )
  fi

  echo "Buduję aplikację (to potrwa około minuty)..."
  "$flutter_binary" pub get
  "$flutter_binary" build web --output "$WEB_ROOT" "${test_account_defines[@]}" \
    --dart-define=PHAROS_API_BASE_URL="http://127.0.0.1:${PORT}/api" \
    --dart-define=PHAROS_API_ORIGIN_URL="http://127.0.0.1:${PORT}"
}

start_proxy() {
  if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    return 0
  fi

  nohup setsid python3 -I tool/live-proxy.py "$WEB_ROOT" --port "$PORT" \
    >"$STATE_DIRECTORY/proxy.log" 2>&1 &
  echo $! >"$PID_FILE"
  sleep 1
}

open_app() {
  local chrome_binary
  if chrome_binary="$(find_chrome)"; then
    nohup setsid "$chrome_binary" \
      --user-data-dir="$STATE_DIRECTORY/chrome-profile" \
      --no-first-run --no-default-browser-check \
      --app="$APP_URL" --window-size=430,900 \
      >/dev/null 2>&1 &
  else
    xdg-open "$APP_URL"
  fi
}

MODE="${1:-start}"

case "$MODE" in
  stop)
    stop_proxy
    exit 0
    ;;
  rebuild)
    stop_proxy
    build_web
    ;;
  start)
    if [[ ! -f "$WEB_ROOT/index.html" ]]; then
      build_web
    fi
    ;;
  *)
    echo "Nieznany tryb: $MODE (start | rebuild | stop)" >&2
    exit 1
    ;;
esac

if [[ ! -s "$KEY_FILE" ]]; then
  echo "Brak klucza WebService w $KEY_FILE (jedna linia z kluczem, chmod 600)." >&2
  echo "Aplikacja uruchomi się, ale wywołania /api mogą zwracać 401." >&2
fi

start_proxy
open_app
echo "Gotowe: ${APP_URL} (sklep: pharos-api.tech przez lokalny proxy)"
echo "Zatrzymanie: ikona 'Pharos: zatrzymaj sklep'."
sleep 4
