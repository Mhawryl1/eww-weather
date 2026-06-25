#!/usr/bin/env bash
cardId=$(eww -c . get  crypto-card)
arg2=$1
cryptoId=("BTCUSDT" "ETHUSDT" "BNBUSDT" "SOLUSDT")
cardId=$(( cardId*2+arg2-1 ))
arg1="${cryptoId[$cardId]}"
arg1=$(echo "$arg1" | tr '[:lower:]' '[:upper:]')
OPENPRISE=$(~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${arg1}&interval=1d&limit=1" | jq -r '.[].[1]')
eww -c ~/.config/eww/clock update open-price-"${arg2}"="$OPENPRISE"
arg1=$(echo "$arg1" | tr '[:upper:]' '[:lower:]')
~/.config/eww/clock/bin/fetch -U wss://stream.binance.com:9443/stream?streams="$arg1"@trade | jq --unbuffered -c '.data'

