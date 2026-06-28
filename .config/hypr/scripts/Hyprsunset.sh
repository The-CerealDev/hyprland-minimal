#!/bin/bash
# Night light toggle via hyprsunset

STATE_FILE="$HOME/.cache/.hyprsunset_state"
TARGET_TEMP="${HYPRSUNSET_TEMP:-4500}"

ensure_state() {
  [[ -f "$STATE_FILE" ]] || echo "off" > "$STATE_FILE"
}

toggle() {
  ensure_state
  local state=$(cat "$STATE_FILE")

  if pgrep -x hyprsunset >/dev/null 2>&1; then
    pkill -x hyprsunset || true
    sleep 0.2
  fi

  if [[ "$state" == "on" ]]; then
    echo off > "$STATE_FILE"
    notify-send -u low "Night light: Off"
  else
    nohup hyprsunset -t "$TARGET_TEMP" >/dev/null 2>&1 &
    echo on > "$STATE_FILE"
    notify-send -u low "Night light: On (${TARGET_TEMP}K)"
  fi
}

init() {
  ensure_state
  local state=$(cat "$STATE_FILE")
  if [[ "$state" == "on" ]] && command -v hyprsunset >/dev/null 2>&1; then
    nohup hyprsunset -t "$TARGET_TEMP" >/dev/null 2>&1 &
  fi
}

case "${1:-}" in
  toggle) toggle ;;
  init) init ;;
  *) echo "Usage: $0 [toggle|init]" ;;
esac
