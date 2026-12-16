# Documentació: `alta_massiva.sh`

## Descripció
Llegeix un fitxer de text línia per línia. Cada línia ha de tenir el format `nom_usuari:contrasenya`. La funció `processar_usuari` comprova si el compte existeix i el crea si cal.

## Execució i proves
- Crear `usuaris.txt` amb línies com `usuari1:ContrasenyaProva123`.
- `sudo ./alta_massiva.sh usuaris.txt`

## Sortida esperada
- Mostra el resultat de cada compte i el total de línies processades.

## Captures de pantalla
- [ ] Captura 1: contingut del fitxer `usuaris.txt` amb dades fictícies.
- [ ] Captura 2: execució de l'alta massiva i resum final.

## Codi del script
El fitxer executable és a `scripts/alta_massiva.sh`. Abans d'executar-lo, revisa el codi i adapta els valors de prova al teu servidor.

