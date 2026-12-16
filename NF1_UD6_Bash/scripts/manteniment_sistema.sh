#!/bin/bash
# Descripció: Neteja fitxers temporals i comprova l'ús de la partició arrel.
# Autoria: Biel Clave
# Data: 2026-12-16

log="/var/log/manteniment_sox.log"

# Tota la sortida de l'script s'afegeix al fitxer de registre.
exec >> "$log" 2>&1

registrar() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

registrar "Inici del manteniment."

registrar "Netejant fitxers temporals de més de 7 dies."
find /tmp -type f -mtime +7 -delete
registrar "Neteja de fitxers temporals finalitzada."

us=$(df / | awk 'END {gsub(/%/, "", $5); print $5}')

if [ -n "$us" ] && [ "$us" -gt 80 ]; then
    registrar "[ALERTA] Espai en disc ocupat per sobre del 80% (Ús actual: ${us}%)"
else
    registrar "Ús actual de la partició arrel: ${us}%."
fi

registrar "Manteniment finalitzat."
exit 0

# Crontab de root: cada diumenge a les 02:00 (substitueix la ruta per la real).
# 0 2 * * 0 /ruta/completa/manteniment_sistema.sh
