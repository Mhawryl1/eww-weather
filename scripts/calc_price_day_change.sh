#!/usr/bin/env bash
arg=$1
LASTPRICE=$(eww -c ~/.config/eww/clock get last-price-"${1}")
OPENPRICE=$(eww -c ~/.config/eww/clock get open-price-"${1}")
PRICE=$(eww -c ~/.config/eww/clock get exchange-"${1}" | jq -r '.p')
if (( $(echo "$LASTPRICE > $PRICE" | bc -l) )); then
    eww -c ~/.config/eww/clock update color-red-"${1}"=255
    eww -c ~/.config/eww/clock update color-green-"${1}"=43
    eww -c ~/.config/eww/clock update color-blue-"${1}"=62
    sh -c "./scripts/change_color.sh ${arg}" &
  elif (( $(echo "$LASTPRICE < $PRICE" | bc -l) )); then
    eww -c ~/.config/eww/clock update color-red-"${1}"=0
    eww -c ~/.config/eww/clock update color-green-"${1}"=161
    eww -c ~/.config/eww/clock update color-blue-"${1}"=131
    sh -c "./scripts/change_color.sh ${arg}" &
fi
eww -c . update last-price-"${1}"="$PRICE"
PROCENTAGE=$(echo "scale=8; ($PRICE - $OPENPRICE)/$OPENPRICE * 100" | bc)
eww -c . update price-day-change-"${1}"="$(echo "scale=8; $PRICE" - "$OPENPRICE" | bc)"
echo "$PROCENTAGE"



