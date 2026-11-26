#!/usr/bin/env bash
KLINES=60
EWW_CMD=$(eww -c ~/.config/eww/clock get EWW_CMD | tr -d '"')
arg=$1
cat ./img/volume_def.svg > "./img/volumen_${arg}.svg"

$EWW_CMD update "volumen-${arg}-svg"="./img/volumen_${arg}.svg"

cryptoId=("BTCUSDC" "ETHUSDC" "BNBUSDC" "SOLUSDC")
cardId="$(eww -c . get crypto-card)"

fetchMaxValue() {
    local id=${cryptoId[$cardId*2+$1-1]}
    local maxvalue
    maxvalue=$(./bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${id}&interval=1m&limit=$KLINES" | jq -r '.[].[7]')
    local max_volume=0
    # local sum_volume=0
    for volume_key in $maxvalue; do
        # sum_volume=$(echo "scale=2; $sum_volume+$volume_key" | bc -l)
        if (( $(echo "$volume_key > $max_volume" | bc -l) )); then
            max_volume=$volume_key
        fi
    done
    AVERAGEVOLUME=$max_volume
    # AVERAGEVOLUME=$(echo "scale=2; $sum_volume/$KLINES" | bc -l)
    $EWW_CMD update average-volume-"$1"="$AVERAGEVOLUME"
}
fetchMaxValue "$arg"
