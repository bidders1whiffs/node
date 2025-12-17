#!/usr/bin/env bash
set -euo pipefail

fail() {
  echo "❌ $1" >&2
  exit 1
}

has() {
  command -v "$1" >/dev/null 2>&1
}

NETWORK_ENV="${NETWORK_ENV:-.env.mainnet}"

echo "🔎 Base node preflight checks"
echo "• NETWORK_ENV=${NETWORK_ENV}"

has docker || fail "Docker is not installed. Install Docker and re-run."

if docker compose version >/dev/null 2>&1; then
  echo "✅ docker: $(docker --version)"
  echo "✅ docker compose: $(docker compose version | head -n 1)"
elif has docker-compose; then
  echo "✅ docker: $(docker --version)"
  echo "✅ docker-compose: $(docker-compose --version)"
else
  fail "Docker Compose is not available. Install Docker Compose v2 (recommended) and re-run."
fi

[[ -f "${NETWORK_ENV}" ]] || fail "Env file '${NETWORK_ENV}' not found. Use .env.mainnet or .env.sepolia (or set NETWORK_ENV to a valid file)."

echo "🎉 Preflight passed."
