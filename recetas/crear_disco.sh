#!/bin/bash
set -e

PROYECTO="$HOME/Proyectos/OS"
RECETAS="$PROYECTO/recetas"
RAIZ="$PROYECTO/raiz"
DISCO="$PROYECTO/salida/disco.img"

if [ -e "$DISCO" ]; then
    echo "Ya existe $DISCO. Si quieres empezar de cero, borralo tu."
    exit 1
fi

mkdir -p "$RAIZ/proc"
mkdir -p "$RAIZ/sys"
mkdir -p "$RAIZ/dev"
mkdir -p "$RAIZ/etc"
mkdir -p "$RAIZ/root"
mkdir -p "$RAIZ/tmp"
mkdir -p "$RAIZ/usr/bin"

cp "$RECETAS/init" "$RAIZ/init"
cp "$RECETAS/apagar" "$RAIZ/usr/bin/apagar"
cp "$RECETAS/os-release" "$RAIZ/etc/os-release"
cp "$RECETAS/hostname" "$RAIZ/etc/hostname"

chmod +x "$RAIZ/init"
chmod +x "$RAIZ/usr/bin/apagar"

# fakeroot: para que los archivos queden como de root y no tuyos
fakeroot mkfs.ext4 -q -d "$RAIZ" "$DISCO" 1G
