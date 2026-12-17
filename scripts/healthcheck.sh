#!/bin/bash
# Checks whether the portfolio website is healthy.

LOG="$HOME/healthcheck.log"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/health.txt)

if [ "$STATUS" = "200" ]; then
    echo "$(date): Website OK" >> "$LOG"
    exit 0
else
    echo "$(date): Website FAILED - HTTP $STATUS" | tee -a "$LOG" >&2
    exit 1
fi
