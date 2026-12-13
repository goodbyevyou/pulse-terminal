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
echo "PULSE removed. Shared Xfce preferences preserved."
