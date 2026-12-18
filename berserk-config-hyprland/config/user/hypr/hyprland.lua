-- Hyprland config (Lua, Hyprland >= 0.57)
--
-- The BerserkArch defaults live in /usr/share/berserkarch/configs/hyprland/
-- and are updated by the berserk-config-hyprland package. This file is yours:
-- package updates never change it. Add your changes below the require line;
-- anything set here overrides the defaults.

package.path = "/usr/share/berserkarch/configs/hyprland/?.lua;"
            .. "/usr/share/berserkarch/configs/hyprland/?/init.lua;"
            .. package.path

require("berserk") -- BerserkArch defaults


-----------------------
---- YOUR SETTINGS ----
-----------------------

-- Examples (remove the leading "--" to use them):
--
-- Change an option:
-- hl.config({ general = { gaps_out = 10 } })
--
-- Change a default keybind (unbind it first, then bind your own):
-- hl.unbind("SUPER + Return")
-- hl.bind("SUPER + Return", hl.dsp.exec_cmd("alacritty"), { desc = "[Apps] Terminal" })
--
-- Start something at login:
-- hl.on("hyprland.start", function()
--     hl.exec_cmd("nm-applet")
-- end)
--
-- Wiki: https://wiki.hypr.land/configuring/
