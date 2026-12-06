#!/usr/bin/env bash
# Calendar popup. Uses yad if installed, otherwise a notification with `cal`.
# Clicking again closes it.
if pgrep -f 'waybar-calendar' >/dev/null 2>&1; then
  pkill -f 'waybar-calendar'
  exit 0
fi

if command -v yad >/dev/null 2>&1; then
  exec yad --calendar --title="Calendar" --class="waybar-calendar" \
    --undecorated --no-buttons --close-on-unfocus --on-top --skip-taskbar
elif command -v notify-send >/dev/null 2>&1 && command -v cal >/dev/null 2>&1; then
  notify-send -a Waybar "$(date '+%A, %d %B %Y')" "$(cal)"
else
  echo "calendar.sh: install yad (sudo pacman -S yad) or libnotify" >&2
  exit 1
fi
