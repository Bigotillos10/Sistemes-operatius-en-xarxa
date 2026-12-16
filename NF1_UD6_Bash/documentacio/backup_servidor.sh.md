# Documentació: `backup_servidor.sh`

## Descripció
Rep el directori d'origen i el de destinació. Si la destinació no existeix, la crea amb `mkdir -p`. Genera un nom amb data i hora i crea un arxiu `.tar.gz`.

## Execució i proves
- `sudo ./backup_servidor.sh /etc /var/backups`
- `ls -lh /var/backups/backup_*.tar.gz`

## Sortida esperada
- Mostra el nom i la ruta del fitxer de còpia creat.

## Captures de pantalla
- [ ] Captura 1: execució correcta del backup.
- [ ] Captura 2: comprovació del fitxer `.tar.gz` a la destinació.

## Codi del script
El fitxer executable és a `scripts/backup_servidor.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

