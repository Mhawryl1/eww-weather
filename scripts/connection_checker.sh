#!/usr/bin/env bash
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
LAST_RUN_FILE=/tmp/eww_clock_connection_checker_last_run
RESUME_GAP_SECONDS=90

prevState=$($EWW_CMD get connected)
now=$(date +%s)
resumeDetected=false
if [ -f "$LAST_RUN_FILE" ]; then
    lastRun=$(cat "$LAST_RUN_FILE")
    if [ $((now - lastRun)) -gt "$RESUME_GAP_SECONDS" ]; then
        resumeDetected=true
    fi
fi
echo "$now" > "$LAST_RUN_FILE"

if ping -c 1 -W 1  "www.google.com"  > /dev/null 2>&1; then
    echo false
    eww -c . update connected=false
    currentState=false
else
    echo true
    eww -c . update connected=true
    currentState=true
fi
if [ "$currentState" == false ] && { [ "$prevState" == true ] || [ "$resumeDetected" == true ]; }; then
    ./scripts/get_geolocation.sh
    ./scripts/update_city.sh
    $EWW_CMD close clock-window
    sleep 0.2
    $EWW_CMD open clock-window
fi
