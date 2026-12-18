# NF1.UD6 – Gestió i Automatització de Servidors amb Scripting en Bash

**Alumne:** Biel Clave  
**Mòdul:** Sistemes / Administració de servidors  
**Data:** 16/12/2026  
**Entorn:** Ubuntu Server / Zorin 

## 1. Presentació de l'activitat

Aquesta activitat consisteix a automatitzar tasques habituals d'administració d'un servidor Linux mitjançant scripts Bash. El treball es divideix en tres blocs: control de flux i validació, gestió d'usuaris i automatització del manteniment.

## 2. Objectius

- Validar els permisos d'execució i els paràmetres rebuts.
- Comprovar l'espai ocupat per directoris.
- Crear usuaris de manera individual i massiva.
- Generar còpies de seguretat comprimides.
- Automatitzar la neteja de fitxers temporals i el control d'espai en disc.
- Preparar una tasca programada amb cron.


## 3. Scripts desenvolupats

| Bloc | Exercici | Fitxer | Funció |
|---|---|---|---|
| 1 | 1.1 | `check_root.sh` | Comprova si l'execució és com a root. |
| 1 | 1.2 | `check_space.sh` | Valida un directori i en calcula l'espai ocupat. |
| 2 | 2.1 | `crea_usuari.sh` | Crea un usuari amb validacions. |
| 2 | 2.2 | `alta_massiva.sh` | Crea usuaris a partir d'un fitxer de text. |
| 3 | 3.1 | `backup_servidor.sh` | Crea una còpia comprimida amb data i hora. |
| 3 | 3.2 | `manteniment_sistema.sh` | Neteja temporals, comprova el disc i registra l'activitat. |

---

# 4. Desenvolupament dels exercicis

## Bloc 1. Control de flux i validació

### 4.1. Exercici 1.1 – Comprovació de permisos root

**Fitxer:** `check_root.sh`

**Descripció:**

Aquest script comprova si s'està executant amb permisos de superusuari (root). Si no es tenen aquests permisos, mostra un missatge d'error. Si s'executa correctament, mostra l'usuari actual i el directori de treball.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano check_root.sh
```

Executar l'script sense permisos de root:

```bash
./check_root.sh
```

Executar l'script com a root:

```bash
./check_root.sh
```

**Captura 1 – Edició de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura1.png)

**Captura 1.1 – Execució sense permisos de root:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura1.1.png)

**Captura 1.2 – Comanda per obrir l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura1.2.png)

**Captura 1.3– Execució correcta com a root:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura1.3.png)

---

### 4.2. Exercici 1.2 – Comprovació de l'espai ocupat

**Fitxer:** `check_space.sh`

**Descripció:**

Aquest script comprova si s'ha indicat un directori i si aquest existeix. Després calcula l'espai que ocupa i mostra el resultat per pantalla.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano check_space.sh
```

Donar permisos d'execució:

```bash
chmod +x ./check_space.sh
```

Executar l'script sense indicar cap directori:

```bash
./check_space.sh
```

Executar l'script indicant el directori:

```bash
./check_space.sh /home/biel
```

**Captura 1.2.1 – Creació i contingut de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura2.png)

**Captura 1.2.2 – Permisos i proves d'execució:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura2.1.png)

**Captura 1.2.3 – Comanda per obrir l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura2.2.png)

---

## Bloc 2. Gestió d'usuaris

### 4.3. Exercici 2.1 – Creació d'un usuari

**Fitxer:** `crea_usuari.sh`

**Descripció:**

Aquest script permet crear un usuari nou al sistema. Abans de fer-ho, comprova que s'executa com a root, que s'han introduït els arguments necessaris i que l'usuari encara no existeix.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano crea_usuari.sh
```

Donar permisos d'execució:

```bash
chmod +x crea_usuari.sh
```

Executar l'script amb el nom d'usuari i la contrasenya:

```bash
./crea_usuari.sh carlos usuari
```

**Resultat:**

L'usuari `carlos` es crea correctament. Durant l'execució també apareix un avís indicant que la contrasenya introduïda és inferior a 8 caràcters.

**Captura 2.1.1 – Comanda per obrir l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura3.png)

**Captura 2.1.2 – Contingut de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura3.1.png)

**Captura 2.1.3 – Permisos i execució de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura3.2.png)

---

### 4.4. Exercici 2.2 – Creació massiva d'usuaris

**Fitxer:** `alta_massiva.sh`

**Fitxer auxiliar:** `usuaris.txt`

**Descripció:**

Aquest script permet crear diversos usuaris automàticament a partir d'un fitxer de text. El fitxer conté els noms d'usuari i les contrasenyes separats per dos punts (`:`).

L'script llegeix el fitxer línia per línia, comprova si cada usuari ja existeix i, si no existeix, el crea. Finalment, mostra el nombre total de línies processades.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano alta_massiva.sh
```

Crear i editar el fitxer d'usuaris:

```bash
sudo nano usuaris.txt
```

Executar l'script indicant el fitxer:

```bash
./alta_massiva.sh usuaris.txt
```

**Resultat:**

S'han creat correctament els tres usuaris del fitxer:

- `biel`
- `marc`
- `anna`

El resum final indica que s'han processat un total de 3 línies.

**Captura 2.2.1 – Creació i execució de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura4.png)

**Captura 2.2.2 – Comanda per editar el fitxer d'usuaris:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura4.1.png)

**Captura 2.2.3 – Contingut de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura4.2.png)

**Captura 2.2.4 – Contingut del fitxer `usuaris.txt`:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura4.3.png)

**Captura 2.2.5 – Resultat de la creació massiva:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura4.4.png)

---

## Bloc 3. Automatització del manteniment

### 4.5. Exercici 3.1 – Còpia de seguretat del servidor

**Fitxer:** `backup_servidor.sh`

**Descripció:**

Aquest script permet crear còpies de seguretat comprimides d'un directori. Rep dos arguments: el directori d'origen i el directori de destinació.

Comprova que els arguments siguin correctes, crea el directori de destinació si no existeix i genera un fitxer comprimit amb la data i l'hora.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano backup_servidor.sh
```

Executar l'script indicant el directori d'origen i el de destinació:

```bash
./backup_servidor.sh /etc /var/backups
```

**Resultat:**

La còpia de seguretat s'ha creat correctament dins del directori `/var/backups`.

Nom del fitxer generat:

```text
backup_20261216_182626.tar.gz
```

Durant l'execució apareix un avís de `tar` sobre l'eliminació de la barra inicial dels noms dels fitxers, però la còpia es completa correctament.

**Captura 3.1.1 – Contingut de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura5.png)

**Captura 3.1.2 – Execució i resultat de la còpia de seguretat:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura5.1.png)

**Captura 3.1.3 – Comanda per obrir l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura5.2.png)

---

### 4.6. Exercici 3.2 – Manteniment del sistema

**Fitxer:** `manteniment_sistema.sh`

**Descripció:**

Aquest script automatitza diverses tasques de manteniment del servidor Linux.

Les tasques que realitza són:

- Registrar la data i l'hora d'inici.
- Netejar els fitxers temporals de més de 7 dies del directori `/tmp`.
- Comprovar l'espai ocupat a la partició arrel.
- Mostrar una alerta si l'ús del disc supera el 80%.
- Registrar totes les operacions al fitxer de registre.

**Comandes executades:**

Obrir l'script per editar-lo:

```bash
sudo nano manteniment_sistema.sh
```

Executar l'script:

```bash
./manteniment_sistema.sh
```

Consultar el fitxer de registre:

```bash
sudo cat /var/log/manteniment_sox.log
```

**Resultat:**

L'script s'executa correctament i registra les operacions al fitxer `/var/log/manteniment_sox.log`.

El resultat mostra:

- Inici del manteniment.
- Neteja de fitxers temporals.
- Neteja finalitzada.
- Ús del disc correcte: 33%.
- Manteniment finalitzat.

**Captura 3.2.1 – Configuració del crontab:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura6.png)

**Captura 3.2.2 – Comanda per obrir l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura6.1.png)

**Captura 3.2.3 – Contingut de l'script:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura6.2.png)

**Captura 3.2.4 – Consulta del registre de manteniment:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura6.3.png)

**Captura 3.2.5 – Execució de l'script i comprovació del registre:**

![Captura1](/NF1.UD6.%20Gestió%20i%20Automatització%20de%20Servidors%20amb%20Scripting%20en%20Bash/img/Captura6.4.png)
---

# 5. Programació de tasques amb cron

Per acabar, s'ha accedit al crontab de root per configurar una tasca programada.

A la captura es pot veure la següent línia:

```bash
0 20 * * * apt update && apt upgrade -y
```

Aquesta configuració programa l'actualització dels paquets del sistema cada dia a les 20:00.

La tasca programada és independent de l'script `manteniment_sistema.sh`.

---

# 6. Conclusió

Amb aquesta activitat he practicat la creació i execució de scripts Bash per automatitzar diferents tasques d'administració d'un servidor Linux.

He treballat amb la comprovació de permisos, la validació de directoris, la creació d'usuaris individuals i massius, les còpies de seguretat i el manteniment del sistema.

També he utilitzat el sistema cron per programar tasques automàtiques.