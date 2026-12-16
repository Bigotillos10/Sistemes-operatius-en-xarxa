# Documentació: `crea_usuari.sh`

## Descripció
Rep el nom d'usuari i la contrasenya. Comprova els privilegis, valida els dos arguments i evita crear un compte que ja existeixi. Utilitza `useradd` i `chpasswd`.

## Execució i proves
- `sudo ./crea_usuari.sh usuari_prova ContrasenyaProva123`
- `sudo ./crea_usuari.sh usuari_prova ContrasenyaProva123` (segona execució)

## Sortida esperada
- Primera execució: `Usuari usuari_prova creat correctament.`
- Segona execució: `L'usuari usuari_prova ja existeix al sistema.`

## Captures de pantalla
- [ ] Captura 1: creació correcta d'un usuari de prova.
- [ ] Captura 2: comprovació que l'usuari ja existeix.

## Codi del script
El fitxer executable és a `scripts/crea_usuari.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

