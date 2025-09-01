#!/bin/sh
file=~/Pictures/Screenshots/screenshot-$(date +%Y-%m-%d-%H%M%S).png

# Take screenshot of selected area
grim -g "$(slurp)" "$file"

# Open in swappy for editing
swappy -f "$file" &

# Show notification
notify-send "Screenshot taken" "Saved to $file and opened in Swappy"