#!/usr/bin/env bash
TARGET="$1"
FILE="$2"

[ -z "$FILE" ] && exit 1

# Ensure awww-daemon is running
pgrep -x awww-daemon >/dev/null || awww-daemon &

if [ "$TARGET" = "both" ] || [ "$TARGET" = "DP-3" ]; then
    awww img -o DP-3 "$FILE" --resize crop --transition-type grow --transition-pos center --transition-fps 165
fi

if [ "$TARGET" = "both" ] || [ "$TARGET" = "HDMI-A-1" ]; then
    awww img -o HDMI-A-1 "$FILE" --resize crop --transition-type grow --transition-pos center --transition-fps 60
fi
