# ∿_ PULSE Terminal

*Feel the pulse of your system.*

Experimental native Linux terminal based on Xfce Terminal, written in C with GTK3 and VTE. The V10.3 prototype adds a sidebar for TCP listeners, applications, processes, activity, languages and CPU/RAM indicators. Ctrl+Shift+B toggles the sidebar.

**Status:** v0.1.0-alpha planned; source upload and clean-clone build verification pending.

## Build after source upload
```sh
git clone https://github.com/goodbyevyou/pulse-terminal.git
cd pulse-terminal
meson setup build -Dbuildtype=release
ninja -C build -j4
./build/terminal/xfce4-terminal --disable-server
```

Requires upstream Xfce Terminal build dependencies and iproute2 (ss). Do not install system-wide yet: application identity and preferences remain shared with Xfce Terminal.

[Español](README.es.md) · [Technical documentation](https://github.com/goodbyevyou/pulse-terminal-docs)

Upstream: https://gitlab.xfce.org/apps/xfce4-terminal — independent experimental fork, not an official Xfce product. Preserve original copyright notices and GPL-2.0-or-later licensing when importing source.
