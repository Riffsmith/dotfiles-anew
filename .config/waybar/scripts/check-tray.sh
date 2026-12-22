#!/bin/bash
STATE_FILE="$HOME/.cache/waybar-tray-hidden"

if [ -f "$STATE_FILE" ]; then
    echo '{"class": "hidden"}'
else
    echo '{"class": "visible"}'
fi
