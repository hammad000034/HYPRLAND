#!/usr/bin/env bash

WALL_DIR="/mnt/Additional/Wallpapers"
CACHE_DIR="$HOME/.cache/wall-thumbs"
mkdir -p "$CACHE_DIR"

# Detect ImageMagick binary if installed
IM_CMD=""
if command -v magick >/dev/null 2>&1; then
    IM_CMD="magick"
elif command -v convert >/dev/null 2>&1; then
    IM_CMD="convert"
fi

# Generate rounded-corner thumbnails when ImageMagick is present
if [ -n "$IM_CMD" ]; then
    find -L "$WALL_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | while read -r img; do
        hash=$(echo -n "$img" | md5sum | cut -d' ' -f1)
        thumb="$CACHE_DIR/$hash.png"
        if [ ! -f "$thumb" ]; then
            "$IM_CMD" "${img}[0]" -thumbnail 480x300^ -gravity center -extent 480x300 \
                \( +clone -alpha extract -draw 'fill black polygon 0,0 0,28 28,0 fill white circle 28,28 28,0' \
                \( +clone -flip \) -compose Multiply -composite \
                \( +clone -flop \) -compose Multiply -composite \) \
                -alpha off -compose CopyOpacity -composite "$thumb" 2>/dev/null
        fi
    done
fi

# Step 1: Pick the wallpaper
CHOICE=$(find -L "$WALL_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | sort | while read -r img; do
    hash=$(echo -n "$img" | md5sum | cut -d' ' -f1)
    thumb="$CACHE_DIR/$hash.png"
    name=$(basename "$img")
    if [ -f "$thumb" ]; then
        echo -en "$name\0icon\x1f$thumb\n"
    else
        echo -en "$name\0icon\x1f$img\n"
    fi
done | rofi -dmenu -i -p "  Wallpaper" -show-icons -hover-select -me-select-entry "" -me-accept-entry "MousePrimary" -theme ~/.config/rofi/wall-picker.rasi)

[ -z "$CHOICE" ] && exit 0

SELECTED="$WALL_DIR/$CHOICE"
[ ! -f "$SELECTED" ] && exit 0

# Step 2: Pick the target monitor
MONITOR_CHOICE=$(printf "    Both Monitors\n    DP-3 (165Hz)\n    HDMI-A-1 (60Hz)" | \
    rofi -dmenu -p "Apply To" -hover-select -me-select-entry "" -me-accept-entry "MousePrimary" -theme ~/.config/rofi/monitor-select.rasi)

[ -z "$MONITOR_CHOICE" ] && exit 0

case "$MONITOR_CHOICE" in
    *"Both"*)     TARGET="both" ;;
    *"DP-3"*)     TARGET="DP-3" ;;
    *"HDMI-A-1"*) TARGET="HDMI-A-1" ;;
    *)            exit 0 ;;
esac

~/.config/hypr/scripts/set-wall.sh "$TARGET" "$SELECTED"
