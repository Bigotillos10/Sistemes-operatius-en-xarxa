# NF1.UD6 – Gestió i Automatització de Servidors amb Scripting en Bash

**Alumne:** Biel Clave  
**Mòdul:** Sistemes / Administració de servidors  
**Data:** 16/12/2026  
**Entorn:** Ubuntu Server

## 1. Presentació de l'activitat

Aquesta activitat consisteix a automatitzar tasques habituals d'administració d'un servidor Linux mitjançant scripts Bash. El treball es divideix en tres blocs: control de flux i validació, gestió d'usuaris i automatització del manteniment.

## 2. Objectius

- Validar els permisos d'execució i els paràmetres rebuts.
- Comprovar l'espai ocupat per directoris.
- Crear usuaris de manera individual i massiva.
- Generar còpies de seguretat comprimides.
- Automatitzar la neteja de fitxers temporals i el control d'espai en disc.
- Preparar una tasca programada amb cron.

## 3. Entorn de treball

Els scripts estan pensats per a Ubuntu Server amb Bash. Per executar-los, cal situar-se a la carpeta `scripts` i donar-los permisos d'execució si cal:

```bash
cd scripts
chmod +x *.sh
```

## 4. Scripts desenvolupats

| Bloc | Exercici | Fitxer | Funció |
|---|---|---|---|
| 1 | 1.1 | `check_root.sh` | Comprova si l'execució és com a root. |
| 1 | 1.2 | `check_space.sh` | Valida un directori i en calcula l'espai ocupat. |
| 2 | 2.1 | `crea_usuari.sh` | Crea un usuari amb validacions. |
| 2 | 2.2 | `alta_massiva.sh` | Crea usuaris a partir d'un fitxer de text. |
| 3 | 3.1 | `backup_servidor.sh` | Crea una còpia comprimida amb data i hora. |
| 3 | 3.2 | `manteniment_sistema.sh` | Neteja temporals, comprova el disc i registra l'activitat. |

La documentació individual de cada script és a la carpeta `documentacio`.

## 5. Instruccions d'ús

Executa les proves des de la carpeta `scripts`.

### 5.1 Comprovació de root

```bash
./check_root.sh
sudo ./check_root.sh
```

### 5.2 Comprovació d'espai

```bash
./check_space.sh /etc
```

### 5.3 Creació d'un usuari

```bash
sudo ./crea_usuari.sh usuari_prova ContrasenyaProva123
```

### 5.4 Alta massiva

Crea un fitxer `usuaris.txt` amb una línia per usuari i el format `nom_usuari:contrasenya`:

```text
usuari1:ContrasenyaProva123
usuari2:UnaAltraProva456
```

Executa:

```bash
sudo ./alta_massiva.sh usuaris.txt
```

### 5.5 Còpia de seguretat

```bash
sudo ./backup_servidor.sh /etc /var/backups
```

### 5.6 Manteniment del sistema

```bash
sudo ./manteniment_sistema.sh
sudo tail -n 20 /var/log/manteniment_sox.log
```

Per programar-lo, obre el crontab de root:

```bash
sudo crontab -e
```

Afegeix la línia següent i substitueix la ruta per la ruta absoluta real del fitxer:

```cron
0 2 * * 0 /ruta/completa/manteniment_sistema.sh
```

## 6. Codis de retorn

| Script | Codi | Significat |
|---|---:|---|
| `check_root.sh` | 0 / 1 | Execució correcta / no és root |
| `check_space.sh` | 0 / 1 / 2 | Correcte / falta argument / directori inexistent |
| `crea_usuari.sh` | 0 / 1 / 2 / 3 | Creat / no és root / arguments incorrectes / ja existeix |
| `alta_massiva.sh` | 0 / 1 / 2 | Finalitzat / no és root / fitxer incorrecte |
| `backup_servidor.sh` | 0 / 1 / 2 / 3 / 4 | Backup correcte / arguments / origen / destinació / error de còpia |

## 7. Captures de pantalla

Afegeix les captures reals de les proves fetes al servidor. No s'han inclòs captures inventades: els espais següents són una guia del que cal documentar.

- [ ] Captura general de `check_root.sh`.
- [ ] Captura de les proves de `check_space.sh`.
- [ ] Captura de creació i comprovació d'un usuari amb `crea_usuari.sh`.
- [ ] Captura del fitxer d'entrada i execució d'`alta_massiva.sh`.
- [ ] Captura de la creació i verificació del backup.
- [ ] Captura del log i de la planificació amb cron.

## 8. Bones pràctiques i seguretat

- Els scripts inclouen `#!/bin/bash` i una capçalera amb descripció, autoria i data.
- Les variables segueixen el format `snake_case`.
- Les rutes i els arguments s'escriuen entre cometes per evitar problemes amb espais.
- Els scripts que creen comptes o modifiquen el sistema s'executen només en un servidor de pràctiques o amb autorització.
- El fitxer d'alta massiva conté contrasenyes en text pla: utilitza només contrasenyes fictícies de prova, restringeix-ne els permisos i elimina'l quan ja no sigui necessari.
- La mida de `du -sh` es mostra en format llegible (K, M o G), no en bytes exactes, tot i que el missatge de l'exercici utilitza la paraula «bytes».

## 9. Ús de la IA

La IA s'ha utilitzat com a eina de suport per estructurar la documentació i aclarir el funcionament dels scripts. Cal revisar, entendre i provar tot el codi al servidor abans del lliurament.

## 10. Conclusió

Amb aquesta activitat s'han practicat els fonaments del scripting en Bash i s'han automatitzat tasques bàsiques d'administració: comprovacions, gestió d'usuaris, còpies de seguretat i manteniment programat.
