#!/usr/bin/env bash
TARGET="$1"
FILE="$2"

if [ "$TARGET" = "both" ] || [ "$TARGET" = "DP-3" ]; then
    awww img -o DP-3 "$FILE" --resize crop --transition-type grow --transition-pos center --transition-fps 165
fi

if [ "$TARGET" = "both" ] || [ "$TARGET" = "HDMI-A-1" ]; then
    awww img -o HDMI-A-1 "$FILE" --resize crop --transition-type grow --transition-pos center --transition-fps 60
fi

