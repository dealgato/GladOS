# GladOS

**GladOS** es un proyecto experimental de distribución GNU/Linux para arquitectura x86_64.

Su objetivo es construir un sistema operativo propio a partir de componentes existentes, comprendiendo y controlando progresivamente cada parte del sistema.

Actualmente puede arrancar un kernel Linux con un initramfs que contiene BusyBox y Fastfetch. El sistema se ejecuta en QEMU y ofrece una shell funcional.

> **Estado:** GladOS 0.1 — prototipo en desarrollo. No está preparado para uso diario.

## Estructura del proyecto

```text
OS/
├── fuentes/       Código fuente de terceros.
├── construir/     Archivos y resultados de compilación.
├── recetas/       Scripts e instrucciones de construcción.
├── raiz/          Sistema de archivos raíz de GladOS.
├── salida/        Kernel e imágenes de arranque.
├── .git/
├── .gitignore
├── LICENSE
└── README.md
```

Los directorios `fuentes/`, `construir/`, `raiz/` y `salida/` se conservan en Git mediante archivos `.gitkeep`, pero su contenido generado o descargado está excluido del repositorio.

### Fuentes utilizadas

Actualmente se utilizan:

| Componente | Versión | Función |
|---|---:|---|
| Linux | 7.4.0 | Kernel |
| BusyBox | 1.38.0 | Utilidades y shell |
| Fastfetch | 2.73.1 | Información del sistema |

También están contemplados para futuras etapas:

- Bash
- glibc
- Nano
- Openbox
- runit

Estos componentes todavía no forman parte de la instalación funcional actual.

## Recetas

El directorio `recetas/` contiene los scripts y archivos necesarios para construir y arrancar GladOS.

| Archivo | Función |
|---|---|
| `kernel.sh` | Compila el kernel Linux con la configuración predeterminada y genera `salida/vmlinuz`. |
| `busybox.sh` | Compila BusyBox estático, sin el applet `tc`, y lo instala en `raiz/`. |
| `fastfetch.sh` | Compila Fastfetch y copia el ejecutable a `raiz/usr/bin/`. |
| `init` | Primer proceso ejecutado por el kernel. Configura el entorno, monta `/proc`, `/sys` y `/dev`, establece el hostname y abre la shell. |
| `os-release` | Identificación y versión de GladOS. |
| `hostname` | Nombre de la máquina. |
| `arrancar.sh` | Prepara el rootfs, genera el initramfs y ejecuta QEMU. |

## Proceso de arranque

El arranque actual sigue esta secuencia:

```text
              QEMU
               |
               v
       Carga kernel + initramfs
               |
               v
          Kernel Linux
               |
               v
       Desempaqueta initramfs
               |
               v
          Ejecuta /init
               |
               v
     Monta /proc, /sys y /dev
               |
               v
      Configura hostname y PATH
               |
               v
           BusyBox shell
```

Todo el sistema se carga en memoria mediante un initramfs. No existe todavía una instalación persistente en disco.

## Construcción y ejecución

Desde el directorio raíz del proyecto:

```bash
cd ~/Proyectos/OS
```

Ejecuta las recetas en este orden:

```bash
bash recetas/kernel.sh
bash recetas/busybox.sh
bash recetas/fastfetch.sh
bash recetas/arrancar.sh
```

La última receta prepara el sistema de archivos inicial, genera `salida/initramfs.cpio.gz` y ejecuta QEMU.

Para apagar GladOS desde su shell:

```bash
poweroff -f
```

**Importante:** el entorno de construcción actual es Fedora Linux. GladOS todavía no dispone de una toolchain propia, por lo que sus binarios y dependencias deben revisarse antes de considerarlo independiente del sistema anfitrión.

## Estado actual

GladOS ya cuenta con:

- Kernel Linux funcional.
- Initramfs.
- BusyBox estático.
- Shell funcional.
- Montaje de `/proc`, `/sys` y `/dev`.
- Identificación del sistema mediante `os-release`.
- Hostname propio.
- Fastfetch.
- Arranque de prueba mediante QEMU.

### Limitaciones

Todavía faltan varias piezas importantes:

- **Almacenamiento persistente:** los cambios desaparecen al apagar.
- **Sistema de inicialización:** runit todavía no está integrado como PID 1.
- **Usuarios:** todavía no existe una gestión de usuarios.
- **Red:** no hay una configuración de red propia.
- **Gestor de paquetes:** todavía no existe.
- **Toolchain propia:** todavía no se construye el entorno completo con una toolchain de GladOS.
- **Entorno gráfico:** Openbox y Xorg todavía no están integrados.

## Objetivos futuros

El desarrollo de GladOS contempla avanzar progresivamente hacia:

1. Almacenamiento persistente.
2. Integración de runit.
3. Gestión de usuarios y permisos.
4. Configuración de red.
5. Toolchain propia con glibc.
6. Gestor de paquetes propio.
7. Integración de aplicaciones y utilidades.
8. Entorno gráfico opcional con Xorg y Openbox.

## Licencias

GladOS utiliza componentes de terceros que conservan sus respectivas licencias.

Entre ellas:

- Linux: GPL-2.0-only, con excepción para llamadas al sistema.
- BusyBox: GPLv2.
- Fastfetch: MIT.

La licencia de los scripts y la documentación originales de GladOS está **pendiente de definir**.

Antes de distribuir imágenes o binarios de GladOS, deberán incluirse los avisos y cumplirse las obligaciones correspondientes a las licencias de cada componente.

---

**GladOS — Un sistema construido pieza por pieza.**
