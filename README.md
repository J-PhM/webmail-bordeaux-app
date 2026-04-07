# Webmail Bordeaux App

Lanceur Windows qui ouvre le webmail de l'Academie de Bordeaux (`courrier.ac-bordeaux.fr`) dans une fenetre dediee Microsoft Edge, offrant une experience de type application native.

![Icone Webmail Bordeaux](webmail-bordeaux.png)

## Installation

1. Telecharger ou cloner ce depot
2. Double-cliquer sur `install.vbs`
3. Un raccourci **Webmail Bordeaux** apparait sur le Bureau

## Utilisation

Double-cliquer sur le raccourci **Webmail Bordeaux** du Bureau pour lancer l'application.

## Fonctionnement

Le script `webmail-bordeaux.vbs` :

- Cree un profil Edge dedie dans `%LOCALAPPDATA%\WebmailBordeauxApp` (isole du navigateur principal)
- Desactive la traduction automatique (langues : francais, anglais)
- Lance Edge en mode application (`--app`) en plein ecran

## Fichiers

| Fichier | Description |
|---|---|
| `webmail-bordeaux.vbs` | Script principal — lance Edge en mode app |
| `install.vbs` | Cree le raccourci Bureau |
| `webmail-bordeaux.ico` | Icone multi-resolution (16 a 256 px) |
| `webmail-bordeaux.png` | Icone PNG 256x256 |

## Prerequis

- **Windows 10/11**
- **Microsoft Edge** installe (`C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`)

## Licence

MIT
