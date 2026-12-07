#!/usr/bin/env bash

WALL_DIR="/mnt/Additional/Wallpapers"
CACHE_DIR="$HOME/.cache/wall-thumbs"
mkdir -p "$CACHE_DIR"

# Generate high-res rounded-corner thumbnails
find "$WALL_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | while read -r img; do
    hash=$(echo -n "$img" | md5sum | cut -d' ' -f1)
    thumb="$CACHE_DIR/$hash.png"
    if [ ! -f "$thumb" ]; then
        magick "${img}" -thumbnail 480x300^ -gravity center -extent 480x300 \
            \( +clone -alpha extract -draw 'fill black polygon 0,0 0,24 24,0 fill white circle 24,24 24,0' \
            \( +clone -flip \) -compose Multiply -composite \
            \( +clone -flop \) -compose Multiply -composite \) \
            -alpha off -compose CopyOpacity -composite "$thumb" 2>/dev/null
    fi
done

# Launch Rofi cover-flow carousel
SELECTED=$(find "$WALL_DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) | sort | while read -r img; do
    hash=$(echo -n "$img" | md5sum | cut -d' ' -f1)
    thumb="$CACHE_DIR/$hash.png"
    if [ -f "$thumb" ]; then
        echo -en "$img\0icon\x1f$thumb\n"
    fi
done | rofi -dmenu -show-icons -hover-select -me-select-entry "" -me-accept-entry "MousePrimary" -theme ~/.config/rofi/wall-carousel.rasi)

[ -z "$SELECTED" ] && exit 0

~/.config/hypr/scripts/set-wall.sh both "$SELECTED"
