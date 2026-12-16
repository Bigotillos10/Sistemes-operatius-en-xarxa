#!/bin/bash
# Descripció: Comprova si l'script s'executa amb privilegis de root.
# Autoria: Biel Clave
# Data: 2026-12-16

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari."
    exit 1
fi

echo "Usuari actual: $(whoami)"
echo "Directori de treball: $PWD"

exit 0
