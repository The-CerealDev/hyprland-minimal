#!/bin/bash
# Layout switcher - dwindle, master, monocle

layouts=(dwindle master monocle)

get_layout() {
  hyprctl -j getoption general:layout | jq -r '.str'
}

set_layout() {
  local target="$1"
  hyprctl keyword general:layout "$target" >/dev/null 2>&1
  notify-send -u low "Layout: $target"
}

next_layout() {
  local current="$1"
  for i in "${!layouts[@]}"; do
    if [[ "${layouts[i]}" == "$current" ]]; then
      echo "${layouts[((i + 1) % ${#layouts[@]})]}"
      return
    fi
  done
  echo "${layouts[0]}"
}

current="$(get_layout)"
arg="${1:-toggle}"

case "$arg" in
  toggle|next)
    set_layout "$(next_layout "$current")"
    ;;
  dwindle|master|monocle)
    set_layout "$arg"
    ;;
  *)
    echo "Usage: $0 [toggle|dwindle|master|monocle]"
    exit 1
    ;;
esac
