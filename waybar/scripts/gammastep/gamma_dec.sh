#!/bin/bash
source ~/.config/waybar/scripts/gammastep/default_temp.sh

if pgrep gammastep >/dev/null; then
    current_temp=$((default_temp - 200))
    if (( current_temp < 4800 )); then
        notify-send -t 700 "Temp can't go below 4800K."
    else
        pkill gammastep
        gammastep -O "$current_temp" &
        notify-send -t 700 "Temp $current_temp K"
        echo "default_temp=$current_temp" > ~/.config/waybar/scripts/gammastep/default_temp.sh
    fi
else
    default_temp=4800
    gammastep -O "$default_temp" &
    notify-send -t 700 "RedGlow Started (4800K)"
    echo "default_temp=$default_temp" > ~/.config/waybar/scripts/gammastep/default_temp.sh
fi
