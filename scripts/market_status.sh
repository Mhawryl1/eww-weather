#!/usr/bin/env bash
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
ids=("wse" "lse" "nyse" "tse" "sse")
card_id=$($EWW_CMD get time-zone-card)
JSON=$(./bin/fetch -U 'https://markethours.io/api/markets/status?markets=wse,lse,nyse,tse,sse')
markt=${ids[$card_id]}
STATUS=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .status.isOpen')
OPENTIME=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .openTime')
CLOSETIME=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .closeTime')
COUNTRY=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .country')
BREAKSTART=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .lunchBreakStart?')
BREAKEND=$(echo "$JSON" | jq  -r --arg region "$markt" '.data.markets[] | select(.id == $region) .lunchBreakEnd?')
if [ "$STATUS" == true ]; then
    if [ -n "$BREAKSTART" ] && [ "$BREAKSTART" != "null" ]; then
        TOOLTIPS="Trading hours: ${OPENTIME} - ${CLOSETIME}
    break: (${BREAKSTART}-${BREAKEND})
    Country: ${COUNTRY}"
    else
        TOOLTIPS="Trading hours: ${OPENTIME} - ${CLOSETIME}
    Country: ${COUNTRY}"
    fi
else
    START=$(echo "$JSON" | jq -r --arg region "$markt" '.data.markets[] | select(.id == $region) .status.nextChange')
    LOCALTIME=$(date --date "$START" "+%a %d %b %y")
    if [[ $BREAKSTART == null ]]; then
        TOOLTIPS="Next open: ${LOCALTIME}
Trading hours: ${OPENTIME} - ${CLOSETIME}
Country: ${COUNTRY}"
    else
        TOOLTIPS="Next open: ${LOCALTIME}
Trading hours: ${OPENTIME} - ${CLOSETIME}
break: ${BREAKSTART}-${BREAKEND}
Country: ${COUNTRY}"
    fi
fi
$EWW_CMD update tooltip-market="${TOOLTIPS}"
$EWW_CMD update market-open="$STATUS"
echo "$STATUS"
