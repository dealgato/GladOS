#!/bin/bash
set -e

PROYECTO="$HOME/Proyectos/OS"
RAIZ="$PROYECTO/raiz"
SALIDA="$PROYECTO/salida"

mkdir -p "$RAIZ/proc"
mkdir -p "$RAIZ/sys"
mkdir -p "$RAIZ/dev"

cp "$PROYECTO/recetas/init" "$RAIZ/init"
chmod +x "$RAIZ/init"

mkdir -p "$RAIZ/etc"
cp "$PROYECTO/recetas/os-release" "$RAIZ/etc/os-release"
cp "$PROYECTO/recetas/hostname" "$RAIZ/etc/hostname"
cd "$RAIZ"
find . | cpio -o -H newc --owner=root:root | gzip > "$SALIDA/initramfs.cpio.gz"

qemu-system-x86_64 -m 512M -nographic \
    -kernel "$SALIDA/vmlinuz" \
    -initrd "$SALIDA/initramfs.cpio.gz" \
    -append "console=ttyS0"
