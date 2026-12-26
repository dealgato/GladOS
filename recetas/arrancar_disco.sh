#!/bin/bash
set -e

SALIDA="$HOME/Proyectos/OS/salida"

qemu-system-x86_64 -m 512M -nographic \
    -kernel "$SALIDA/vmlinuz" \
    -drive file="$SALIDA/disco.img",format=raw,if=ide \
    -append "console=ttyS0 root=/dev/sda rw init=/init quiet"
