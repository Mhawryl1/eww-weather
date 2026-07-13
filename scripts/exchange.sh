#!/usr/bin/env bash
cardId=$(eww -c . get  crypto-card)
arg=$1
cryptoId=("BTCUSDT" "ETHUSDT" "BNBUSDT" "SOLUSDT")
cardId=$(( cardId*2+arg-1 ))
id="${cryptoId[$cardId]}"
id=$(echo "$id" | tr '[:lower:]' '[:upper:]')
OPENPRISE=$(~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${id}&interval=1d&limit=1" | jq -r '.[].[1]')
eww -c ~/.config/eww/clock update open-price-"${arg}"="$OPENPRISE"
id=$(echo "$id" | tr '[:upper:]' '[:lower:]')
~/.config/eww/clock/bin/fetch -U wss://stream.binance.com:9443/stream?streams="$id"@trade | jq --unbuffered -c '.data'

