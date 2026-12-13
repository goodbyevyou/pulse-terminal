#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
test -x "$HOME/.local/bin/pulse-terminal" || { echo "Install PULSE first."; exit 1; }
data="${XDG_DATA_HOME:-$HOME/.local/share}"
mkdir -p "$data/icons/hicolor/scalable/apps" "$data/applications"
install -m 644 branding/pulse-terminal.svg "$data/icons/hicolor/scalable/apps/pulse-terminal.svg"
cat > "$data/applications/pulse-terminal.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=PULSE Terminal
Comment=Native terminal with system monitoring
Exec="$HOME/.local/bin/pulse-terminal"
Icon=pulse-terminal
Terminal=false
Categories=System;TerminalEmulator;
StartupNotify=true
EOF
if command -v update-desktop-database >/dev/null; then
  update-desktop-database "$data/applications" || true
fi
echo "PULSE Terminal icon installed in application menu."
