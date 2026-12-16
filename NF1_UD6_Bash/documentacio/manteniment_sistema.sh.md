# Documentació: `manteniment_sistema.sh`

## Descripció
Afegeix els missatges al registre `/var/log/manteniment_sox.log`, elimina fitxers de `/tmp` amb més de set dies i comprova el percentatge d'ús de la partició arrel. Si supera el 80%, registra una alerta. Inclou la línia de cron com a comentari.

## Execució i proves
- `sudo chmod +x manteniment_sistema.sh`
- `sudo ./manteniment_sistema.sh`
- `sudo tail -n 20 /var/log/manteniment_sox.log`
- `sudo crontab -e`

## Sortida esperada
- El registre mostra l'inici, la neteja, l'ús de disc i el final del manteniment. Si l'ús supera el 80%, apareix la línia `[ALERTA]`.

## Captures de pantalla
- [ ] Captura 1: execució de l'script.
- [ ] Captura 2: contingut del fitxer de log.
- [ ] Captura 3: línia de cron afegida al crontab de root.

## Codi del script
El fitxer executable és a `scripts/manteniment_sistema.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

