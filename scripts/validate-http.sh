#!/usr/bin/env bash
set -euo pipefail

TARGET_HOST="${1:-127.0.0.1}"
PORT="${2:-80}"

echo "Validating HTTP connectivity to http://${TARGET_HOST}:${PORT} ..."
curl -i --connect-timeout 5 --max-time 10 "http://${TARGET_HOST}:${PORT}/"
