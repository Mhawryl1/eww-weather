#!/usr/bin/env bash

EWW_CMD=$(eww -c . get EWW_CMD | tr -d '"')

$EWW_CMD update hover-state='true'

rotation=$($EWW_CMD get sun-rotation)

while [[ $($EWW_CMD get hover-state) == true ]]; do
    rotation=$((rotation+1))
    if [ $rotation -gt 100  ]; then
        rotation=0
    fi
    $EWW_CMD update sun-rotation=$rotation
    sleep 0.01
done
