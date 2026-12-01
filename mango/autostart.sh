#!/bin/sh

awww-daemon &
awww img "/home/charles/Pictures/wallpapers/woman.png"

/home/charles/.local/bin/mangobar -c /home/charles/.config/mango/mangobar.jsonc &

# Keep Flameshot available in the tray and use native Wayland windows.
pgrep -x flameshot >/dev/null || env QT_QPA_PLATFORM=wayland flameshot &
