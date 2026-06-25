#!/usr/bin/env bash
cryptoId=("BTCUSDT" "ETHUSDT" "BNBUSDT" "SOLUSDT")
card="$(eww -c . get crypto-card)"
arg=$1
id=${cryptoId[$card * 2 + $arg-1]}
~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${id}&interval=1m&limit=1" | jq -r '.[].[5]'
