#!/usr/bin/env bash
set -euo pipefail

wait_http() {
  local url="$1"
  local name="$2"
  local extra="${3:-}"
  local i
  for i in $(seq 1 30); do
    if curl -fsS $extra "$url" >/dev/null; then
      echo "ok  $name"
      return 0
    fi
    sleep 1
  done
  echo "fail $name ($url)" >&2
  return 1
}

code="$(curl -sS -o /dev/null -w "%{http_code}" http://localhost:8089/ || true)"
if [[ "$code" != "301" ]]; then
  echo "fail http redirect, got $code" >&2
  exit 1
fi
echo "ok  http redirect"

wait_http "https://localhost:8443/health" "https health" "-k"
body="$(curl -kfsS https://localhost:8443/)"
printf '%s\n' "$body" | grep -q "backend ok"
echo "ok  backend page"

echo "smoke passed"
