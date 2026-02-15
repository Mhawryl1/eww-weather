#!/usr/bin/env bash
sleep 2
EWW_CMD=$(eww -c ~/.config/eww/clock get EWW_CMD | tr -d '"')

CITY="$($EWW_CMD get update-city)"

if [ -z "$CITY" ]; then
    ~/.config/eww/clock/scripts/get_geolocation.sh
fi
counter=10
while  [ -z "$CITY" ] && [ $counter -gt 0 ] ; do
    sleep 1
    CITY="$($EWW_CMD get update-city)"
    ((counter-- ))
done
if [ -z "$CITY" ] ; then
    CITY="London"
fi
JSON=$(~/.config/eww/clock/bin/fetch -c "${CITY}" -u METRIC)
$EWW_CMD update wind-icon="$(~/.config/eww/clock/scripts/wind_dir.sh)"
echo "$JSON"
# sh -c '~/.config/eww/clock/scripts/update_city.sh' &
