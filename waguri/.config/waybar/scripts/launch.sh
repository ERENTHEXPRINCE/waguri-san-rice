#!/usr/bin/env bash
# Launch or focus an app. Usage: launch.sh discord|spotify|vscodium|operagx|gemini
# Edit CANDIDATES below if your executable names differ.
GEMINI_URL="https://gemini.google.com"

notify() {
  echo "launch.sh: $1" >&2
  command -v notify-send >/dev/null 2>&1 && notify-send -a Waybar "Launcher" "$1"
}

focus_existing() {  # $1 = window class regex; returns 0 if a window was focused
  command -v hyprctl >/dev/null 2>&1 && command -v jq >/dev/null 2>&1 || return 1
  local addr
  addr=$(hyprctl clients -j 2>/dev/null | jq -r --arg re "$1" \
    '[.[] | select(.class | test($re; "i"))][0].address // empty')
  [ -n "$addr" ] || return 1
  hyprctl dispatch focuswindow "address:$addr" >/dev/null 2>&1
}

case "${1:-}" in
  discord)  NAME="Discord";  CLASS='^(discord|vesktop|legcord)$'; CANDIDATES=(discord vesktop legcord) ;;
  spotify)  NAME="Spotify";  CLASS='^spotify';                    CANDIDATES=(spotify spotify-launcher) ;;
  vscodium) NAME="VSCodium"; CLASS='^(vscodium|codium)';          CANDIDATES=(vscodium codium) ;;
  operagx)  NAME="Opera GX"; CLASS='^opera';                      CANDIDATES=(opera-gx opera) ;;
  gemini)
    command -v xdg-open >/dev/null 2>&1 || { notify "xdg-open missing (sudo pacman -S xdg-utils)"; exit 1; }
    setsid -f xdg-open "$GEMINI_URL" >/dev/null 2>&1
    exit 0 ;;
  *) notify "Unknown app: ${1:-<none>}"; exit 1 ;;
esac

focus_existing "$CLASS" && exit 0

for c in "${CANDIDATES[@]}"; do
  if command -v "$c" >/dev/null 2>&1; then
    setsid -f "$c" >/dev/null 2>&1
    exit 0
  fi
done
notify "$NAME not found (tried: ${CANDIDATES[*]})"
exit 1
