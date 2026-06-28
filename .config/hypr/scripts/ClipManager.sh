#!/bin/bash
# Clipboard manager via cliphist + rofi

if pidof rofi > /dev/null; then
  pkill rofi
fi

result=$(rofi -i -dmenu -config "$HOME/.config/rofi/config-clipboard.rasi" < <(cliphist list))

if [[ -n "$result" ]]; then
  cliphist decode <<<"$result" | wl-copy
fi
