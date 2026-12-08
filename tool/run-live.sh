#!/usr/bin/env bash
# Runs Pharos against the real shop (https://pharos-api.tech) in Chrome.
#
# Usage:
#   read -rs PHAROS_API_KEY && export PHAROS_API_KEY    (the key is not echoed)
#   tool/run-live.sh
#
# Environment:
#   PHAROS_API_KEY     WebService key (required)
#   FLUTTER            path to the flutter binary (default: PATH, then ~/tools/flutter/bin/flutter)
set -euo pipefail

PROJECT_DIRECTORY="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIRECTORY"

if [[ -z "${PHAROS_API_KEY:-}" ]]; then
  echo "Set PHAROS_API_KEY first: read -rs PHAROS_API_KEY && export PHAROS_API_KEY" >&2
  exit 1
fi

if [[ -n "${FLUTTER:-}" ]]; then
  FLUTTER_BIN="$FLUTTER"
elif command -v flutter >/dev/null 2>&1; then
  FLUTTER_BIN="flutter"
elif [[ -x "$HOME/tools/flutter/bin/flutter" ]]; then
  FLUTTER_BIN="$HOME/tools/flutter/bin/flutter"
else
  echo "Flutter not found. Set FLUTTER=/path/to/flutter or add it to PATH." >&2
  exit 1
fi

exec "$FLUTTER_BIN" run -d chrome --dart-define=PHAROS_API_KEY="$PHAROS_API_KEY" "$@"
