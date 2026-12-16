#!/bin/bash
# Descripció: Comprova l'existència d'un directori i mostra l'espai ocupat.
# Autoria: Biel Clave
# Data: 2026-12-16

if [ $# -eq 0 ]; then
    echo "Error: Cal indicar un directori."
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: El directori indicat no existeix."
    exit 2
fi

espai=$(du -sh "$1" | cut -f1)

echo "L'espai ocupat pel directori $1 és de $espai bytes."

exit 0
