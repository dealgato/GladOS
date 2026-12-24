#!/bin/bash
set -e

PROYECTO="$HOME/Proyectos/OS"
FUENTE="$PROYECTO/fuentes/busybox-1.38.0"
CONSTRUCCION="$PROYECTO/construir/busybox"
RAIZ="$PROYECTO/raiz"

mkdir -p "$CONSTRUCCION"

cd "$FUENTE"
make O="$CONSTRUCCION" defconfig

cd "$CONSTRUCCION"
# Estatico, y sin "tc", que suele tronar con headers nuevos
sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config
sed -i 's/^CONFIG_TC=y/# CONFIG_TC is not set/' .config

make -j"$(nproc)"
make CONFIG_PREFIX="$RAIZ" install
