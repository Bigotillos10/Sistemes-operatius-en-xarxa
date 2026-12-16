#!/bin/bash
# Descripció: Crea usuaris a partir d'un fitxer amb el format usuari:contrasenya.
# Autoria: Biel Clave
# Data: 2026-12-16

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: Aquest script requereix privilegis de superusuari."
    exit 1
fi

if [ $# -ne 1 ] || [ ! -f "$1" ]; then
    echo "Ús: ./alta_massiva.sh <fitxer_usuaris>"
    echo "Error: Cal indicar un fitxer existent."
    exit 2
fi

total=0

processar_usuari() {
    local usuari="$1"
    local contrasenya="$2"

    if [ -z "$usuari" ] || [ -z "$contrasenya" ]; then
        echo "Línia ignorada: falta el nom d'usuari o la contrasenya."
    elif id "$usuari" &>/dev/null; then
        echo "L'usuari $usuari ja existeix."
    elif useradd -m -s /bin/bash "$usuari"; then
        if echo "$usuari:$contrasenya" | chpasswd; then
            echo "Usuari $usuari creat correctament."
        else
            echo "Error: No s'ha pogut assignar la contrasenya a $usuari."
        fi
    else
        echo "Error: No s'ha pogut crear l'usuari $usuari."
    fi
}

while IFS=: read -r usuari contrasenya || [ -n "$usuari$contrasenya" ]; do
    ((total++))
    processar_usuari "$usuari" "$contrasenya"
done < "$1"

echo "Total de línies processades: $total"
exit 0
