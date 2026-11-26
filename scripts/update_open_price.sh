#!/usr/bin/env bash
cryptoId=("BTCUSDC" "ETHUSDC" "BNBUSDC" "SOLUSDC")
cardId="$(eww -c . get crypto-card)"
index=2
while [[ $index -gt 0 ]]; do
    id=${cryptoId[$cardId*2+$index-1]}
    OPENPRISE=$(~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${id}&interval=1d&limit=1" | jq -r '.[].[1]')
    eww -c ~/.config/eww/clock update open-price-"${index}"="$OPENPRISE"
    index=$((index-1))
done

