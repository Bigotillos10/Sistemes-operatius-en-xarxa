# Documentació: `check_space.sh`

## Descripció
Rep una ruta com a primer argument, comprova que s'hagi indicat i que sigui un directori existent. Després utilitza `du -sh` per calcular-ne la mida.

## Execució i proves
- `./check_space.sh /etc`
- `./check_space.sh /ruta/inexistent`
- `./check_space.sh`

## Sortida esperada
- Per `/etc`, mostra la mida en format llegible (K, M o G).
- Per una ruta incorrecta, mostra el missatge d'error corresponent.

## Captures de pantalla
- [ ] Captura 1: execució correcta amb un directori existent.
- [ ] Captura 2: prova sense argument o amb un directori inexistent.

## Codi del script
El fitxer executable és a `scripts/check_space.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

