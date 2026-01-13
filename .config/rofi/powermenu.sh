#!/bin/bash

# Define the options using REAL system icons
# Syntax: "Name \0icon\x1f Icon-Name"
lock="Lock\0icon\x1fsystem-lock-screen"
logout="Logout\0icon\x1fsystem-log-out"
reboot="Reboot\0icon\x1fsystem-reboot"
shutdown="Shutdown\0icon\x1fsystem-shutdown"

# Pipe options into Rofi
# We use 'echo -en' to make sure the icon codes are read correctly
selected_option=$(echo -en "$lock\n$logout\n$reboot\n$shutdown" | rofi -dmenu -i -p "Power")

# Execute the choice (Matching the text)
case "$selected_option" in
    *"Lock")
        loginctl lock-session
        ;;
    *"Logout")
        i3-msg exit
        ;;
    *"Reboot")
        systemctl reboot
        ;;
    *"Shutdown")
        systemctl poweroff
        ;;
esac
