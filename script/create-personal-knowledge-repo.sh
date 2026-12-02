from pathlib import Path

content = r'''# Script de création d'un repository thématique

## Présentation

Ce script permet de créer automatiquement la structure standard d'un repository thématique de l'organisation **Personal Knowledge Libraries**.

Il reprend le template de référence et génère :

- les 15 dossiers de la structure ;
- un fichier `.gitkeep` dans chaque dossier afin que Git conserve les dossiers vides ;
- `README-Fr.md` ;
- `README-En.md` ;
- `LICENSE`.

Le script est compatible avec macOS et Linux et nécessite Bash.

## 1. Script

Enregistrer le code suivant dans un fichier nommé :

`create-personal-knowledge-repo.sh`

```bash
#!/bin/bash

# ============================================================
# PERSONAL KNOWLEDGE LIBRARIES
# Script de création d'un repository thématique
# Compatible macOS et Linux
# ============================================================

set -e

# ------------------------------------------------------------
# Vérification du paramètre
# ------------------------------------------------------------

if [ -z "$1" ]; then
    echo "Erreur : tu dois préciser le nom du repository."
    echo "Utilisation : ./create-personal-knowledge-repo.sh nom-du-theme"
    exit 1
fi

REPO_NAME="$1"
REPO_PATH="./$REPO_NAME"

# ------------------------------------------------------------
# Vérification du nom
# ------------------------------------------------------------

if [[ ! "$REPO_NAME" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
    echo "Erreur : utilise uniquement des minuscules,"
    echo "des chiffres et des tirets."
    exit 1
fi

# ------------------------------------------------------------
# Vérification de l'existence
# ------------------------------------------------------------

if [ -d "$REPO_PATH" ] && [ "$(ls -A "$REPO_PATH")" ]; then
    echo "Erreur : le dossier $REPO_NAME existe déjà et n'est pas vide."
    exit 1
fi

# ------------------------------------------------------------
# Création du repository
# ------------------------------------------------------------

echo ""
echo "Création du repository : $REPO_NAME"
echo ""

mkdir -p "$REPO_PATH"

# ------------------------------------------------------------
# Structure des dossiers
# ------------------------------------------------------------

DIRECTORIES=(
    "00-information-generales"
    "01-gouvernance-et-normes"
    "02-historique-et-evolution"
    "03-fondamentaux"
    "04-vocabulaire"
    "05-themes"
    "06-outils-et-technologies"
    "07-methodes-et-pratiques"
    "08-laboratoire"
    "09-exercices-et-etudes-de-cas"
    "10-preparation-aux-evaluations"
    "11-par-niveau-de-formation"
    "12-veille-technologique"
    "13-ressources"
    "90-archives"
)

for DIRECTORY in "${DIRECTORIES[@]}"; do
    mkdir -p "$REPO_PATH/$DIRECTORY"

    # Git ne versionne pas les dossiers vides.
    touch "$REPO_PATH/$DIRECTORY/.gitkeep"

    echo "[OK] $DIRECTORY"
done

# ------------------------------------------------------------
# README français
# ------------------------------------------------------------

if [ ! -f "$REPO_PATH/README-Fr.md" ]; then
    cat > "$REPO_PATH/README-Fr.md" << EOF
# $REPO_NAME

## Présentation

Ce repository constitue une bibliothèque personnelle de connaissances
consacrée au thème : **$REPO_NAME**.

Il s'inscrit dans l'organisation Personal Knowledge Libraries.

## Objectifs

- Centraliser les connaissances.
- Structurer les apprentissages.
- Documenter les concepts et les pratiques.
- Constituer une base de référence évolutive.

## Structure

Voir le template de référence Personal Knowledge Libraries.

## Langue

Français principalement.

## Licence

Creative Commons BY-NC-SA 4.0 pour les contenus,
sauf mention contraire.
EOF
    echo "[OK] README-Fr.md"
fi

# ------------------------------------------------------------
# README anglais
# ------------------------------------------------------------

if [ ! -f "$REPO_PATH/README-En.md" ]; then
    cat > "$REPO_PATH/README-En.md" << EOF
# $REPO_NAME

## Overview

This repository is a personal knowledge library
dedicated to: **$REPO_NAME**.

It is part of the Personal Knowledge Libraries organization.

## Objectives

- Centralize knowledge.
- Structure learning materials.
- Document concepts and practices.
- Build an evolving knowledge reference.

## Structure

See the Personal Knowledge Libraries reference template.

## Language

Primarily French.

## License

Creative Commons BY-NC-SA 4.0 for content,
unless otherwise specified.
EOF
    echo "[OK] README-En.md"
fi

# ------------------------------------------------------------
# LICENSE
# ------------------------------------------------------------

if [ ! -f "$REPO_PATH/LICENSE" ]; then
    cat > "$REPO_PATH/LICENSE" << 'EOF'
Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0).

See https://creativecommons.org/licenses/by-nc-sa/4.0/
EOF
    echo "[OK] LICENSE"
fi

# ------------------------------------------------------------
# Résultat
# ------------------------------------------------------------

echo ""
echo "============================================"
echo " Repository créé avec succès !"
echo "============================================"
echo ""
echo "Emplacement : $REPO_PATH"
echo ""
echo "Structure créée :"
if command -v tree >/dev/null 2>&1; then
    tree "$REPO_PATH"
else
    find "$REPO_PATH" -print
fi
echo ""
echo "Prochaine étape :"
echo "1. Adapter le README-Fr.md"
echo "2. Initialiser Git si nécessaire"
echo "3. Commencer à documenter les connaissances"
echo ""
```

## 2. Installation du script

### Organisation recommandée

Conserver le script dans un repository central dédié à l'administration de Personal Knowledge Libraries.

```text
personal-knowledge-libraries/
│
├── templates/
│   └── template-repository/
│
├── scripts/
│   └── create-personal-knowledge-repo.sh
│
└── README.md
```

### Rendre le script exécutable

Depuis le terminal, se placer dans le dossier contenant le script puis exécuter :

```bash
chmod +x create-personal-knowledge-repo.sh
```

Cette commande donne au fichier les droits nécessaires pour être exécuté directement.

## 3. Utilisation

Depuis le dossier dans lequel le nouveau repository doit être créé, exécuter le script en indiquant le nom souhaité.

```bash
./create-personal-knowledge-repo.sh learn-java
```

Autres exemples :

```bash
./create-personal-knowledge-repo.sh outils-mathematiques
```

```bash
./create-personal-knowledge-repo.sh bases-de-donnees
```

### Conventions de nommage

Le nom du repository doit respecter les règles suivantes :

- utiliser uniquement des lettres minuscules ;
- utiliser des chiffres si nécessaire ;
- séparer les mots avec des tirets ;
- ne pas utiliser d'espaces, d'accents ou de caractères spéciaux.

Exemples :

| Valide | Non valide |
|---|---|
| `learn-java` | `Learn Java` |
| `bases-de-donnees` | `Bases_de_donnees` |
| `outils-mathematiques` | `outils mathématiques` |

## 4. Structure générée

Pour un repository nommé `learn-java`, le script génère :

```text
learn-java/
│
├── 00-information-generales/
│   └── .gitkeep
├── 01-gouvernance-et-normes/
│   └── .gitkeep
├── 02-historique-et-evolution/
│   └── .gitkeep
├── 03-fondamentaux/
│   └── .gitkeep
├── 04-vocabulaire/
│   └── .gitkeep
├── 05-themes/
│   └── .gitkeep
├── 06-outils-et-technologies/
│   └── .gitkeep
├── 07-methodes-et-pratiques/
│   └── .gitkeep
├── 08-laboratoire/
│   └── .gitkeep
├── 09-exercices-et-etudes-de-cas/
│   └── .gitkeep
├── 10-preparation-aux-evaluations/
│   └── .gitkeep
├── 11-par-niveau-de-formation/
│   └── .gitkeep
├── 12-veille-technologique/
│   └── .gitkeep
├── 13-ressources/
│   └── .gitkeep
├── 90-archives/
│   └── .gitkeep
│
├── README-Fr.md
├── README-En.md
└── LICENSE
```

## 5. Comportement et précautions

Le script applique les règles suivantes :

- Si aucun nom n'est fourni, il affiche un message d'utilisation et s'arrête.
- Si le nom ne respecte pas les conventions, il affiche une erreur et s'arrête.
- Si le dossier cible existe déjà et n'est pas vide, il refuse de poursuivre.
- Si le dossier cible n'existe pas, il le crée.
- Si le dossier cible existe mais est vide, il peut l'utiliser.
- Il ne remplace pas les fichiers `README` ou `LICENSE` déjà présents.
- Il ajoute les fichiers `.gitkeep` nécessaires aux dossiers.

Le script ne crée pas automatiquement le repository distant sur GitHub ou GitLab et n'initialise pas Git. Ces opérations restent indépendantes.

## 6. Initialisation Git après création

Une fois la structure créée, se placer dans le nouveau repository :

```bash
cd learn-java
```

Initialiser Git :

```bash
git init
```

Ajouter les fichiers :

```bash
git add .
```

Créer le premier commit :

```bash
git commit -m "Initialisation du repository"
```

La connexion à un repository distant et le premier `git push` peuvent ensuite être effectués selon la plateforme utilisée.

## 7. Évolutions possibles

Le script constitue une première brique d'automatisation pour Personal Knowledge Libraries.

D'autres scripts pourront être ajoutés progressivement :

| Script | Responsabilité |
|---|---|
| `create-personal-knowledge-repo.sh` | Création de la structure d'un repository thématique |
| `create-document.sh` | Création d'un document à partir d'un modèle |
| `generate-index.sh` | Génération automatique des index de connaissances |
| `check-repository.sh` | Vérification de la conformité d'un repository avec le template |

L'objectif à terme est de disposer d'un ensemble d'outils communs permettant de maintenir une organisation cohérente, évolutive et automatisable de toutes les bibliothèques de connaissances.
'''
path = Path("/mnt/data/script-creation-repository-personal-knowledge.md")
path.write_text(content, encoding="utf-8")
print(path, path.stat().st_size)
