#!/usr/bin/env bash

EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')

IND=$($EWW_CMD get indices | jq --unbuffered -r 'select(.data?.s=="SPX" and .data?.chp!=null) | .data.chp')
echo "IND: $IND"
$EWW_CMD update indices-2="$IND"
