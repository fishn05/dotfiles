#!/bin/bash

options="wifi (nmtui)\nbluetooth (bluetui)\nvolume (pavucontrol)\nmonitor (btop)"

choice=$(echo -e "$options" | dmenu -i -p "connections:" -fn 'Iosevka Nerd Font-11' -nb '#080808' -nf '#bdbdbd' -sb '#bdbdbd' -sf '#080808')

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

choice=$(echo -e "$options" | dmenu -i -p "power:" -fn 'Iosevka Nerd Font-11' -nb '#080808' -nf '#bdbdbd' -sb '#bdbdbd' -sf '#080808')

case "$choice" in
    Lock)     /home/charles/.config/scripts/lock.sh ;;
    Suspend)  loginctl suspend ;;
    Logout)   i3-msg exit ;;
    Reboot)   loginctl reboot ;;
    Shutdown) loginctl poweroff ;;
esac
