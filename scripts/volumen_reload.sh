#!/usr/bin/env bash
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
arg=$1
AVERAGEVOLUME=$($EWW_CMD get average-volume-"${arg}")
if (( $(echo "$AVERAGEVOLUME <= 0" | bc -l) )); then
    ./scripts/update_max_volume.sh "$arg"
    AVERAGEVOLUME=$($EWW_CMD get average-volume-"${arg}")
fi
cryptoId=("BTCUSDC" "ETHUSDC" "BNBUSDC" "SOLUSDC")
card="$(eww -c . get crypto-card)"
id=${cryptoId[$card * 2 + $arg-1]}
JSON=$(~/.config/eww/clock/bin/fetch -U "https://api.binance.com/api/v3/klines?symbol=${id}&interval=1m&limit=1")
OPENPRICE=$(echo "$JSON" | jq -r '.[0][1]')
CLOSEPRICE=$(echo "$JSON" | jq -r '.[0][4]')

VOLUME=$(echo "$JSON" | jq -r '.[0][7]')
if (( $(echo "scale=2; $VOLUME > $AVERAGEVOLUME" | bc -l) )); then
    # ./scripts/update_max_volume.sh "$arg"
    # AVERAGEVOLUME=$(echo "scale=2; ($VOLUME+$AVERAGEVOLUME)/2" | bc -l)
    # $EWW_CMD update average-volume-"${arg}"="$AVERAGEVOLUME"

    AVERAGEVOLUME=$VOLUME
    $EWW_CMD update average-volume-"${arg}" "${AVERAGEVOLUME}"
fi
#normalize volume
VOLUME=$(echo "scale=2; $VOLUME/$AVERAGEVOLUME*100" | bc -l)
COLOR="grey"
if (( $(echo "$OPENPRICE > $CLOSEPRICE" | bc -l) )); then
    COLOR="#008400"
else
    COLOR="#2b3a41"
fi
#copy second line
LINE=$(sed -n '2p' "./img/volumen_${arg}.svg")
#remove second line
sed -i '2d' "./img/volumen_${arg}.svg"
LINE=$(echo "$LINE" | sed -E "s/height=\"[0-9.\]+/height=\"${VOLUME}/")
LINE=$(echo "$LINE" | sed -E "s/y=\"[0-9.\]+/y=\"$(echo "100-$VOLUME" | bc -l)/")
LINE=$(echo "$LINE" | sed -E "s/fill=\"[A-Z]+/fill=\"${COLOR}/")
#add 14 line
sed -i "14a $LINE" "./img/volumen_${arg}.svg"
for ((i = 2; i < 16; i++)); do
    h=$(( ( i-2 ) * 5 ))
    sed -i -E "${i}s/x=\"[0-9\]+/x=\"${h}/" "./img/volumen_${arg}.svg"
done

$EWW_CMD update "volumen-${arg}-svg"="./img/volumen_${arg}.svg"
echo "./img/volumen_${arg}.svg"
