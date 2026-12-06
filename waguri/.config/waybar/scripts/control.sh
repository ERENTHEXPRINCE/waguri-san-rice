#!/usr/bin/env bash
# Opens BetterControl (AUR: better-control-git). Detects the executable first.
# Override:  BETTERCONTROL_CMD="your-command" control.sh
notify() {
  echo "control.sh: $1" >&2
  command -v notify-send >/dev/null 2>&1 && notify-send -a Waybar "BetterControl" "$1"
}

if [ -n "${BETTERCONTROL_CMD:-}" ]; then
  cmd="$BETTERCONTROL_CMD"
else
  cmd=""
  for c in control better-control; do
    if command -v "$c" >/dev/null 2>&1; then cmd="$c"; break; fi
  done
fi

if [ -z "$cmd" ]; then
  notify "Not found. Install: yay -S better-control-git"
  exit 1
fi

# Don't open a second panel if one is already running
pgrep -x "$cmd" >/dev/null 2>&1 && exit 0
setsid -f $cmd >/dev/null 2>&1
