#!/usr/bin/env bash
# Pending-updates module for waybar ("custom/updates").
#
#   systemupdate.sh       print waybar JSON: number of pending updates (hidden when 0)
#   systemupdate.sh up    run the upgrade in a terminal, then refresh the module
#
# Repo updates come from checkupdates (pacman-contrib), which uses a temporary
# copy of the sync database and never touches the real one. AUR updates are
# counted when paru or yay is installed.

waybar_signal=20 # must match "signal" in the waybar module

aur_helper=""
for h in paru yay; do
  command -v "$h" >/dev/null 2>&1 && { aur_helper=$h; break; }
done

if [ "$1" = "up" ]; then
  if [ -n "$aur_helper" ]; then
    upgrade="$aur_helper -Syu"
  else
    upgrade="sudo pacman -Syu"
  fi
  kitty --title "System update" sh -c "$upgrade; echo; read -rp 'Done. Press Enter to close.' _"
  pkill -RTMIN+"$waybar_signal" -x waybar
  exit 0
fi

repo_list=$(checkupdates 2>/dev/null)
case $? in
  0 | 2) ;; # 2 = no updates
  *)
    # offline or mirror error: show nothing rather than a wrong count
    jq -cn '{text: "", tooltip: "Could not check for updates", class: "error"}'
    exit 0
    ;;
esac

aur_list=""
[ -n "$aur_helper" ] && aur_list=$("$aur_helper" -Qua 2>/dev/null)

count_lines() { [ -n "$1" ] && printf '%s\n' "$1" | wc -l || echo 0; }
repo=$(count_lines "$repo_list")
aur=$(count_lines "$aur_list")
total=$((repo + aur))

if [ "$total" -eq 0 ]; then
  jq -cn '{text: "", tooltip: "System is up to date", class: "updated"}'
  exit 0
fi

tooltip="Official: $repo"
[ -n "$aur_helper" ] && tooltip+="\nAUR: $aur"
preview=$(printf '%s\n%s\n' "$repo_list" "$aur_list" | sed '/^$/d' | head -n 15)
tooltip+="\n\n$preview"
[ "$total" -gt 15 ] && tooltip+="\n… and $((total - 15)) more"
tooltip+="\n\nClick to update"

jq -cn --arg text "󰮯 $total" --arg tooltip "$(printf '%b' "$tooltip")" \
  '{text: $text, tooltip: $tooltip, class: "pending"}'
