# ∿_ PULSE Terminal

*Feel the pulse of your system.*

Experimental native Linux terminal based on Xfce Terminal, written in C with GTK3 and VTE. Includes a sidebar for TCP listeners, applications, processes, activity, languages and CPU/RAM. Ctrl+Shift+B toggles the sidebar.

**Status:** v0.1.0-alpha, internal V11.7 reference, locally tested on Pentoo. Updated archive uploaded by the maintainer; exact byte match to the reviewed local archive remains unverified. Clean-clone build pending.

## Install locally
```sh
git clone https://github.com/goodbyevyou/pulse-terminal.git
cd pulse-terminal
bash install.sh
```

The installer extracts the source archive and builds into ~/.local/opt/pulse-terminal. Requires upstream Xfce Terminal build dependencies, Meson, Ninja and iproute2 (ss). Run ~/.local/bin/pulse-terminal. Do not replace the system terminal: preferences remain shared with Xfce Terminal.

V11.7 includes X11 window-based application detection, static process states, CPU-based activity gating, TCP listener labels, a fixed non-draggable sidebar and transparency rendering improvements. A minor background mismatch remains. Cross-user socket attribution and I/O activity detection remain limited.

[Español](README.es.md) · [Technical documentation](https://github.com/goodbyevyou/pulse-terminal-docs)

Upstream: https://gitlab.xfce.org/apps/xfce4-terminal — independent experimental fork, not an official Xfce product. Original copyright notices and GPL-2.0-or-later licensing apply.
