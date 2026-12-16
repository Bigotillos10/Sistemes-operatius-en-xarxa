# Documentació: `check_root.sh`

## Descripció
Comprova si l'execució és com a root mitjançant `id -u`. Si no ho és, mostra un error i acaba amb codi 1. Si ho és, mostra l'usuari actual i el directori de treball.

## Execució i proves
- Execució sense privilegis: `./check_root.sh`
- Execució com a root: `sudo ./check_root.sh`

## Sortida esperada
- Sortida sense root: `Error: Aquest script requereix privilegis de superusuari.`
- Sortida com a root: `Usuari actual: root` i `Directori de treball: /...`

## Captures de pantalla
- [ ] Captura 1: execució sense root i missatge d'error.
- [ ] Captura 2: execució amb sudo i informació mostrada.

## Codi del script
El fitxer executable és a `scripts/check_root.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

