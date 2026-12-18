-- Extra autostart (ported from extra.conf)

hl.on("hyprland.start", function()
    hl.exec_cmd("command -v clipsync >/dev/null && clipsync") -- no package provides clipsync yet
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("dunst")
end)
