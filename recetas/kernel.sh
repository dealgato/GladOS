#!/bin/bash
set -e

PROYECTO="$HOME/Proyectos/OS"
FUENTE="$PROYECTO/fuentes/linux-7.4"
CONSTRUCCION="$PROYECTO/construir/linux"

mkdir -p "$CONSTRUCCION"

cd "$FUENTE"
make O="$CONSTRUCCION" defconfig
make O="$CONSTRUCCION" -j"$(nproc)"

cp "$CONSTRUCCION/arch/x86/boot/bzImage" "$PROYECTO/salida/vmlinuz"
