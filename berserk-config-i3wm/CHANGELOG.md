# Changelog

All notable changes to berserk-config-i3wm are listed here. The format
follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [0.1.0-17] - 2026-12-21

The GTK, Qt, xsettingsd and dconf theming moved into the new
`berserk-config-wm-common`, shared with the dwm and Hyprland editions.

### Changed

- Depends on `berserk-config-wm-common` instead of `qt5ct`, `qt6ct`,
  `xsettingsd` and `xdg-desktop-portal-gtk` (it pulls them in).
- `/etc/xdg/gtk-{3,4}.0/settings.ini`, `/etc/xdg/xsettingsd/xsettingsd.conf`,
  the dconf profile and system db, and the skel qt5ct/qt6ct configs are now
  installed by wm-common, with the same values.
- `.gtkrc-2.0` is no longer copied into new homes: wm-common installs it as
  GTK 2's system file, `/etc/gtk-2.0/gtkrc`, so updates reach every user.
- `HARD-COPIES.md` corrected: qt5ct/qt6ct do read `$XDG_CONFIG_DIRS`, but only
  to copy it into the home once, so they stay a skel copy.

### Removed

- The skel nwg-look `config`: it held nwg-look's own defaults.
- `dconf update` from the install script: dconf's pacman hook runs it.
- With no shared files left, `berserk-config-dwm` 0.2.0-2 no longer
  conflicts with this package, so both editions can be installed. Hyprland
  still conflicts with both, because of its `/etc/environment`.

## [0.1.0-14] - 2026-12-18

The i3 edition now uses the Berserker shell, and most defaults are shipped
system-wide so package upgrades reach every user. See `HARD-COPIES.md` for
the files that still have to be copied into each home.

### Added

- **System-wide i3 defaults** in `/usr/share/berserkarch/configs/i3/`:
  `config` includes `conf.d/*.conf` (base, autostart, Berserker, keybinds,
  workspaces, theme, rules). The skel `~/.config/i3/config` only includes
  them, and the user's own settings below the include line win.
- **System-wide picom defaults** in
  `/usr/share/berserkarch/configs/picom/picom.conf`, `@include`d from the
  skel `~/.config/picom.conf`; settings set after the include win.
- **GTK 3/4 defaults** in `/etc/xdg/gtk-3.0/settings.ini` and
  `/etc/xdg/gtk-4.0/settings.ini`; a user's own `settings.ini` overrides
  them key by key.
- **xsettingsd defaults** in `/etc/xdg/xsettingsd/xsettingsd.conf`, used
  until the user has their own file (nwg-look writes one).
- Touchpad gestures: `libinput-gestures` is started with the session and is
  a dependency.
- `HARD-COPIES.md`: which configs can't follow package updates, and why.

### Changed

- The session starts **Berserker** (`berserker`) and includes its i3
  snippet, which brings in the shortcuts set in Berserker's Settings > Binds.
- Locking is done by Berserker (idle, before suspend and on
  `loginctl lock-session`); `$mod+Shift+x` runs `loginctl lock-session`.
- Volume, media and brightness keys come from Berserker, with its OSD.
- xsettingsd is started with `XDG_CONFIG_DIRS` defaulting to `/etc/xdg`, so
  it finds the system defaults.
- picom and nm-applet are started only through their XDG autostart entries
  (via `dex`), no longer twice.
- Depends on `berserker` instead of `quickshell`.
- Package description: "Default i3 configuration for Berserk Arch, with the
  Berserker shell".

### Removed

- The old Quickshell bar config (`~/.config/quickshell`), replaced by
  Berserker.
- dunst and its config: Berserker is the notification server.
- polybar configs, which nothing started.
- xss-lock and `~/.config/i3/lock.sh`.
- The pactl volume keys, the old bar's `$mod+b` and `$mod+s` binds, and
  `$mod+d` for rlaunch (Super+D opens Berserker's dashboard).
- The skel copies of the GTK 3/4 `settings.ini` and `xsettingsd.conf`, now
  system-wide.

### Fixed

- The dconf cursor theme is `Sunity-cursors`, the theme's real name (it was
  `Sunity-Cursors`).
