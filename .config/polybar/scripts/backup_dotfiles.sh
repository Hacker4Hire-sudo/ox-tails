#!/bin/bash

# --- CONFIGURATION ---
# 1. Where to store the backups
BACKUP_DIR="$HOME/Backups/Dotfiles"
mkdir -p "$BACKUP_DIR"

# 2. Timestamp for unique filenames
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M")
FILENAME="dotfiles_$TIMESTAMP.tar.gz"

# 3. Create the archive
# We are backing up the specific folders for your i3/rice setup
# -C changes directory to HOME so the archive paths are relative (cleaner)
tar -czf "$BACKUP_DIR/$FILENAME" -C "$HOME" \
    .config/i3 \
    .config/polybar \
    .config/picom \
    .config/alacritty \
    .config/rofi \
    .config/dunst \
    .bashrc \
    .zshrc \
    .Xresources

# 4. Notify you it's done (using Dunst)
notify-send "Backup Successful" "Saved to: ~/Backups/Dotfiles/$FILENAME"
