#!/bin/bash

# === CONFIG ===
WALLPAPER_DIR="$HOME/Pictures/wallpapers"
SYMLINK_PATH="$HOME/.config/hypr/current_wallpaper"

cd "$WALLPAPER_DIR" || exit 1
IFS=$'\n'

# === GET WALLPAPERS SORTED BY NEWEST ===
mapfile -t WALLS < <(
    find . -maxdepth 1 -type f \( \
        -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.gif" \
    \) -printf "%T@ %f\n" | sort -nr | cut -d' ' -f2-
)

# === ROFI ICON PREVIEW ===
SELECTED_WALL=$(for a in "${WALLS[@]}"; do
    printf "%s\0icon\x1f%s/%s\n" "$a" "$WALLPAPER_DIR" "$a"
done | rofi -dmenu -p "Wallpaper")

[ -z "$SELECTED_WALL" ] && exit 1
SELECTED_PATH="$WALLPAPER_DIR/$SELECTED_WALL"

# === SET WALLPAPER WITH SMOOTH TRANSITION ===
swww img "$SELECTED_PATH" \
  --transition-type grow \
  --transition-duration 1 \
  --transition-fps 60
