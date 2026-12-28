#!/usr/bin/env bash
set -euo pipefail

root_dir="$(cd "$(dirname "$0")/.." && pwd)"
cert_dir="$root_dir/certs"
mkdir -p "$cert_dir"

if [[ -f "$cert_dir/edge.crt" && -f "$cert_dir/edge.key" ]]; then
  echo "certs already exist"
  exit 0
fi

openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
  -keyout "$cert_dir/edge.key" \
  -out "$cert_dir/edge.crt" \
  -subj "/CN=localhost"

echo "generated self-signed cert for localhost"
