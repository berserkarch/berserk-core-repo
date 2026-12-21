# Berserk Arch session defaults (berserk-user-config), for every edition.
#
# Sourced by /etc/profile, which SDDM runs for every X11 and Wayland session
# and which login shells (tty, SSH) read too. Each value is only a default:
# one already set is kept, and one you export in ~/.profile, ~/.zprofile or
# your desktop's own settings wins. /etc/environment is left to pam and the
# admin.
#
# Per-edition values live with their edition: QT_QPA_PLATFORMTHEME in
# berserk-config-wm-common (dwm, i3) and berserk-config-xfce; Hyprland sets
# its own in its config (hl.env).

export EDITOR="${EDITOR:-vim}"
export BROWSER="${BROWSER:-firefox}"
export GTK_THEME="${GTK_THEME:-BerserkDark-blue}"
export XCURSOR_THEME="${XCURSOR_THEME:-Sunity-cursors}"

# Berserk Arch's helper scripts
append_path '/usr/share/berserkarch/scripts'
export PATH
