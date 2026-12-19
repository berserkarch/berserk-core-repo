-- Extra autostart (ported from extra.conf)

-- Notifications and clipboard history come from Berserker (no dunst or
-- cliphist).
hl.on("hyprland.start", function()
    hl.exec_cmd("command -v clipsync >/dev/null && clipsync") -- no package provides clipsync yet
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)
