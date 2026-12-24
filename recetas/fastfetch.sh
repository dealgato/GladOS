#!/bin/bash
set -e

PROYECTO="$HOME/Proyectos/OS"
FUENTE="$PROYECTO/fuentes/fastfetch"
CONSTRUCCION="$PROYECTO/construir/fastfetch"
RAIZ="$PROYECTO/raiz"

cmake -S "$FUENTE" -B "$CONSTRUCCION" -DCMAKE_BUILD_TYPE=Release -DCMAKE_EXE_LINKER_FLAGS=-static
cmake --build "$CONSTRUCCION" --target fastfetch -j"$(nproc)"

mkdir -p "$RAIZ/usr/bin"
cp "$CONSTRUCCION/fastfetch" "$RAIZ/usr/bin/fastfetch"
