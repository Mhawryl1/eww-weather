#!/usr/bin/env bash

EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
zone=$(eww -c . get time-zone-card)
zones=( "CET" "Europe/London" "US/Eastern" "Asia/Tokyo" "Asia/Shanghai" "Asia/Seul" )
if [[ $zone -gt 4 ]]; then
    $EWW_CMD update time-zone-card=0
    $EWW_CMD update time-zone="${zones[0]}"
else
    zone=$((zone + 1))
    $EWW_CMD update time-zone-card=$zone
    $EWW_CMD update time-zone="${zones[$zone]}"
fi
sh -c '$HOME/.config/eww/clock/scripts/market_status.sh' &

