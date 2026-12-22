#!/usr/bin/env bash
# ~/.config/hypr/scripts/sunshine-start.sh
#
# Creates a persistent headless (virtual) output for Sunshine, then launches
# Sunshine so it captures that output for the whole Hyprland session.
#
# Wire into Hyprland by adding to conf/autostart.lua (hyprland.start hook):
#     hl.exec_cmd("sh ~/.config/hypr/scripts/sunshine-start.sh")
#
# Sunshine reads output_name once at startup and caches it for the process
# lifetime, so the headless monitor MUST exist and be named in sunshine.conf
# before Sunshine starts.

set -euo pipefail

# --- EDIT THESE to match your laptop's internal display (`hyprctl monitors`) ---
# Set HEADLESS_RES to your laptop's resolution/refresh only if you want games
# rendered at the laptop's native resolution. Otherwise any mode works (e.g.
# 1920x1080@60). The headless output is a separate virtual display.
HEADLESS_RES="1366x768@60"
HEADLESS_POS="9999x0"          # off-screen right; won't disturb your layout
HEADLESS_NAME="HEADLESS-1"
HEADLESS_SCALE="1"

SUN_CONF_DIR="$HOME/.config/sunshine"
SUN_CONF="$SUN_CONF_DIR/sunshine.conf"
mkdir -p "$SUN_CONF_DIR"

# Create (or update/reuse) the headless monitor before Sunshine starts.
# Hyprland Lua config requires hyprctl eval instead of keyword.
# All string values must be quoted for the Lua parser.
hyprctl eval "monitor = \"${HEADLESS_NAME}\",\"${HEADLESS_RES}\",\"${HEADLESS_POS}\",${HEADLESS_SCALE}"

# Tell Sunshine which output to capture (must be set before Sunshine launches).
if [ -f "$SUN_CONF" ]; then
    grep -v '^[[:space:]]*output_name[[:space:]]*=' "$SUN_CONF" > "${SUN_CONF}.tmp" || true
    mv "${SUN_CONF}.tmp" "$SUN_CONF"
fi
printf 'output_name = %s\n' "$HEADLESS_NAME" >> "$SUN_CONF"

# Replace this shell with Sunshine so it runs for the session.
exec sunshine
