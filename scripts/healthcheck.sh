#!/bin/bash
# Check website health and record the result.

BASE="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$BASE/logs/healthcheck.log"
URL="${1:-http://localhost/health.txt}"

mkdir -p "$BASE/logs" || exit 1

case "$URL" in
    http://*|https://*) ;;
    *) echo "Invalid URL" >&2; exit 1 ;;
esac

STATUS=$(curl -s --max-time 10 \
-o /dev/null -w '%{http_code}' "$URL") || STATUS=000

if [ "$STATUS" = "200" ]; then
    echo "$(date '+%F %T') SUCCESS: HTTP 200" | tee -a "$LOG"
    exit 0
else
    echo "$(date '+%F %T') FAILED: HTTP $STATUS" | tee -a "$LOG" >&2
    exit 1
fi
