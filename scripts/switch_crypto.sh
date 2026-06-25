#!/usr/bin/env bash
cryptoId=("BTCUSDT" "ETHUSDT" "BNBUSDT" "SOLUSDT")
index=2
card=$(eww -c . get crypto-card)
prevCard=$card
if [[ $card -gt 0 ]]; then
    card=0
else
    card=$((card+1))
fi
currCard=$card
eww -c . update crypto-card="$card"
while [[ $index -gt 0 ]]; do
    prevId=${cryptoId[$prevCard*2+$index-1]}
    prevId=$(echo "$prevId" | tr '[:upper:]' '[:lower:]')
    # echo "Prev Id: $prevId"
    currId=${cryptoId[$currCard*2+$index-1]}
    currId=$(echo "$currId" | tr '[:upper:]' '[:lower:]')
    # echo "Curr Id: $currId"
    id=${cryptoId[$index-1]}
    id=$(echo "$id" | tr '[:upper:]' '[:lower:]')
    pid_1=$(pgrep -f "fetch -U wss://stream.binance.com:9443/stream\?streams=${id}@")
    # echo "PID: $pid_1"
    if [[ -n "$pid_1" ]]; then
        echo "{ \"method\": \"UNSUBSCRIBE\", \"params\": [\"${prevId}@trade\"],\"id\": 312}" > /tmp/ws_pipe_"${pid_1}"
        sleep 0.2
        echo "{ \"method\": \"SUBSCRIBE\", \"params\": [\"${currId}@trade\"],\"id\": 1}" > /tmp/ws_pipe_"${pid_1}"
    fi
    index=$((index-1))
done

./scripts/update_open_price.sh &
./scripts/update_max_volume.sh 1 &
./scripts/update_max_volume.sh 2 &

