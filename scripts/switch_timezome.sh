#!/usr/bin/env bash

zone=$(eww -c . get time-zone)
if [[ $zone -gt 2 ]]; then
  eww -c . update time-zone=0
else
  zone=$((zone + 1))
  eww -c . update time-zone=$zone
fi
