# Berserk Arch window-manager editions (berserk-config-wm-common).
#
# Qt apps take their theme from qt5ct/qt6ct (this value selects qt5ct for Qt 5
# apps and qt6ct for Qt 6 apps). Only a default: one already set is kept.
# Skipped where the desktop themes Qt itself: KDE, GNOME, and Hyprland, which
# sets its own in its config (hl.env).
case ":${XDG_CURRENT_DESKTOP}:" in
  *:KDE:* | *:GNOME:* | *:Hyprland:*) ;;
  *) export QT_QPA_PLATFORMTHEME="${QT_QPA_PLATFORMTHEME:-qt5ct}" ;;
esac
