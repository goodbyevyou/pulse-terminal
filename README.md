# ∿_ PULSE Terminal

*Feel the pulse of your system.*

Experimental native Linux terminal based on Xfce Terminal, written in C with GTK3 and VTE. Includes a sidebar for TCP listeners, applications, processes, activity, languages and CPU/RAM. Ctrl+Shift+B toggles the sidebar.

**Status:** V10.3 source archive published; V11.0 compiled and tested locally on Pentoo, but its updated source archive is pending upload. Clean-clone build verification remains pending.

## Install locally
```sh
git clone https://github.com/goodbyevyou/pulse-terminal.git
cd pulse-terminal
bash install.sh
```

The installer extracts the source archive and builds into ~/.local/opt/pulse-terminal. Requires upstream Xfce Terminal build dependencies, Meson, Ninja and iproute2 (ss). Run ~/.local/bin/pulse-terminal. Do not replace the system terminal: preferences remain shared with Xfce Terminal.

V11.0 experimental changes: X11 window-based application detection, waiting process visibility, CPU-based activity gating and listener labels. Cross-user socket attribution and I/O activity detection remain limited.

[Español](README.es.md) · [Technical documentation](https://github.com/goodbyevyou/pulse-terminal-docs)

Upstream: https://gitlab.xfce.org/apps/xfce4-terminal — independent experimental fork, not an official Xfce product. Original copyright notices and GPL-2.0-or-later licensing apply.
