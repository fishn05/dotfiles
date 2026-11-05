#!/bin/bash

options="Shutdown\nReboot\nLock\nLogout\nSuspend"

choice=$(echo -e "$options" | dmenu -i -p "power:" -fn 'Iosevka Nerd Font-11' -nb '#080808' -nf '#bdbdbd' -sb '#bdbdbd' -sf '#080808')

case "$choice" in
    Lock)     /home/charles/.config/scripts/lock.sh ;;
    Suspend)  loginctl suspend ;;
    Logout)   i3-msg exit ;;
    Reboot)   loginctl reboot ;;
    Shutdown) loginctl poweroff ;;
esac
