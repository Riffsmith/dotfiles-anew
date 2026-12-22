--  █████╗ ██╗   ██╗████████╗ ██████╗ ███████╗████████╗ █████╗ ██████╗ ████████╗
-- ██╔══██╗██║   ██║╚══██╔══╝██╔═══██╗██╔════╝╚══██╔══╝██╔══██╗██╔══██╗╚══██╔══╝
-- ███████║██║   ██║   ██║   ██║   ██║███████║   ██║   ███████║██████╔╝   ██║
-- ██╔══██║██║   ██║   ██║   ██║   ██║╚════██║   ██║   ██╔══██║██╔══██╗   ██║
-- ██║  ██║╚██████╔╝   ██║   ╚██████╔╝███████║   ██║   ██║  ██║██║  ██║   ██║
-- ╚═╝  ╚═╝ ╚═════╝    ╚═╝    ╚═════╝ ╚══════╝   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝
------------------------------------------------------------------------------



hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")
    hl.exec_cmd("sh -c 'awww-daemon & sleep 0.5 & awww init'")
    hl.exec_cmd("nm-applet --indicator")

    -- Setup fcitx5
    -- (the five exec-once=export VAR=val lines that were here have been moved to
    -- environment.lua, where they are now hl.env() calls. As exec-once=export
    -- they were silently no-op because the disposable shell that ran the export
    -- immediately exited. See environment.lua.)
    -- The actual fcitx5 daemon start remains here:
    hl.exec_cmd("fcitx5")

    -- Setup screen sharing
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Setup clipboard
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Setup themes
    hl.exec_cmd("~/.config/viegphunt/gtkthemes.sh")

    -- policy for easy mounting to access windows volumes
    hl.exec_cmd("sh -c '/usr/bin/lxqt-policykit-agent &'")

    hl.exec_cmd("gammastep")

    --kde
    hl.exec_cmd("kdeconnectd")
    hl.exec_cmd("kdeconnect-indicator")

    -- Sunshine headless output for remote desktop.
    -- Creates HEADLESS-1 before Sunshine starts and writes its name to
    -- ~/.config/sunshine/sunshine.conf so Sunshine captures the virtual output.
    hl.exec_cmd("sh ~/.config/hypr/scripts/sunshine-start.sh")
end)
