#!/usr/bin/env bash
direction=$1
index=$(eww -c . get cond-card)
if [ "$direction" == "minus" ]; then
eww -c . update card-increase=false
  if [ "$index" -gt 0 ]; then
     index=$((index-1))
     eww -c . update cond-card="$index"
  else 
     eww -c . update cond-card=3
  fi
  else 
   eww -c . update card-increase=true
  if [ "$index" -lt 3 ]; then
     index=$((index+1))
     eww -c . update cond-card="$index"
  else 
     eww -c . update cond-card=0
  fi
fi
