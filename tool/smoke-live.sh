#!/usr/bin/env bash
# Read-only smoke test of the live shop: prints only HTTP codes and the JSON "status" field.
#
# Usage:
#   read -rs PHAROS_API_KEY && export PHAROS_API_KEY
#   tool/smoke-live.sh [origin]      (default: https://pharos-api.tech)
set -uo pipefail

ORIGIN="${1:-https://pharos-api.tech}"

if [[ -z "${PHAROS_API_KEY:-}" ]]; then
  echo "Set PHAROS_API_KEY first: read -rs PHAROS_API_KEY && export PHAROS_API_KEY" >&2
  exit 1
fi

check() {
  local label="$1" url="$2"
  local body_file
  body_file="$(mktemp)"
  local code
  code="$(curl -s -o "$body_file" -w '%{http_code}' -u "${PHAROS_API_KEY}:" -H 'Output-Format: JSON' --max-time 20 "$url")"
  local status
  status="$(grep -o '"status" *: *"[a-z]*"' "$body_file" | head -1)"
  printf '%-28s HTTP %s  %s  (%s bytes)\n' "$label" "$code" "$status" "$(wc -c < "$body_file")"
  rm -f "$body_file"
}

check "webservice root"      "$ORIGIN/api/"
check "webservice products"  "$ORIGIN/api/products?limit=1&display=[id]"
check "module categories"    "$ORIGIN/index.php?fc=module&module=pharosapi&controller=categories&action=list"
check "module products"      "$ORIGIN/index.php?fc=module&module=pharosapi&controller=products&action=list"
check "module config"        "$ORIGIN/index.php?fc=module&module=pharosapi&controller=config&action=get"
check "module home (SDUI)"   "$ORIGIN/index.php?fc=module&module=pharosapi&controller=home&action=get"
