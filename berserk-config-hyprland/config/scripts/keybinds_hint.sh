#!/usr/bin/env bash
# Keybind cheat sheet (SUPER + slash) for Hyprland >= 0.57 (Lua config).
#
# Lists the binds Hyprland reports (`hyprctl binds -j`) with their descriptions,
# grouped by "[Category]". Selecting an entry runs it through the BerserkBinds
# table that hyprland.lua fills: hyprctl dispatch 'BerserkBinds["<modmask>:<key>"]'

pkill -x rofi && exit 0

scrDir=$(dirname "$(realpath "$0")")
hint_py="$scrDir/keybinds.hint.py"

output="$(python3 "$hint_py" --format rofi)"
if [ -z "$output" ]; then
  notify-send "Keybind Hint" "Could not read keybinds from Hyprland."
  exit 0
fi

if ! command -v rofi &>/dev/null; then
  echo "$output"
  echo "rofi not detected. Displaying on terminal instead"
  exit 0
fi

selected=$(echo -e "$output" | rofi -dmenu -i -no-custom \
  -theme Arc-Dark \
  -p "Keybinds" \
  -display-columns 1 \
  -display-column-separator ":::")
[ -z "$selected" ] && exit 0

action=$(awk -F ':::' '{print $2}' <<<"$selected" | xargs)
repeat=$(awk -F ':::' '{print $4}' <<<"$selected" | xargs)

# Category headers and separators carry no action: reopen the list.
[ -z "$action" ] && exec "$0"

RUN() { hyprctl dispatch "BerserkBinds[\"${action}\"]" >/dev/null; }

RUN
if [ "$repeat" = repeat ]; then
  while true; do
    choice=$(echo "Repeat" | rofi -dmenu -no-custom -theme Arc-Dark -p "[Enter] repeat; [Esc] exit")
    [ "$choice" = "Repeat" ] || exit 0
    RUN
  done
fi
