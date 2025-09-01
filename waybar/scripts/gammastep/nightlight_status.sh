#!/bin/bash

PID_FILE="$HOME/.config/waybar/scripts/gammastep/gammastep.pid"

if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
    echo '{"text": "󱩌", "alt": "activated", "class": "activated"}'
else
    echo '{"text": "󱩍", "alt": "deactivated", "class": "deactivated"}'
fi

