#!/usr/bin/env bash
set -euo pipefail
launcher="$HOME/.local/bin/pulse-terminal"
prefix="$HOME/.local/opt/pulse-terminal"
if [[ ! -f "$launcher" ]] || ! grep -Fxq '# PULSE Terminal local launcher' "$launcher"; then
  echo "PULSE launcher not recognized; no files removed." >&2
  exit 1
fi
rm -- "$launcher"
rm -rf -- "$prefix"
data="${XDG_DATA_HOME:-$HOME/.local/share}"
rm -f -- "$data/applications/pulse-terminal.desktop" "$data/icons/hicolor/scalable/apps/pulse-terminal.svg"
echo "PULSE removed. Shared Xfce preferences preserved."
