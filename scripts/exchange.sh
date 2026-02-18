#!/usr/bin/env bash
arg1=$1
arg2=$2
arg1=$(echo "$arg1" | tr '[:lower:]' '[:upper:]')
OPENPRISE=$(~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${arg1}&interval=1d&limit=1" | jq -r '.[].[1]')
eww -c ~/.config/eww/clock update open-price-"${arg2}"="$OPENPRISE"
arg1=$(echo "$arg1" | tr '[:upper:]' '[:lower:]')
~/.config/eww/clock/bin/fetch -U wss://stream.binance.com:9443/ws/"$arg1"@trade | jq --unbuffered -c '.'
