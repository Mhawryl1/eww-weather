#!/usr/bin/env bash
indicesId=("DAX" "UKX" "NDX" "TOPIX" "000001" "KOSPI")
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
CARD=$($EWW_CMD get time-zone-card)
# TOKENS=("bd0e191f336a4de8aa342f4c08b6c12330cf9f379da146179a7106d66bf33b3f" "125762c0efe645cabce0b53917699f2a0b9b9c19435f43c582748601e79b3ad4")
id=${indicesId[$CARD]}
# market_status=$($EWW_CMD get market-open)
# if [[ $market_status == true ]]; then
#     pid_1=$(pgrep -f "wss://api-free.itick.org/indices")
#     if [[ -z "$pid_1" ]]; then
# ~/.config/eww/clock/bin/fetch -U 'wss://api-free.itick.org/indices' -H "token: ${TOKENS[$1]}"
# sleep 5
# pid_1=$(pgrep -f "wss://api-free.itick.org/indices")
# echo "{\"ac\":\"subscribe\",\"params\":\"${id}\$GB\",\"types\":\"quote\"}" > /tmp/ws_pipe_"${pid_1}"
#     fi
# else
# pid_1=$(pgrep -f "wss://api-free.itick.org/indices")
# if [[ -n "$pid_1" ]]; then
#     kill -9 "$pid_1"
# fi
./bin/fetch -U "https://api-free.itick.org/indices/quote?region=GB&code=${id}" -H "accept: application/json token: 125762c0efe645cabce0b53917699f2a0b9b9c19435f43c582748601e79b3ad4"
# fi
#
