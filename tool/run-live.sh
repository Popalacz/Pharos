#!/usr/bin/env bash
# Runs Pharos against the real shop (https://pharos-api.tech) in Chrome.
#
# Usage:
#   tool/run-live.sh
#
# Environment:
#   FLUTTER            path to the flutter binary (default: PATH, then ~/tools/flutter/bin/flutter)
set -euo pipefail

PROJECT_DIRECTORY="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIRECTORY"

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

exec "$FLUTTER_BIN" run -d chrome "$@"
