#!/bin/bash

# Options
options="Shutdown\nReboot\nLock\nLogout\nSuspend"

# Show Rofi menu
choice=$(echo -e $options | rofi -dmenu -i -p "Power") 

# Act on choice
case "$choice" in
    Shutdown) systemctl poweroff ;;
    Reboot)   systemctl reboot ;;
    Lock)     hyprlock ;;
    Logout)   niri msg action quit -s;; 
    Suspend)  hyprlock | systemctl suspend ;;
esac
