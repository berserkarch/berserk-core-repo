# Configs that can't follow package updates

Most of this package's defaults are installed system-wide and read under
the user's own settings, so a package upgrade reaches every user:

| Config | Defaults installed in | User's file |
|---|---|---|
| i3 | `/usr/share/berserkarch/configs/i3/` | `~/.config/i3/config` includes it |
| picom | `/usr/share/berserkarch/configs/picom/picom.conf` | `~/.config/picom.conf` `@include`s it |
| GTK 3 / 4 | `/etc/xdg/gtk-{3,4}.0/settings.ini` | `~/.config/gtk-{3,4}.0/settings.ini` overrides key by key (optional) |
| dconf | `/etc/dconf/db/local.d/` (system db) | user db overrides key by key |

The files below can't work that way. They're copied into `/etc/skel` and so
only reach new users; existing users need them updated in their home
(a job for `btweak`).

| File (in the home) | Why it has to be a copy | Tested |
|---|---|---|
| `~/.config/qt5ct/qt5ct.conf`, `~/.config/qt6ct/qt6ct.conf` | qt5ct/qt6ct only read the user's file: no system path, no include. A symlink to a system file doesn't work either: Qt follows the link when saving, so changes made in qt5ct/qt6ct fail silently against the root-owned file. (`/etc/xdg/qt5ct` and `/etc/xdg/qt6ct` from berserk-user-config are never read.) | strace of qt5ct/qt6ct; QSettings write through a symlink |
| `~/.config/xsettingsd/xsettingsd.conf` | xsettingsd uses the user's file *or* `$XDG_CONFIG_DIRS/xsettingsd/xsettingsd.conf`, never both: no merge, no include, and a key set twice is a parse error. A system default works only while the user has no file of their own (and only when `XDG_CONFIG_DIRS` is set: xsettingsd doesn't assume `/etc/xdg`, so the i3 autostart sets it); nwg-look writes a complete one when the theme is changed. | xsettingsd on a test X display |
| `~/.gtkrc-2.0` | GTK 2 supports `include`, but gtk2 isn't installed by default (blackarch only), so it's left as a copy. | not tested |
| `~/.config/nwg-look/config` | nwg-look's own preferences (what it exports), not theme settings. | n/a |

Notes for updating existing users:

- On X11, values published by xsettingsd win over GTK's `settings.ini`, so
  xsettingsd decides the theme, icons, cursor and fonts of GTK apps.
- Berserker writes `~/.config/qt{5,6}ct/colors/berserker.colors`; a qt*ct.conf
  update must not remove that folder.
- Only replace a user's file if it still matches an old shipped version;
  otherwise the user has changed it.
