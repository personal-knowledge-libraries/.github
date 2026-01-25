# Template – repository

## Présentation

Ce dépôt constitue un **template de référence** destiné à être copié pour chaque nouveau repository thématique au sein de l’organisation **Personal Knowledge Libraries**.

Il définit :
- une **structure de dossiers commune**
- une **méthodologie de classement des connaissances**
- des **conventions claires et durables**

L’objectif est de garantir une organisation cohérente, lisible et évolutive de l’ensemble des connaissances documentées, quel que soit le domaine étudié.

---

## Objectifs du template

- Uniformiser la structure de tous les repositories thématiques
- Faciliter l’apprentissage progressif et structuré  
- Séparer clairement :
  - les fondamentaux
  - les normes et références
  - la pratique
  - l’expérimentation
- Préparer l’automatisation future (versioning, index, scripts)
- Assurer une lisibilité professionnelle et pédagogique

---

## Principe d’utilisation

1. Copier intégralement ce dépôt comme base de travail
2. Renommer le dossier racine avec le nom de la matière  
3. Adapter les contenus sans modifier la structure  
4. Supprimer ou ignorer les dossiers non utilisés si nécessaire  

La structure est volontairement **exhaustive**, mais **non obligatoire à 100 %**.

---

## Structure de référence

```text
<nom-du-theme>/
│
├── 00-information-generales/
├── 01-gouvernance-et-normes/
├── 02-historique-et-evolution/
├── 03-fondamentaux/
├── 04-vocabulaire/
├── 05-themes/
├── 06-outils-et-technologies/
├── 07-methodes-et-pratiques/
├── 08-laboratoire/
├── 09-exercices-et-etudes-de-cas/
├── 10-preparation-aux-evaluations/
├── 11-par-niveau-de-formation/
├── 12-veille-technologique/
├── 13-ressources/
├── 90-archives/
│
├── README-Fr.md
├── README-En.md
└── LICENSE
```

---

## Description des dossiers

### 00-information-generales
Informations globales sur le thème :
- périmètre et objectifs
- prérequis
- conventions spécifiques
- métadonnées (version, dates, auteur)

---

### 01-gouvernance-et-normes
Cadre officiel et institutionnel :
- autorités de référence
- normes et standards
- cadres légaux
- organismes professionnels
- certifications et labels

---

### 02-historique-et-evolution
Compréhension du domaine dans le temps :
- origines
- grandes étapes
- évolutions majeures
- changements de paradigme

---

### 03-fondamentaux
Socle théorique :
- concepts clés
- principes fondamentaux
- modèles
- bases indispensables à la compréhension du domaine

---

### 04-vocabulaire
Référentiel terminologique :
- glossaire
- définitions
- termes techniques
- acronymes explicités

---

### 05-themes
Approfondissement par sous-thèmes :
- un dossier par sous-thème
- organisation libre et évolutive
- possibilité de niveaux ou catégories

---

### 06-outils-et-technologies
Écosystème technique :
- outils
- logiciels
- technologies
- frameworks
- environnements

---

### 07-methodes-et-pratiques
Application structurée :
- méthodologies
- bonnes pratiques
- patterns
- retours d’expérience

---

### 08-laboratoire
Espace d’expérimentation :
- essais
- prototypes
- preuves de concept
- applications
- erreurs et enseignements tirés

Ce dossier est volontairement séparé du reste afin d’encourager l’expérimentation sans impacter le socle théorique.

---

### 09-exercices-et-etudes-de-cas
Mise en pratique :
- exercices
- études de cas
- projets
- applications pédagogiques

---

### 10-preparation-aux-evaluations
Consolidation des acquis :
- quiz
- examens
- entraînements
- corrections
- supports de révision

---

### 11-par-niveau-de-formation
Classement pédagogique :
- par niveau de formation
- par diplôme
- par contexte d’apprentissage
  (académique, professionnel, autoformation)

---

### 12-veille-technologique
Suivi de l’évolution du domaine :
- tendances
- roadmap
- changelog
- signaux faibles

---

### 13-ressources
Sources externes :
- livres
- articles
- cours
- documentations
- références officielles

---

### 90-archives
Historique et obsolescence :
- anciennes versions
- documents périmés
- contenus conservés à titre de référence

---

## Langue

- Les contenus de connaissance sont rédigés principalement en **français**
- Le code et certaines documentations techniques peuvent être en **anglais**
- Les repositories utilisent :
  - README-Fr.md comme documentation principale
  - README-En.md comme documentation secondaire (optionnelle)

---

## Versioning et traçabilité

Chaque document peut, lorsque pertinent, inclure :
- date de création
- date de dernière modification
- version (major.minor.patch)
- auteur

Une automatisation future pourra gérer :
- index globaux
- historiques de modification
- changelogs

---

## Licence

Sauf mention contraire :
- les contenus sont publiés sous licence **Creative Commons BY-NC-SA 4.0**
- le code source éventuellement présent peut être publié sous licence **MIT**

La licence applicable est toujours celle explicitement indiquée dans le dépôt concerné.
