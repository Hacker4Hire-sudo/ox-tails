#!/bin/bash

echo "Installing dependencies for i3 environment on Mint..."
sudo apt update
sudo apt install -y i3 i3-wm rofi polybar feh fonts-font-awesome papirus-icon-theme lxappearance

mkdir -p $HOME/.config
mkdir -p $HOME/Pictures/wallpapers

echo "Restoring configurations..."
cp -r ./.config/i3 $HOME/.config/
cp -r ./.config/polybar $HOME/.config/
cp -r ./.config/rofi $HOME/.config/

if [ -d "./wallpapers" ]; then
    cp -r ./wallpapers/* $HOME/Pictures/wallpapers/
fi

chmod +x $HOME/.config/polybar/launch.sh 2>/dev/null

echo "--------------------------------------------------------"
echo "Done! Please log out and select i3 session."
echo "NOTE: You may need to edit ~/.config/polybar/config.ini"
echo "to match your new Ethernet/Wifi Interface names."
echo "--------------------------------------------------------"
