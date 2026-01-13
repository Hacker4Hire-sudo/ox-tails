#!/bin/bash

# Location of backups
BACKUP_DIR="$HOME/Backups/Dotfiles"

# Find the most recent backup file (sorts by time, takes the top one)
LATEST_BACKUP=$(ls -t "$BACKUP_DIR"/*.tar.gz 2>/dev/null | head -n1)

# Check if a backup actually exists
if [ -z "$LATEST_BACKUP" ]; then
    echo "❌ No backup files found in $BACKUP_DIR"
    read -p "Press Enter to exit..."
    exit 1
fi

echo "=========================================="
echo "⚠️  WARNING: CONFIG RESTORE"
echo "=========================================="
echo "This will OVERWRITE your current settings with:"
echo "📁 $LATEST_BACKUP"
echo ""
echo "Files to be replaced: i3, Polybar, Alacritty, Picom, Shells, etc."
echo ""
read -p "Are you sure you want to proceed? (y/n): " -n 1 -r
echo    # move to a new line

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo ""
    echo "♻️  Restoring files..."
    
    # Extract to Home directory
    tar -xzf "$LATEST_BACKUP" -C "$HOME"
    
    echo "✅ Restore Complete."
    
    # Try to reload i3 if we are in a graphical session
    if pgrep -x "i3" > /dev/null; then
        echo "🔄 Reloading i3..."
        i3-msg reload
    fi
    
else
    echo ""
    echo "🚫 Cancelled. Nothing was changed."
fi

echo ""
read -p "Press Enter to close..."
