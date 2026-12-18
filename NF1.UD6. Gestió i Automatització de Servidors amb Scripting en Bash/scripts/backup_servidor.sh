#!/bin/bash
# Descripció: Crea una còpia comprimida d'un directori amb data i hora.
# Autoria: Biel Clave
# Data: 2026-12-16

if [ $# -ne 2 ]; then
    echo "Ús: ./backup_servidor.sh <directori_origen> <directori_destinació>"
    exit 1
fi

origen="$1"
destinacio="$2"

if [ ! -d "$origen" ]; then
    echo "Error: El directori d'origen no existeix."
    exit 2
fi

if ! mkdir -p "$destinacio"; then
    echo "Error: No s'ha pogut crear el directori de destinació."
    exit 3
fi

data=$(date +%Y%m%d_%H%M%S)
nom_backup="backup_${data}.tar.gz"

if tar -czf "$destinacio/$nom_backup" -C "$(dirname "$origen")" "$(basename "$origen")"; then
    echo "Còpia de seguretat creada correctament: $destinacio/$nom_backup"
    exit 0
else
    echo "Error: No s'ha pogut crear la còpia de seguretat."
    exit 4
fi
