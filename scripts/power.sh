#!/bin/bash

# Options
options="Shutdown\nReboot\nLock\nLogout\nSuspend"

# Show Rofi menu
choice=$(echo -e $options | rofi -dmenu -i -p "Power") 

# Act on choice
case "$choice" in
    Lock)     swaylock ;;
    Suspend)  loginctl suspend ;; 
    Logout)   niri msg action quit ;;
    Reboot)   loginctl reboot ;;
    Shutdown) loginctl poweroff ;;
esac
