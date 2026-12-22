-- Berserk Arch's system-wide Hyprland config, used by anyone who has no
-- ~/.config/hypr/hyprland.lua of their own. It belongs to the
-- berserk-config-hyprland package: updates replace it, so don't edit it.
--
-- To make your own settings, copy the user file and edit that:
--   install -Dm644 /etc/skel/.config/hypr/hyprland.lua ~/.config/hypr/hyprland.lua

package.path = "/usr/share/berserkarch/configs/hyprland/?.lua;"
            .. "/usr/share/berserkarch/configs/hyprland/?/init.lua;"
            .. package.path

require("berserk")
