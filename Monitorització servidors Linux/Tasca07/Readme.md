
# DOSSIER TÈCNIC – MONITORITZACIÓ DE SERVIDORS LINUX

**Alumne:** Biel Clave Navarro  
**Mòdul:** Serveis en Xarxa  
**Sistema operatiu:** Ubuntu Server  
**Gestor web:** Cockpit  

---

# PART 1. CARACTERÍSTIQUES DE LES EINES DE MONITORATGE

## 1.1. Recol·lecció d'informació del sistema

### dmidecode

Consultem informació sobre el maquinari i la BIOS del servidor.

```bash
sudo dmidecode
```

**Captura 1 – Informació del sistema amb dmidecode**

![Captura 1 – Informació del sistema amb dmidecode](/Monitorització%20servidors%20Linux/Tasca07/img/captura1.png)

### lshw

Mostrem informació detallada dels components de maquinari del servidor.

```bash
sudo lshw
```

**Captura 2 – Informació del maquinari amb lshw**

![**Captura 2 – Informació del maquinari amb lshw**](/Monitorització%20servidors%20Linux/Tasca07/img/captura2.png)

### lscpu

Consultem les característiques del processador i els nuclis disponibles.

```bash
lscpu
```

**Captura 3 – Informació del processador amb lscpu**

![**Captura 3 – Informació del processador amb lscpu**](/Monitorització%20servidors%20Linux/Tasca07/img/captura3.png)

---

## 1.2. Comparativa d'eines de monitoratge en temps real

### top

Executem top per observar el consum de CPU, memòria RAM i els processos actius.

```bash
top
```

**Captura 4 – Monitoratge amb top**

![**Captura 4 – Monitoratge amb top**](/Monitorització%20servidors%20Linux/Tasca07/img/captura4.png)

### htop

Utilitzem htop per visualitzar els processos i els recursos del sistema.

```bash
htop
```

**Captura 5 – Monitoratge amb htop**

![**Captura 5 – Monitoratge amb htop**](/Monitorització%20servidors%20Linux/Tasca07/img/captura5.png)

### free -h i vmstat

Consultem l'estat de la memòria RAM i de l'espai d'intercanvi (swap).

```bash
free -h
```

```bash
vmstat
```

**Captura 6 – Resultats de free -h i vmstat**

![**Captura 6 – Resultats de free -h i vmstat**](/Monitorització%20servidors%20Linux/Tasca07/img/captura6.png)

### btop

Executem btop per observar gràficament el consum dels recursos del servidor.

```bash
btop
```

**Captura 7 – Monitoratge amb btop**

![**Captura 7 – Monitoratge amb btop**](/Monitorització%20servidors%20Linux/Tasca07/img/captura7.png)

---

## 1.3. Anàlisi de la configuració de xarxa

### ip addr

Mostrem les interfícies de xarxa i les adreces IP configurades al servidor.

```bash
ip addr
```

**Captura 8 – Configuració de xarxa amb ip addr**

![**Captura 8 – Configuració de xarxa amb ip addr**](/Monitorització%20servidors%20Linux/Tasca07/img/captura8.png)

### ss

Consultem els sockets actius i les connexions del servidor.

```bash
ss
```

**Captura 9 – Sockets i connexions actives**

![**Captura 9 – Sockets i connexions actives**](/Monitorització%20servidors%20Linux/Tasca07/img/captura9.png)

---

# PART 2. MONITORITZACIÓ I DIAGNÒSTIC D'EMMAGATZEMATGE

## 2.1. Anàlisi de l'espai de disc

### df -h i du -sh /var/log

Consultem l'espai utilitzat i disponible del disc, així com la mida del directori de registres.

```bash
df -h
```

Per consultar el directori amb permisos d'administrador:

```bash
sudo du -sh /var/log
```

**Captura 10 – Espai del disc i directori /var/log**

![**Captura 10 – Espai del disc i directori /var/log**](/Monitorització%20servidors%20Linux/Tasca07/img/captura10.png)

### ncdu

Utilitzem ncdu per explorar els directoris i comprovar quins ocupen més espai.

```bash
ncdu /
```

**Captura 11 – Anàlisi de l'espai amb ncdu**

![**Captura 11 – Anàlisi de l'espai amb ncdu**](/Monitorització%20servidors%20Linux/Tasca07/img/captura11.png)

## 2.2. Diagnòstic de rendiment d'I/O

### iostat

Executem iostat per observar les operacions de lectura i escriptura dels dispositius d'emmagatzematge.

```bash
iostat -xz 1
```

**Captura 12 – Monitoratge del rendiment amb iostat**

![**Captura 12 – Monitoratge del rendiment amb iostat**](/Monitorització%20servidors%20Linux/Tasca07/img/captura12.png)

---

# PART 3. LOGS DEL SISTEMA

## 3.1. Consulta i filtre de logs amb journalctl

### Consulta general

Consultem els registres generats pel sistema.

```bash
journalctl
```

**Captura 13 – Registres generals del sistema**

![**Captura 13 – Registres generals del sistema**](/Monitorització%20servidors%20Linux/Tasca07/img/captura13.png)

### Logs del servei SSH

Mostrem els registres relacionats exclusivament amb el servei SSH.

```bash
journalctl -u ssh
```

**Captura 14 – Registres del servei SSH**

![**Captura 14 – Registres del servei SSH**](/Monitorització%20servidors%20Linux/Tasca07/img/captura14.png)

### Logs en temps real

Visualitzem els nous registres a mesura que es generen.

```bash
journalctl -f
```

**Captura 15 – Seguiment dels logs en temps real**

![**Captura 15 – Seguiment dels logs en temps real**](/Monitorització%20servidors%20Linux/Tasca07/img/captura15.png)

### Filtratge de logs per errors

Mostrem únicament els registres que tenen prioritat d'error.

```bash
journalctl -p err
```

**Captura 16 – Registres d'errors del sistema**

![**Captura 16 – Registres d'errors del sistema**](/Monitorització%20servidors%20Linux/Tasca07/img/captura16.png)

## 3.2. Consulta de logs des del gestor web

Accedim a Cockpit i consultem els registres del sistema i els relacionats amb l'autenticació d'usuaris.
per accedir utilitzem 

```bash
ip a
```

Ens dona **192.168.56.101** i accedint amb 


**Captura 17 – Logs del sistema des de Cockpit**

![**Captura 17 – Logs del sistema des de Cockpit**](/Monitorització%20servidors%20Linux/Tasca07/img/captura17.png)

**Captura 18 – Registres d'autenticació d'usuaris**

![**Captura 18 – Registres d'autenticació d'usuaris**](/Monitorització%20servidors%20Linux/Tasca07/img/captura18.png)

---

# PART 4. AUTOMATITZACIÓ DE TASQUES DE MANTENIMENT

## 4.1. Accés al crontab

Accedim al fitxer de configuració de les tasques programades de l'administrador.

```bash
sudo crontab -e
```

**Captura 19 – Edició del crontab**

![**Captura 19 – Edició del crontab**](/Monitorització%20servidors%20Linux/Tasca07/img/captura19.png)

## 4.2. Configuració de la tasca programada

Afegim una tasca perquè el sistema executi les actualitzacions cada dia a les 20:00 hores.

```bash
0 20 * * * apt update && apt upgrade -y
```

**Captura 20 – Tasca programada al crontab**

![**Captura 20 – Tasca programada al crontab**](/Monitorització%20servidors%20Linux/Tasca07/img/captura20.png)

# 6. CONCLUSIONS FINALS

En aquesta pràctica hem treballat diferents eines de monitoratge i manteniment d'un servidor Linux.