#!/usr/bin/env bash

EWW_CMD=$(eww -c ~/.config/eww/clock get EWW_CMD | tr -d '"')

rgb=($(~/.config/eww/clock/scripts/get_text_color.sh))
sleep 0.2
$EWW_CMD update color-red-"${1}"="${rgb[0]}"
$EWW_CMD update color-green-"${1}"="${rgb[1]}"
$EWW_CMD update color-blue-"${1}"="${rgb[2]}"
