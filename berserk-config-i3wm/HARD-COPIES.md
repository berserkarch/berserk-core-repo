# Configs that can't follow package updates

Most of the i3 edition's defaults are installed system-wide and read under
the user's own settings, so a package upgrade reaches every user. The
toolkit theming is shared with the dwm and Hyprland editions and comes from
`berserk-config-wm-common`:

| Config | Defaults installed in | By | User's file |
|---|---|---|---|
| i3 | `/usr/share/berserkarch/configs/i3/` | this package | `~/.config/i3/config` includes it |
| picom | `/usr/share/berserkarch/configs/picom/picom.conf` | this package | `~/.config/picom.conf` `@include`s it |
| GTK 3 / 4 | `/etc/xdg/gtk-{3,4}.0/settings.ini` | wm-common | `~/.config/gtk-{3,4}.0/settings.ini` overrides key by key (optional) |
| GTK 2 | `/etc/gtk-2.0/gtkrc` | wm-common | `~/.gtkrc-2.0`, read after it (optional) |
| xsettingsd | `/etc/xdg/xsettingsd/xsettingsd.conf` | wm-common | `~/.config/xsettingsd/xsettingsd.conf` replaces it as a whole (optional) |
| dconf | `/etc/dconf/db/local.d/` (system db) | wm-common | user db overrides key by key |

xsettingsd uses the user's file *or* the system one, never both: no merge,
no include. It looks in `$XDG_CONFIG_DIRS` only when that's set, so the i3
autostart sets it to `/etc/xdg` by default. nwg-look writes a complete user
file when the theme is changed, which from then on decides alone. On X11,
values published by xsettingsd win over GTK's `settings.ini`.

The files below can't work that way. They're copied into `/etc/skel` and so
only reach new users. Existing users are covered by the one-time reinstall,
and later by berserk's migrations (see `OTA-REPORT.md` in the maintainer
workspace).

| File (in the home) | Shipped by | Why it has to be a copy | Tested |
|---|---|---|---|
| `~/.config/qt5ct/qt5ct.conf`, `~/.config/qt6ct/qt6ct.conf` | wm-common | When the user has no file, the qt5ct/qt6ct platform plugin copies `$XDG_CONFIG_DIRS/qt*ct/qt*ct.conf` into the home at the first Qt app launch, then reads only that copy. So a system file is just a later skel, never a live default (and `/etc/xdg/qt*ct` belongs to berserk-user-config). No include either. A symlink to a system file doesn't work: Qt follows the link when saving, so changes made in qt5ct/qt6ct fail silently against the root-owned file. | strace of qt5ct 1.9 / qt6ct 0.11 and a Qt5 app (2026-12-21); QSettings write through a symlink |
| `~/.config/i3/config`, `~/.config/picom.conf` | this package | Small stubs that include the defaults; they stay the user's. | n/a |

Notes for updating existing users (berserk migrations):

- Before wm-common, every dwm, i3 and Hyprland release copied the GTK 3/4
  `settings.ini`, `xsettingsd.conf`, `.gtkrc-2.0` and nwg-look `config` into
  skel. Each shipped in a single version across all 31 published packages,
  so a copy still exactly as shipped can be matched by its hash and removed.
- Berserker writes `~/.config/qt{5,6}ct/colors/berserker.colors`; a qt*ct.conf
  update must not remove that folder.
- Only replace a user's file if it still matches an old shipped version;
  otherwise the user has changed it.
