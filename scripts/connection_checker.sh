#!/usr/bin/env bash
EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')

prevState=$($EWW_CMD get connected)
if ping -c 1 -W 1  "www.google.com"  > /dev/null 2>&1; then
    echo false
  else 
    echo true
fi
if [ "$prevState" == true ]; then
    ./scripts/get_geolocation.sh
    ./scripts/update_city.sh
fi

