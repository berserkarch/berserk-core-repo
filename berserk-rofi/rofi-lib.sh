# shellcheck shell=bash
# Shared by rlaunch, claunch, plaunch and slaunch (berserk-rofi).
#
# The menus' themes are read in place from /usr/share/berserkarch/rofi, so
# package updates reach you. A file of your own wins: put it at the same path
# under ~/.config/rofi (main.rasi, powermenu/style.rasi, sshots/style.rasi).
# To start from the defaults:  cp -r /usr/share/berserkarch/rofi ~/.config/

ROFI_SHARE=/usr/share/berserkarch/rofi

rofi_theme() {
  if [ -f "$HOME/.config/rofi/$1" ]; then
    printf '%s\n' "$HOME/.config/rofi/$1"
  else
    printf '%s\n' "$ROFI_SHARE/$1"
  fi
}

# One-time cleanup after upgrading from 0.1.x, which copied the whole rofi
# folder into every new home: if every file in ~/.config/rofi is still exactly
# as shipped, the folder goes and the defaults take over. One changed or added
# file means the folder is yours, and it stays.
_rofi_migrate_0_1() {
  local marker="${XDG_STATE_HOME:-$HOME/.local/state}/berserkarch/rofi-defaults-0.2.0"
  local list=/usr/share/berserkarch/migrations/rofi-0.1.sha256
  [ -e "$marker" ] || [ ! -r "$list" ] && return 0
  if [ -d "$HOME/.config/rofi" ] &&
    find "$HOME/.config/rofi" -type f | while IFS= read -r p; do
      h=$({ sha256sum <"$p"; } 2>/dev/null | cut -d' ' -f1)
      grep -qxF "$h  ${p#"$HOME"/}" "$list" || exit 1
    done; then
    rm -rf "$HOME/.config/rofi"
  fi
  mkdir -p "${marker%/*}" && : >"$marker"
}
_rofi_migrate_0_1
