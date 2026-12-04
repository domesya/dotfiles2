#!/bin/sh

STEP="5%"

PATH="$PATH:$HOME/.local/bin"

if command -v wpctl >/dev/null 2>&1; then
  wpctl set-volume @DEFAULT_AUDIO_SINK@ "${STEP}+"
  VOL_FLOAT="$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $2}')"
  VOL="$(awk -v v="$VOL_FLOAT" 'BEGIN { printf "%d", v * 100 + 0.5 }')"
  MUTED="$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q '\[MUTED\]' && echo 1 || echo 0)"
elif command -v pactl >/dev/null 2>&1; then
  pactl set-sink-volume @DEFAULT_SINK@ "+${STEP}"
  VOL="$(pactl get-sink-volume @DEFAULT_SINK@ | grep -oE '[0-9]+%' | head -n1 | tr -d '%')"
  MUTED="$(pactl get-sink-mute @DEFAULT_SINK@ | grep -q 'yes' && echo 1 || echo 0)"
else
  dunstify -u critical "Volume Error" "Neither wpctl nor pactl is available"
  exit 1
fi

[ -z "$VOL" ] && VOL=0

if [ "$MUTED" -eq 1 ]; then
  dunstify -a "volume" -u normal -r 9910 -h "int:value:${VOL}" "Volume" "Muted (${VOL}%)"
else
  dunstify -a "volume" -u normal -r 9910 -h "int:value:${VOL}" "Volume" "${VOL}%"
fi
