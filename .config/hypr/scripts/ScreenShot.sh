#!/bin/bash
# Screenshot via hyprshot

dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"

case "$1" in
  --now)
    hyprshot -m region -o "$dir"
    ;;
  --area)
    hyprshot -m region -o "$dir"
    ;;
  --active)
    hyprshot -m window -o "$dir"
    ;;
  --window)
    hyprshot -m window -o "$dir"
    ;;
  *)
    echo "Usage: $0 [--now|--area|--active|--window]"
    ;;
esac
