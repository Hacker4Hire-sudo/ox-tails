#!/bin/bash

# 1. Your Favorites List (Name:Path)
declare -a configs=(
    "i3 Config:~/.config/i3/config"
    "Polybar Config:~/.config/polybar/config.ini"
    "Picom Config:~/.config/picom/picom.conf"
    "Alacritty Config:~/.config/alacritty/alacritty.toml"
    "Bashrc:~/.bashrc"
    "Zshrc:~/.zshrc"
    "Xresources:~/.Xresources"
    "Rofi Theme:~/.config/rofi/config.rasi"
    "Dunst Config:~/.config/dunst/dunstrc"
    "Polybar Launch:~/.config/polybar/launch.sh"
)

# 2. Build the menu options
menu_list=$(printf "%s\n" "${configs[@]}" | cut -d':' -f1)
menu_list="$menu_list\n>> Search All Files"
menu_list="$menu_list\n>> Backup Configs Now"  # <--- Add this line

# 3. Show the menu
choice=$(echo -e "$menu_list" | rofi -dmenu -i -p "Action:")

# 4. Logic
if [ "$choice" == ">> Search All Files" ]; then
    # ... existing search logic ...
    file=$(find ~/.config -type f -not -path '*/.*' | rofi -dmenu -i -p "Find File:")
    [ -n "$file" ] && geany "$file" &

elif [ "$choice" == ">> Backup Configs Now" ]; then
    # Run the backup script we just made
    ~/.config/polybar/scripts/backup_dotfiles.sh &

elif [ -n "$choice" ]; then
    # ... existing edit logic ...
    path=$(printf "%s\n" "${configs[@]}" | grep "^$choice:" | cut -d':' -f2)
    path="${path/#\~/$HOME}"
    geany "$path" &
fi
