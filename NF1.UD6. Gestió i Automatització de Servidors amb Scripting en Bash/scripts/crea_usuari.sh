#!/bin/bash
# Descripció: Crea un usuari local després de validar els arguments.
# Autoria: Biel Clave
# Data: 2026-12-16

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari."
    exit 1
fi

if [ $# -ne 2 ]; then
    echo "Ús: ./crea_usuari.sh <usuari> <contrasenya>"
    exit 2
fi

if id "$1" &>/dev/null; then
    echo "L'usuari $1 ja existeix al sistema."
    exit 3
fi

if ! useradd -m -s /bin/bash "$1"; then
    echo "Error: No s'ha pogut crear l'usuari $1."
    exit 4
fi

if ! echo "$1:$2" | chpasswd; then
    echo "Error: No s'ha pogut assignar la contrasenya a $1."
    exit 5
fi

echo "Usuari $1 creat correctament."
exit 0
