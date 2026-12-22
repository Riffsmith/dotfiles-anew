#!/bin/bash
# Get list of available networks
nmcli -f SSID,SECURITY,SIGNAL device wifi list | tail -n +2 | \
    wofi --dmenu --prompt "Select WiFi" | \
    awk '{print $1}' | \
    xargs -I {} nmcli device wifi connect "{}"
