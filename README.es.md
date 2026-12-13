# ∿_ PULSE Terminal

Terminal nativa experimental para Linux, basada en Xfce Terminal. Integra monitorización de servidores TCP, aplicaciones, procesos, actividad, lenguajes, CPU y RAM. Ctrl+Shift+B oculta el panel.

**Estado:** archivo fuente V10.3 publicado. V11.0 compilada y probada localmente en Pentoo; falta subir su archivo fuente actualizado y verificar una compilación desde un clon limpio.

## Instalación local
```sh
git clone https://github.com/goodbyevyou/pulse-terminal.git
cd pulse-terminal
bash install.sh
```

El instalador extrae el archivo fuente. Requiere las dependencias de compilación de Xfce Terminal, Meson, Ninja e iproute2. Ejecutar ~/.local/bin/pulse-terminal.

V11.0 experimental: detección de ventanas X11, procesos en espera, actividad estimada mediante CPU y etiquetas de servidores en escucha. La atribución de sockets de otros usuarios y la detección de actividad de entrada/salida siguen limitadas.

[Manual técnico](https://github.com/goodbyevyou/pulse-terminal-docs/blob/main/INSTALLATION.md).

Proyecto independiente; conserva los créditos y licencia GPL del proyecto original. No sustituir la terminal del sistema; las preferencias siguen compartidas con Xfce Terminal.
