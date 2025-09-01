#!/bin/bash

# Default temps
neutral_temp=6500
warm_temp=4800

if pgrep gammastep >/dev/null; then
    pkill gammastep
    notify-send -t 3000 "Night Light Off"
else
    gammastep -O "$warm_temp" &
    notify-send -t 3000 "Night Light On"
fi
