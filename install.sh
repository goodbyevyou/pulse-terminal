#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$(realpath "$0")")"
src="$PWD"
if [[ ! -f meson.build || ! -f terminal/terminal-window.c ]]; then
  if [[ -f PULSE-source.tar.gz ]]; then
    tar -xzf PULSE-source.tar.gz --exclude="./README.md" --exclude="./.gitignore"
  else
    echo "Source archive missing." >&2
    exit 1
  fi
fi
for cmd in meson ninja; do
  command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
prefix="$HOME/.local/opt/pulse-terminal"
bin="$HOME/.local/bin"
if [[ -e "$bin/pulse-terminal" || -L "$bin/pulse-terminal" ]]; then
  echo "Existing launcher found; remove it with uninstall.sh if it belongs to PULSE." >&2
  exit 1
fi
if [[ -e "$prefix" ]]; then
  echo "Existing installation directory: $prefix" >&2
  exit 1
fi
meson setup build-pulse --prefix="$prefix" -Dbuildtype=release
ninja -C build-pulse -j "${JOBS:-4}"
meson install -C build-pulse --no-rebuild
test -x "$prefix/bin/xfce4-terminal"
mkdir -p "$bin"
cat > "$bin/pulse-terminal" <<'EOF'
#!/bin/sh
# PULSE Terminal local launcher
exec "$HOME/.local/opt/pulse-terminal/bin/xfce4-terminal" --disable-server "$@"
EOF
chmod 755 "$bin/pulse-terminal"
bash "$src/install-icon.sh"
echo "Installed locally. Run $bin/pulse-terminal"
echo "Ensure ~/.local/bin is on PATH. Preferences remain shared with Xfce Terminal."
