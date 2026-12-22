-- Runs once when Hyprland starts, not on config reload
hl.on("hyprland.start", function()
    hl.exec_cmd("uwsm app -- hypridle")
    hl.exec_cmd("uwsm app -- waybar")
    hl.exec_cmd("uwsm app -- awww-daemon") -- swww was renamed to awww
    -- Set the wallpaper explicitly: awww's own cache is per version, so it is empty after an update
    hl.exec_cmd([[for i in $(seq 50); do awww query && break; sleep 0.1; done; awww img --transition-type none "$HOME/.config/hypr/current_wallpaper"]])
    hl.exec_cmd("uwsm app -- swaync")
    hl.exec_cmd("uwsm app -- swaync-client -df")
    hl.exec_cmd("uwsm app -- pactl set-sink-mute @DEFAULT_SINK@ 0")

    hl.exec_cmd("uwsm app -- wl-paste --type text --watch cliphist store")
    hl.exec_cmd("uwsm app -- wl-paste --type image --watch cliphist store")
end)
