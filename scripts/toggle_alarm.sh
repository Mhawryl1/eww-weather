#!/usr/bin/env bash

process=$(ps aux | pgrep hourglass )

if [[ -z $process ]]; then
    hourglass &
  else 
    hyprctl dispatch togglespecialworkspace alarm
    hyprctl dispatch movewindowpixel 200 200
fi
