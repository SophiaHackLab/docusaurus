# Plan de Francisation du Site SophiaHackLab

## Vue d'ensemble

Ce document détaille les tâches nécessaires pour convertir le site web SophiaHackLab de l'anglais vers le français natif, avec un style professionnel et académique.

**Note importante** : Les articles de blog sont déjà en français et ne seront pas modifiés car ils ont été publiés.

---

## Analyse de l'état actuel

### Contenu anglais à traduire
- Configuration du site (titre, slogan, navigation, pied de page)
- Page d'accueil React (composants, textes, descriptions)
- Toute la documentation (/docs/)
- Guide de contribution (contributing.md - 650+ lignes)
- Documentation des projets (ROV, Triviak, Fête de la Science)
- Chaînes de l'interface utilisateur du thème Docusaurus

### Contenu déjà en français
- ✓ Tous les articles de blog (3 articles publiés)
- ✓ Tags du blog (majoritairement en français)

---

## Phase 1 : Configuration de l'internationalisation (i18n)

### Tâche 1.1 : Activer le support multilingue
**Fichier** : `docusaurus.config.ts`

**Actions** :
- Modifier la configuration i18n :
  ```typescript
  i18n: {
    defaultLocale: 'fr',
    locales: ['fr'],
  }
  ```
- Mettre à jour l'URL de base si nécessaire
- Configurer les chemins de traduction

**Priorité** : Critique
**Estimation** : 15 minutes

### Tâche 1.2 : Générer les fichiers de traduction du thème
**Commande** : `npm run write-translations -- --locale fr`

**Actions** :
- Exécuter la commande pour créer la structure `/i18n/fr/`
- Vérifier la création des répertoires :
  - `i18n/fr/docusaurus-theme-classic/`
  - `i18n/fr/docusaurus-plugin-content-docs/`
  - `i18n/fr/docusaurus-plugin-content-blog/`

**Priorité** : Critique
**Estimation** : 5 minutes

---

## Phase 2 : Configuration et métadonnées du site

### Tâche 2.1 : Traduire la configuration principale
**Fichier** : `docusaurus.config.ts`

**Éléments à traduire** :
- `title`: "SophiaHackLab" (conserver ou ajouter sous-titre)
- `tagline`: "A collaborative hackerspace for engineers, artists, scientists, and entrepreneurs"
  - → "Un hackerspace collaboratif pour ingénieurs, artistes, scientifiques et entrepreneurs"
- Labels de navigation :
  - "Tutorial" → "Documentation"
  - "Blog" → "Blog" (identique)
  - "GitHub" → "GitHub" (identique)
- Sections du pied de page :
  - "Docs" → "Documentation"
  - "Tutorial" → "Tutoriel"
  - "Community" → "Communauté"
  - "More" → "Plus"
  - Copyright (déjà partiellement en français)

**Style** : Académique, professionnel, français natif
**Priorité** : Haute
**Estimation** : 30 minutes

### Tâche 2.2 : Traduire les métadonnées des auteurs
**Fichier** : `blog/authors.yml`

**Éléments à traduire** :
- `title`: "Collaborative Hackerspace in Sophia-Antipolis"
  - → "Hackerspace collaboratif à Sophia-Antipolis"
- `url`: Conserver
- `image_url`: Conserver

**Priorité** : Moyenne
**Estimation** : 5 minutes

### Tâche 2.3 : Traduire les descriptions des tags
**Fichier** : `blog/tags.yml`

**Actions** :
- Traduire les descriptions des tags en français académique
- Conserver les labels en français (déjà faits)
- S'assurer de la cohérence terminologique

**Priorité** : Moyenne
**Estimation** : 15 minutes

---

## Phase 3 : Composants React et page d'accueil

### Tâche 3.1 : Traduire la page d'accueil principale
**Fichier** : `src/pages/index.tsx`

**Éléments à traduire** :
- Bouton : "Explore Our Space" → "Explorez notre espace"
- Description dans l'en-tête (si présente)
- Métadonnées de la page
- Texte alternatif des images

**Style** : Professionnel, accueillant, académique
**Priorité** : Haute
**Estimation** : 20 minutes

### Tâche 3.2 : Traduire le composant HomepageFeatures
**Fichier** : `src/components/HomepageFeatures/index.tsx`

**Éléments à traduire** :

1. **Feature 1** : "Collaborative Space"
   - Titre → "Espace collaboratif"
   - Description → Traduire en français natif académique

2. **Feature 2** : "Open Knowledge"
   - Titre → "Savoir ouvert"
   - Description → Traduire en français natif académique

3. **Feature 3** : "Experimental Culture"
   - Titre → "Culture expérimentale"
   - Description → Traduire en français natif académique

**Attention** : Respecter la syntaxe JSX lors de la traduction
**Style** : Académique, inspirant, professionnel
**Priorité** : Haute
**Estimation** : 45 minutes

### Tâche 3.3 : Traduire la page Markdown exemple
**Fichier** : `src/pages/markdown-page.md`

**Actions** :
- Traduire tout le contenu en français
- Adapter les exemples si nécessaire

**Priorité** : Basse
**Estimation** : 10 minutes

---

## Phase 4 : Chaînes de l'interface utilisateur du thème

### Tâche 4.1 : Traduire les chaînes du thème classique
**Répertoire** : `i18n/fr/docusaurus-theme-classic/`

**Fichiers JSON à traduire** :
- `navbar.json` : Navigation
- `footer.json` : Pied de page
- `toc.json` : Table des matières
- `docs.json` : Interface documentation
- `blog.json` : Interface blog
- Tous les autres fichiers JSON générés

**Éléments typiques** :
- "Next" → "Suivant"
- "Previous" → "Précédent"
- "Edit this page" → "Modifier cette page"
- "Last updated on" → "Dernière mise à jour le"
- "Reading time" → "Temps de lecture"
- "Search" → "Rechercher"
- "Back to top" → "Retour en haut"
- "Docs sidebar" → "Barre latérale"
- "Toggle navigation bar" → "Basculer la barre de navigation"

**Style** : Français standard, interface claire
**Priorité** : Haute
**Estimation** : 1-2 heures

### Tâche 4.2 : Traduire les chaînes du plugin docs
**Répertoire** : `i18n/fr/docusaurus-plugin-content-docs/`

**Fichiers à traduire** :
- Métadonnées de navigation
- Catégories de la barre latérale
- Titres de sections

**Priorité** : Haute
**Estimation** : 30 minutes

### Tâche 4.3 : Traduire les chaînes du plugin blog
**Répertoire** : `i18n/fr/docusaurus-plugin-content-blog/`

**Note** : Les articles sont déjà en français, seules les métadonnées UI doivent être traduites

**Éléments** :
- "Blog" → "Blog"
- "Recent posts" → "Articles récents"
- "Archive" → "Archives"
- "Read more" → "Lire la suite"

**Priorité** : Moyenne
**Estimation** : 15 minutes

---

## Phase 5 : Documentation principale

### Tâche 5.1 : Traduire la page d'introduction
**Fichier** : `docs/intro.md`

**Contenu** : Tutoriel Docusaurus générique
**Actions** :
- Traduire intégralement en français académique
- Adapter les exemples si nécessaire
- Conserver les liens vers la documentation externe

**Priorité** : Haute
**Estimation** : 1 heure

### Tâche 5.2 : Traduire le guide de contribution
**Fichier** : `docs/contributing.md`

**Contenu** : Guide exhaustif de 650+ lignes
**Actions** :
- Traduire intégralement en français professionnel
- Maintenir la structure et le formatage
- Adapter les exemples de code si nécessaire
- Vérifier la cohérence terminologique (pull request, commit, etc.)

**Style** : Professionnel, précis, académique
**Priorité** : Critique (document clé pour les contributeurs)
**Estimation** : 3-4 heures

### Tâche 5.3 : Traduire la page de rapports de tests
**Fichier** : `docs/test-reports.md`

**Actions** :
- Traduire le contenu
- Adapter les descriptions techniques

**Priorité** : Moyenne
**Estimation** : 15 minutes

---

## Phase 6 : Documentation des projets

### Tâche 6.1 : Projet "Fête de la Science"
**Répertoire** : `docs/projects/fete_de_la_science/`

**Fichiers à traduire** :
1. `README.md` - Description du projet
2. `CONTRIBUTING.md` - Guide de contribution
3. `TODO.md` - Liste des tâches

**Style** : Académique, vulgarisation scientifique
**Priorité** : Haute
**Estimation** : 2 heures

### Tâche 6.2 : Projet "ROV" (Robot sous-marin)
**Répertoire** : `docs/projects/rov/`

**Fichiers à traduire** :
1. `README.md` - Description du projet ROV
2. `CONTRIBUTING.md` - Guide de contribution
3. `TODO.md` - Liste des tâches

**Style** : Technique, académique, précis
**Priorité** : Haute
**Estimation** : 2 heures

### Tâche 6.3 : Projet "Triviak Mini"
**Répertoire** : `docs/projects/triviak/mini/`

**Fichiers à traduire** :
1. `README.md` - Template minimal
2. `CONTRIBUTING.md` - Guide de contribution
3. `TODO.md` - Liste des tâches

**Style** : Professionnel, technique
**Priorité** : Moyenne
**Estimation** : 1.5 heures

### Tâche 6.4 : Projet "Triviak Real"
**Répertoire** : `docs/projects/triviak/real/`

**Fichiers à traduire** :
1. `README.md` - Description complète
2. `CONTRIBUTING.md` - Guide de contribution
3. `TODO.md` - Liste des tâches

**Style** : Professionnel, technique
**Priorité** : Moyenne
**Estimation** : 1.5 heures

---

## Phase 7 : Configuration de la barre latérale

### Tâche 7.1 : Traduire sidebars.ts (si nécessaire)
**Fichier** : `sidebars.ts`

**Actions** :
- Vérifier la configuration actuelle (auto-générée)
- Si des labels personnalisés existent, les traduire
- S'assurer que la structure fonctionne avec les fichiers traduits

**Priorité** : Moyenne
**Estimation** : 30 minutes

---

## Phase 8 : Tests et validation

### Tâche 8.1 : Build et vérification locale
**Commandes** :
```bash
npm run build
npm run serve
```

**Actions de validation** :
- Vérifier que le site se construit sans erreurs
- Tester la navigation dans toutes les sections
- Vérifier l'affichage des caractères français (accents, cédilles)
- Tester sur différents navigateurs

**Priorité** : Critique
**Estimation** : 1 heure

### Tâche 8.2 : Vérification de la cohérence terminologique
**Actions** :
- Créer un glossaire des termes techniques
- Vérifier l'uniformité des traductions
- S'assurer du respect du style académique
- Vérifier les accords grammaticaux

**Priorité** : Haute
**Estimation** : 1 heure

### Tâche 8.3 : Tests E2E avec Playwright
**Commandes** :
```bash
npx playwright test
```

**Actions** :
- Exécuter la suite de tests complète
- Corriger les tests si nécessaire (textes attendus en français)
- Vérifier les trois navigateurs (Chromium, Firefox, WebKit)

**Priorité** : Haute
**Estimation** : 1 heure

### Tâche 8.4 : Révision éditoriale complète
**Actions** :
- Relecture de tous les contenus traduits
- Vérification du style académique et professionnel
- Correction des fautes d'orthographe et de grammaire
- Validation par un locuteur natif si possible

**Priorité** : Critique
**Estimation** : 2-3 heures

---

## Phase 9 : Déploiement

### Tâche 9.1 : Mise à jour de la configuration de déploiement
**Fichiers** : `.github/workflows/deploy.yml`, `.github/workflows/test.yml`

**Actions** :
- Vérifier que les workflows CI/CD fonctionnent avec la nouvelle config
- Tester le build sur GitHub Actions
- S'assurer que la variable BUILD_FOR_GITHUB_PAGES fonctionne

**Priorité** : Critique
**Estimation** : 30 minutes

### Tâche 9.2 : Déploiement sur GitHub Pages
**Actions** :
- Commit des changements sur une branche dédiée
- Créer une pull request
- Révision et validation
- Merge et déploiement automatique

**Priorité** : Critique
**Estimation** : 30 minutes

---

## Récapitulatif des priorités

### Priorité CRITIQUE (à faire en premier)
1. Configuration i18n (Tâche 1.1, 1.2)
2. Guide de contribution (Tâche 5.2)
3. Tests et validation (Tâches 8.1, 8.4)
4. Déploiement (Tâches 9.1, 9.2)

### Priorité HAUTE
1. Configuration du site (Tâche 2.1)
2. Page d'accueil (Tâches 3.1, 3.2)
3. Chaînes UI du thème (Tâches 4.1, 4.2)
4. Documentation principale (Tâche 5.1)
5. Projets Fête de la Science et ROV (Tâches 6.1, 6.2)

### Priorité MOYENNE
1. Métadonnées blog (Tâches 2.2, 2.3)
2. Chaînes blog (Tâche 4.3)
3. Projets Triviak (Tâches 6.3, 6.4)
4. Configuration sidebar (Tâche 7.1)

### Priorité BASSE
1. Page Markdown exemple (Tâche 3.3)

---

## Estimation totale

**Temps total estimé** : 25-30 heures de travail

**Répartition** :
- Configuration et setup : 2 heures
- Composants React : 2 heures
- Interface utilisateur : 3 heures
- Documentation principale : 5 heures
- Documentation projets : 7 heures
- Tests et validation : 5 heures
- Déploiement : 1 heure

---

## Recommandations de style

### Style académique et professionnel
- Utiliser le vouvoiement pour les guides formels
- Employer un vocabulaire précis et technique
- Éviter les anglicismes sauf termes consacrés (e.g., "pull request", "commit")
- Privilégier les phrases complètes et structurées
- Maintenir un ton neutre et objectif

### Termes techniques à conserver en anglais
- GitHub, pull request, commit, push, merge
- Markdown, React, TypeScript, Docusaurus
- Blog, web, site, npm, node

### Termes à traduire systématiquement
- "Tutorial" → "Tutoriel" ou "Documentation"
- "Community" → "Communauté"
- "Contributor" → "Contributeur"
- "Guide" → "Guide"
- "Documentation" → "Documentation"
- "Project" → "Projet"

---

## Notes importantes

1. **Ne pas toucher aux articles de blog** : Les 3 articles existants sont déjà publiés en français
2. **Cohérence terminologique** : Maintenir un glossaire pendant la traduction
3. **Tests** : Tester après chaque phase majeure
4. **Validation** : Faire relire par un locuteur natif
5. **Git** : Travailler sur une branche dédiée (ex: `feature/french-translation`)
6. **Sauvegarde** : Garder les versions anglaises en backup si besoin de référence

---

## Prochaines étapes suggérées

1. Créer une branche Git : `git checkout -b feature/french-translation`
2. Commencer par la Phase 1 (configuration i18n)
3. Procéder phase par phase en validant après chaque étape
4. Créer des commits atomiques pour faciliter la révision
5. Ouvrir une pull request pour révision avant merge

---

**Document créé le** : 2025-12-19
**Dernière mise à jour** : 2025-12-19
**Version** : 1.0
