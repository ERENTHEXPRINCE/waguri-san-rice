#!/usr/bin/env bash
# Prints Waybar JSON (icon + tooltip). Usage: tip.sh ICON TOOLTIP
printf '{"text":"%s","tooltip":"%s"}\n' "${1:-}" "${2:-}"
