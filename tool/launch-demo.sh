#!/usr/bin/env bash
# One-click launcher for the Pharos offline demo (used by the desktop icons).
#
# Usage:
#   tool/launch-demo.sh           serve the existing web build and open the app window
#   tool/launch-demo.sh rebuild   rebuild the web build first, then serve and open
#   tool/launch-demo.sh stop      stop the demo server
#
# Environment: PORT (default 8080), FLUTTER (path to the flutter binary).
set -euo pipefail

PROJECT_DIRECTORY="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIRECTORY"

PORT="${PORT:-8080}"
APP_URL="http://127.0.0.1:${PORT}/"
STATE_DIRECTORY="$HOME/.cache/pharos-demo"
PID_FILE="$STATE_DIRECTORY/server.pid"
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

stop_server() {
  if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    kill "$(cat "$PID_FILE")"
    echo "Zatrzymano serwer demo."
  else
    echo "Serwer demo nie był uruchomiony."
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

  echo "Buduję aplikację (to potrwa około minuty)..."
  "$flutter_binary" pub get
  "$flutter_binary" build web --dart-define=PHAROS_DEMO=true
}

start_server() {
  if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    return 0
  fi

  nohup setsid python3 -m http.server "$PORT" --directory build/web \
    >"$STATE_DIRECTORY/server.log" 2>&1 &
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
    stop_server
    exit 0
    ;;
  rebuild)
    stop_server
    build_web
    ;;
  start)
    if [[ ! -f build/web/index.html ]]; then
      build_web
    fi
    ;;
  *)
    echo "Nieznany tryb: $MODE (start | rebuild | stop)" >&2
    exit 1
    ;;
esac

start_server
open_app
echo "Gotowe: ${APP_URL}"
echo "Kod rabatowy: DEMO10. Logowanie: dowolny e-mail i hasło."
echo "Możesz zamknąć to okno, aplikacja działa dalej. Zatrzymanie: ikona 'Pharos: zatrzymaj'."
sleep 4
