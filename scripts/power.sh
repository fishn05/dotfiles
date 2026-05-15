#!/bin/bash

# Options
options="Shutdown\nReboot\nLock\nLogout\nSuspend"

# Show Rofi menu
choice=$(echo -e $options | rofi -dmenu -i -p "Power") 

# Act on choice
case "$choice" in
    Lock)     swaylock ;;
    Suspend)  loginctl suspend ;; 
    Logout)   swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit' ;;
    Reboot)   loginctl reboot ;;
    Shutdown) loginctl poweroff ;;
esac
