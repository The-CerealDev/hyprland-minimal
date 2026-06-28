#!/bin/bash
# Media controls via playerctl

music_icon="$HOME/.config/swaync/icons/music.png"

show_notification() {
  local status=$(playerctl status 2>/dev/null)
  if [[ "$status" == "Playing" ]]; then
    local title=$(playerctl metadata title 2>/dev/null)
    local artist=$(playerctl metadata artist 2>/dev/null)
    notify-send -u low -i "$music_icon" "Now Playing:" "$title - $artist"
  elif [[ "$status" == "Paused" ]]; then
    notify-send -u low -i "$music_icon" "Playback: Paused"
  fi
}

case "$1" in
  --nxt)
    playerctl next && show_notification
    ;;
  --prv)
    playerctl previous && show_notification
    ;;
  --pause)
    playerctl play-pause && sleep 0.1 && show_notification
    ;;
  --stop)
    playerctl stop && notify-send -u low "Playback: Stopped"
    ;;
  *)
    echo "Usage: $0 [--nxt|--prv|--pause|--stop]"
    ;;
esac
