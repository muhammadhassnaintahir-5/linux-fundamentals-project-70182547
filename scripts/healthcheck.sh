#!/usr/bin/env bash
# healthcheck.sh: Checks HTTP 200 status of /health.txt and logs the timestamped result.
URL="${1:-http://localhost/health.txt}"
LOG_FILE="/home/ubuntu/healthcheck.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

if [[ ! "$URL" =~ ^https?:// ]]; then
    echo "Error: Invalid URL '$URL'" >&2
    exit 2
fi

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "$TIMESTAMP - OK (HTTP $HTTP_CODE)" >> "$LOG_FILE"
    exit 0
else
    echo "$TIMESTAMP - FAIL (HTTP $HTTP_CODE)" >> "$LOG_FILE"
    echo "Healthcheck failed for $URL (got HTTP $HTTP_CODE)" >&2
    exit 1
fi
