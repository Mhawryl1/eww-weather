#!/usr/bin/env bash

EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')
sleep 0.2
$EWW_CMD update color-red-"${1}"=255 
$EWW_CMD update color-green-"${1}"=255
$EWW_CMD update color-blue-"${1}"=255
