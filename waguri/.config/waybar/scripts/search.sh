#!/usr/bin/env bash
# Prompts for a query (rofi or wofi) and searches it in the default browser.
# Override the engine:  SEARCH_URL="https://duckduckgo.com/?q=" search.sh
# Force a launcher:     LAUNCHER=wofi search.sh
SEARCH_URL="${SEARCH_URL:-https://www.google.com/search?q=}"

notify() {
  echo "search.sh: $1" >&2
  command -v notify-send >/dev/null 2>&1 && notify-send -a Waybar "Search" "$1"
}

LAUNCHER="${LAUNCHER:-rofi}"
if [ -z "$LAUNCHER" ]; then
  if command -v rofi >/dev/null 2>&1; then LAUNCHER=rofi
  elif command -v wofi >/dev/null 2>&1; then LAUNCHER=wofi
  else notify "Install rofi or wofi (sudo pacman -S wofi)"; exit 1; fi
fi
command -v "$LAUNCHER" >/dev/null 2>&1 || { notify "$LAUNCHER is not installed"; exit 1; }
command -v xdg-open >/dev/null 2>&1 || { notify "xdg-open missing (sudo pacman -S xdg-utils)"; exit 1; }

case "$LAUNCHER" in
  rofi) query=$(rofi -dmenu -p "Search" -l 0 </dev/null) ;;
  wofi) query=$(wofi --dmenu --prompt "Search" </dev/null) ;;
  *)    notify "Unsupported launcher: $LAUNCHER"; exit 1 ;;
esac
[ -n "${query// /}" ] || exit 0

if command -v jq >/dev/null 2>&1; then
  enc=$(printf '%s' "$query" | jq -sRr @uri)
elif command -v python3 >/dev/null 2>&1; then
  enc=$(printf '%s' "$query" | python3 -c 'import sys,urllib.parse;print(urllib.parse.quote_plus(sys.stdin.read()))')
else
  notify "Install jq or python3 to encode queries"; exit 1
fi

setsid -f xdg-open "${SEARCH_URL}${enc}" >/dev/null 2>&1
