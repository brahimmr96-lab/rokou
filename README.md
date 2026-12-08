# Tests automatises Robot Framework

Projet de test web en Python avec Robot Framework, SeleniumLibrary et le
Page Object Model (POM). Les objets de page et leurs mots-cles sont regroupes
dans `resources/pages/`; les suites de test sont dans `tests/`.

## Installation

Python 3.10 ou plus recent est requis. Depuis la racine du projet :

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
```

Sur Ubuntu, si la creation de l'environnement virtuel echoue parce que
`ensurepip` manque, installer le paquet correspondant a la version de Python,
par exemple `sudo apt install python3.14-venv`, puis relancer les commandes.

## Verification de l'environnement

```bash
robot --version
robot tests/environment.robot
```

## Exemple POM de connexion

`resources/pages/login_page.resource` contient les locateurs et mots-cles de la
page de connexion. `tests/login.robot` montre comment les utiliser.

Avant de lancer cet exemple, definir l'URL de l'application et les identifiants :

```bash
export BASE_URL="http://localhost:8000/login"
export USERNAME="utilisateur"
export PASSWORD="mot-de-passe"
robot tests/login.robot
```

Adapter les locateurs de la page dans `resources/pages/login_page.resource` et
le locateur de confirmation dans `variables/config.py` a l'application cible.
Brave est le navigateur par defaut (`/usr/bin/brave-browser`). Pour utiliser
Firefox a la place, definir `BROWSER=firefox`; Selenium doit pouvoir trouver
le navigateur et son pilote.
