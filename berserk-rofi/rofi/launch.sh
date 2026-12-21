#!/usr/bin/env bash
## Run

. /usr/share/berserkarch/scripts/rofi-lib.sh

if [[ "$DESKTOP_SESSION" == i3* ]] || [ -n "$I3SOCK" ]; then
  TRANSPARENCY="screenshot"
else
  TRANSPARENCY="real"
fi

rofi \
  -show drun \
  -theme "$(rofi_theme main.rasi)" \
  -theme-str "window { transparency: \"$TRANSPARENCY\"; }"
