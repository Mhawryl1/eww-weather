#!/usr/bin/env bash
arg=$1
~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${arg}&interval=1m&limit=1" | jq -r '.[].[5]'
