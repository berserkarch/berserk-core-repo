# Berserk Arch XFCE defaults (berserk-config-xfce).
#
# The edition's xfconf defaults live in /etc/xdg/xdg-berserkarch, not in
# users' homes, so package updates reach every user. In an XFCE session that
# directory goes first in XDG_CONFIG_DIRS: xfconf merges every config
# directory property by property, the first one wins, and a user's own
# setting wins over all of them. startxfce4 keeps this value (adding
# /etc/xdg at the end) and passes it on to D-Bus and systemd. Same layout as
# Xubuntu's /etc/xdg/xdg-xubuntu.
case ":${XDG_CURRENT_DESKTOP}:" in
  *:XFCE:*)
    case ":${XDG_CONFIG_DIRS}:" in
      *:/etc/xdg/xdg-berserkarch:*) ;;
      *) XDG_CONFIG_DIRS="/etc/xdg/xdg-berserkarch${XDG_CONFIG_DIRS:+:$XDG_CONFIG_DIRS}"
         export XDG_CONFIG_DIRS ;;
    esac
    # Qt apps themed by qt5ct/qt6ct (configs in /etc/xdg/qt*ct from
    # berserk-user-config); only a default, one already set is kept
    export QT_QPA_PLATFORMTHEME="${QT_QPA_PLATFORMTHEME:-qt5ct}"
    ;;
esac
