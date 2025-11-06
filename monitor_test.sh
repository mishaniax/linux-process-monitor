#!/bin/bash

PROCESS_NAME="test"
LOG_FILE="/var/log/monitoring.log"
PID_FILE="/tmp/monitoring_test.pid"
API_URL="https://test.com/monitoring/test/api"

CURRENT_PID=$(pgrep -x "$PROCESS_NAME" | head -n 1)

OLD_PID=""
if [ -f "$PID_FILE" ]; then
    OLD_PID=$(cat "$PID_FILE")
fi

if [ -n "$CURRENT_PID" ]; then
    
    if ! curl -sfo /dev/null --connect-timeout 5 "$API_URL"; then
        echo "$(date +'%Y-%m-%d %H:%M:%S'): Error: Monitoring API check failed for $API_URL" >> "$LOG_FILE"
    fi

    if [ -n "$OLD_PID" ] && [ "$OLD_PID" != "$CURRENT_PID" ]; then
        echo "$(date +'%Y-%m-%d %H:%M:%S'): Process '$PROCESS_NAME' was restarted (Old PID: $OLD_PID, New PID: $CURRENT_PID)" >> "$LOG_FILE"
    fi
    
    echo "$CURRENT_PID" > "$PID_FILE"

else
    :
fi
