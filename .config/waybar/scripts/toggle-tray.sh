#!/bin/bash

STATE_FILE="$HOME/.cache/waybar-tray-hidden"

if [ -f "$STATE_FILE" ]; then
    rm "$STATE_FILE"
else
    touch "$STATE_FILE"
fi
