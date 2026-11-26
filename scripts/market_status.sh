#!/usr/bin/env bash
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
ids=("GPW" "LSE" "NYSE" "JPX" "SSE" "KRX")
indicesId=("SPX" "UKX" "NAS100" "TOPIX" "000001" "KOSPI")
id=${indicesId[$CARD]}
card_id=$($EWW_CMD get time-zone-card)
JSON=$(./bin/fetch -U "https://api.twelvedata.com/market_state?apikey=a19448edf6a54ac08ef577b2823196e8")

markt=${ids[$card_id]}
CURRENTMARKT=$(echo "$JSON" | jq -r --arg region "$markt" 'first(.[] | select(.name==$region))')
TIMETOOPEN=$(echo "$CURRENTMARKT" | jq -r '.time_to_open')
TIMETOCLOSE=$(echo "$CURRENTMARKT" | jq -r '.time_to_close')
TIMEAFTEROPEN=$(echo "$CURRENTMARKT" | jq -r '.time_after_open')
ISOPEN=$(echo "$CURRENTMARKT" | jq -r '.is_market_open')
if [[ "$ISOPEN" == true ]]; then
    TOOLTIPS="Status: Open
Time to close: $TIMETOCLOSE
Time after open: $TIMEAFTEROPEN"
else
    TOOLTIPS="Status: Close
Time to open: $TIMETOOPEN"
fi
$EWW_CMD update tooltip-market="${TOOLTIPS}"
$EWW_CMD update market-open="$ISOPEN"
RES=$("$HOME"/.config/eww/clock/scripts/indices.sh)
$EWW_CMD update indices="$RES"
#pid_1=$(pgrep -f "wss://api-free.itick.org/indices")
# if [[ -n "$pid_1" && $ISOPEN == true ]]; then
#     echo "{\"ac\":\"subscribe\",\"params\":\"${id}\$GB\",\"types\":\"quote\"}" > /tmp/ws_pipe_"${pid_1}"
# elif [[ $ISOPEN == false ]]; then
#     RES=$(sh -c '$HOME/.config/eww/clock/scripts/indices.sh')
#     $EWW_CMD update indices="$RES"
# else
#     $EWW_CMD update indices=$(sh -c '$HOME/.config/eww/clock/scripts/indices.sh')
# fi
echo "$ISOPEN"
