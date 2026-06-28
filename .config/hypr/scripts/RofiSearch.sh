#!/bin/bash
# Web search via rofi

if pidof rofi > /dev/null; then
  pkill rofi
fi

query=$(rofi -dmenu -p "Search")
if [[ -n "$query" ]]; then
  xdg-open "https://www.google.com/search?q=$query"
fi
