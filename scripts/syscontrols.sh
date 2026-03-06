#!/bin/bash

choice=$(printf "wifi (nmtui)\nbluetooth (bluetui)\nvolume (pavucontrol)\nmonitor (btop)" | \
    rofi -dmenu \
         -matching fuzzy \
         -i \
         -p "Connections")

case "$choice" in
    wifi*)
        kitty --title nmtui-float -e nmtui
        ;;
    bluetooth*)
        kitty --title bluetui-float -e bluetui
        ;;
    volume*)
        pavucontrol
        ;;
    monitor*)
        kitty --title btop-float -e btop
        ;;
esac
