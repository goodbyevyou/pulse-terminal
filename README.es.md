# ∿_ PULSE Terminal

Terminal nativa experimental para Linux, basada en Xfce Terminal. Integra monitorización de servidores TCP, aplicaciones, procesos, actividad, lenguajes, CPU y RAM. Ctrl+Shift+B oculta el panel.

**Estado:** v0.1.0-alpha, revisión interna de referencia V11.7, probada localmente en Pentoo. Archivo actualizado subido por el mantenedor; coincidencia exacta con el archivo local revisado pendiente de verificar. Compilación limpia pendiente.

## Instalación local
```sh
git clone https://github.com/goodbyevyou/pulse-terminal.git
cd pulse-terminal
bash install.sh
```

El instalador extrae el archivo fuente. Requiere las dependencias de compilación de Xfce Terminal, Meson, Ninja e iproute2. Ejecutar ~/.local/bin/pulse-terminal.

V11.7: detección de ventanas X11, estados estáticos sin animaciones visuales, actividad estimada mediante CPU, servidores en escucha, panel fijo no arrastrable y mejoras de transparencia. Persiste una diferencia menor de color del fondo. La atribución de sockets de otros usuarios y la actividad de entrada/salida siguen limitadas.

[Manual técnico](https://github.com/goodbyevyou/pulse-terminal-docs/blob/main/INSTALLATION.md).

Proyecto independiente; conserva los créditos y licencia GPL del proyecto original. No sustituir la terminal del sistema; las preferencias siguen compartidas con Xfce Terminal.
