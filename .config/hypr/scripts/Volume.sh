#!/bin/bash
# Volume control

iDIR="$HOME/.config/swaync/icons"

get_icon() {
  if [[ "$(pamixer --get-mute)" == "true" ]]; then
    echo "$iDIR/volume-mute.png"
    return
  fi
  local vol=$(pamixer --get-volume)
  if [[ "$vol" -le 30 ]]; then
    echo "$iDIR/volume-low.png"
  elif [[ "$vol" -le 60 ]]; then
    echo "$iDIR/volume-mid.png"
  else
    echo "$iDIR/volume-high.png"
  fi
}

notify_user() {
  local vol=$(pamixer --get-volume)
  local muted=$(pamixer --get-mute)
  if [[ "$muted" == "true" || "$vol" -eq 0 ]]; then
    notify-send -u low -i "$iDIR/volume-mute.png" "Volume: Muted"
  else
    notify-send -u low -i "$(get_icon)" "Volume: ${vol}%"
  fi
}

case "$1" in
  --inc)
    pamixer -i 5 --allow-boost --set-limit 150 && notify_user
    ;;
  --dec)
    pamixer -d 5 && notify_user
    ;;
  --inc-precise)
    pamixer -i 1 --allow-boost --set-limit 150 && notify_user
    ;;
  --dec-precise)
    pamixer -d 1 && notify_user
    ;;
  --toggle)
    pamixer -t && notify_user
    ;;
  --toggle-mic)
    pamixer --default-source -t
    if [[ "$(pamixer --default-source --get-mute)" == "true" ]]; then
      notify-send -u low "Mic: Muted"
    else
      notify-send -u low "Mic: On"
    fi
    ;;
  *)
    echo "Usage: $0 [--inc|--dec|--toggle|--toggle-mic]"
    ;;
esac
