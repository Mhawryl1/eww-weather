#!/usr/bin/env bash
hex=$(grep '$surface_tint:' ~/.config/eww/clock/colors.scss | sed 's/.*: #*//;s/;.*//')
rgb=$(printf '%d %d %d' "0x${hex:0:2}" "0x${hex:2:2}" "0x${hex:4:2}")
echo "$rgb"
