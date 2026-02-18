#!/usr/bin/env bash
OPENPRICE=$(eww -c ~/.config/eww/clock get open-price-1)
PRICE=$(eww -c ~/.config/eww/clock get exchange-1 | jq -r '.p')

eww -c . update price-day-change-1="$(echo "scale=4; $OPENPRICE - $PRICE" | bc)"

