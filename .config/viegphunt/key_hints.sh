
#!/usr/bin/env bash

if pidof yad > /dev/null; then
    pkill yad
fi

yad --center --title="Keybinding Hints" --no-buttons --list \
    --column=Key: --column="" --column=Description: \
    --timeout-indicator=bottom \
"  =   "          "        "  "SUPER KEY (Windows Key Button)" \
"" "" "" \
"  Shift H"              "        "  "Show keybinding hints" \
"  Q"          "        "  "Open terminal" \
"  E"              "        "  "Open file manager" \
"  B"              "        "  "Open browser" \
"" "" "" \
"  Shift Ctrl Esc" "        "  "Exit Hyprland" \
"  Q"              "        "  "Close active window" \
"  X"        "        "  "Kill active window by PID" \
"" "" "" \
"  F"              "        "  "Toggle floating" \
"  P"              "        "  "Toggle pseudo (dwindle)" \
"  J"              "        "  "Toggle split (dwindle)" \
"" "" "" \
"  Esc"              "        "  "Lock screen" \
"  R"         "        "  "App launcher" \
"  ."              "        "  "Emoji selector" \
"  V"              "        "  "Clipboard manager" \
"  W"              "        "  "Choose wallpaper" \
"  Shift W"        "        "  "Random wallpaper" \
"  Shift S"        "        "  "Screenshot (region)" \
"" "" "" \
"  [1 -> 0]"       "        "  "Switch workspace 1-10" \
"  Shift [1 -> 0]" "        "  "Move window to workspace 1-10" \
"" "" "" \
"More Keybinding"   "        "  "$HOME/.config/hypr/conf/keybinding.conf" \
"" "" "" \
"─── TMUX ─────────────────" "" "" \
"Ctrl + s"          "        "  "tmux prefix key" \
"" "" "" \
"Ctrl + s  r"       "        "  "Reload tmux config" \
"" "" "" \
"Ctrl + s  N"       "        "  "New window (current path)" \
"Ctrl + s  W"       "        "  "Rename current window" \
"Ctrl + s  Q"       "        "  "Kill current window (confirm)" \
"" "" "" \
"Ctrl + s  ]"       "        "  "Next window" \
"Ctrl + s  ["       "        "  "Previous window" \
"Ctrl + s  Tab"     "        "  "Last active window" \
"Ctrl + s  T"       "        "  "Window / session tree" \
"" "" "" \
"Ctrl + s  H"       "        "  "Split pane vertically" \
"Ctrl + s  V"       "        "  "Split pane horizontally" \
"" "" "" \
"Ctrl + s  h"       "        "  "Pane left" \
"Ctrl + s  j"       "        "  "Pane down" \
"Ctrl + s  k"       "        "  "Pane up" \
"Ctrl + s  l"       "        "  "Pane right" \
"" "" "" \
"Ctrl + s  S"       "        "  "Rename tmux session"
