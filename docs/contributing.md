---
sidebar_position: 99
title: Contribuer
description: Apprenez à contribuer à la documentation du SophiaHackLab
---

# Contribuer à la documentation du SophiaHackLab

Bienvenue dans le dépôt de documentation du SophiaHackLab!

## Sommaire

- [Démarrage rapide](#démarrage-rapide)
- [Configuration de développement](#configuration-de-développement)
- [Guide de contribution](#guide-de-contribution)
- [Ajouter de nouveaux projets](#ajouter-de-nouveaux-projets)
- [Standards de documentation](#standards-de-documentation)
- [Processus de Pull Request](#processus-de-pull-request)
- [Code de conduite](#code-de-conduite)
- [Ressources et aide](#ressources-et-aide)

---

## Démarrage rapide

### Option 1: Contribution depuis le navigateur (recommandé pour les petites modifications)

**Pas d'installation requise!** Contribuez directement depuis votre navigateur.

**Éditer une page existante:**
1. Cliquez sur **"Modifier cette page"** en bas de n'importe quelle page de documentation
2. Éditez le fichier Markdown dans l'éditeur GitHub
3. Proposez vos changements via une pull request

**Ajouter un nouveau fichier:**
1. Visitez le [dépôt GitHub](https://github.com/SophiaHackLab/docusaurus)
2. Naviguez vers `docs/` ou un sous-dossier de projet
3. Cliquez sur **"Add file"** > **"Create new file"**
4. Rédigez votre contenu et créez une pull request

### Option 2: Configuration de développement local (pour les modifications complexes)

**Prérequis:**
- Node.js 20+
- npm 10+
- Git
- Connaissance de base de Markdown

**Installation rapide:**
```bash
# Cloner et installer
git clone https://github.com/SophiaHackLab/docusaurus.git
cd docusaurus
npm install

# Installer les navigateurs pour les tests
npx playwright install --with-deps

# Démarrer le développement
npm start
```

Le site s'ouvre à `http://localhost:3000` avec rechargement automatique.

---

## Configuration de développement

### Workflow de développement

**1. Développement local avec rechargement automatique:**
```bash
npm start  # Le site s'ouvre à http://localhost:3000
```

**2. Construction et prévisualisation de production:**
```bash
npm run build    # Construire le site
npm run serve    # Servir la construction de production
```

**3. Tests (REQUIS avant toute PR):**
```bash
npm run test:local   # Suite complète: build + tests sur 3 navigateurs
npm run test:report  # Voir le rapport HTML des tests
```

### Configuration des tests Playwright

Notre suite de tests contient 23 tests qui s'exécutent sur 3 navigateurs (Chromium, Firefox, WebKit), soit 69 exécutions au total.

**Navigateurs Playwright:**
```bash
npx playwright install --with-deps
```

**Exigences de test:**
- ✅ Tous les tests doivent passer (23 tests × 3 navigateurs = 69 exécutions)
- ✅ Tests réussis sur les 3 navigateurs (Chromium, Firefox, WebKit)
- ✅ Construction sans erreur
- ✅ Aucun lien brisé

**Rapports générés:**
- HTML interactif: `test-results/html/index.html`
- JUnit XML: `test-results/junit.xml`
- Captures d'écran des échecs

### Commandes courantes

```bash
# Développement
npm start              # Serveur de développement
npm run build          # Construction de production
npm run serve          # Servir la construction

# Tests
npm run test:local     # Suite complète (recommandé)
npm run test:e2e       # Tests e2e uniquement
npm run test:report    # Ouvrir le rapport HTML

# Maintenance
npm run clear          # Vider le cache
npm install            # Mettre à jour les dépendances
```

---

## Guide de contribution

### Types de contributions acceptées

- 📝 **Documentation** - Corriger, clarifier, ajouter des exemples
- 🎯 **Projets** - Ajouter ou mettre à jour la documentation de projet
- ✨ **Fonctionnalités** - Améliorer le site
- 🐛 **Corrections** - Liens brisés, formatage, fautes de frappe
- 🧪 **Tests** - Ajouter ou améliorer la couverture de tests
- 🎨 **Design** - Améliorer le style et l'UX

### Workflow de contribution

```mermaid
graph TD
    A[Cloner le dépôt] --> B[Créer une branche]
    B --> C[Effectuer des modifications]
    C --> D[Tester localement]
    D --> E{Tests OK ?}
    E -->|Non| C
    E -->|Oui| F[Commit & Push]
    F --> G[Créer Pull Request]
    G --> H[Tests CI]
    H --> I{CI OK ?}
    I -->|Non| C
    I -->|Oui| J[Revue de code]
    J --> K{Approuvé ?}
    K -->|Modifications| C
    K -->|Oui| L[Fusion & Déploiement]
```

### Étapes de contribution

**1. Créer une branche:**
```bash
git checkout -b feature/descriptive-name
```

**2. Effectuer vos modifications:**
- Fichiers markdown: `docs/`
- Images: `static/img/`
- Configuration: `docusaurus.config.ts`

**3. Tester localement:**
```bash
npm start              # Prévisualiser les changements
npm run test:local     # Exécuter tous les tests
```

**4. Commit et push:**
```bash
git add .
git commit -m "Description concise des changements"
git push origin feature/descriptive-name
```

**5. Créer une Pull Request:**
- Ouvrir une PR sur GitHub
- Remplir le modèle de description
- Attendre la revue de code et l'approbation

### Synchronisation avec main

Avant de créer une PR, synchronisez avec la branche principale:
```bash
git checkout main
git pull origin main
git checkout your-branch
git rebase main
```

---

## Ajouter de nouveaux projets

### Structure requise

Chaque projet doit inclure deux fichiers dans `docs/projects/nom-projet/`:

**1. README.md** - Documentation principale:
```markdown
# Nom du projet

## Aperçu
Description courte du projet.

## Description
Détails, objectifs, état actuel.

## Technologies
Outils et frameworks utilisés.

## Équipe
Responsables et contributeurs principaux.

## S'impliquer
Comment rejoindre et contribuer.

## Ressources
Liens vers dépôts, docs, ressources externes.

## Contact
Coordonnées de l'équipe.
```

**2. CONTRIBUTING.md** - Guide de contribution:
```markdown
# Contribuer à [Nom du projet]

## Configuration
Instructions d'installation et de configuration.

## Structure
Organisation des fichiers et répertoires.

## Standards
Conventions de code et pratiques.

## Tests
Procédures de test spécifiques.
```

### Étapes de création

**1. Créer le répertoire:**
```bash
mkdir -p docs/projects/nom-projet
```

**2. Créer les fichiers requis** (README.md et CONTRIBUTING.md)

**3. Vérifier l'affichage:**
```bash
npm start  # Vérifier que le projet apparaît dans la barre latérale
```

**4. Ajouter des tests dans `tests/projects.spec.ts`:**
```typescript
test('should load Nom Project page', async ({ page }) => {
  await page.goto('/docs/projects/nom-projet');
  await expect(page).toHaveTitle(/Nom Project/);
  const mainContent = page.locator('article, main').first();
  await expect(mainContent).toBeVisible();
});
```

---

## Standards de documentation

### Conventions Markdown

**Structure:**
- Langage clair et concis
- Titres hiérarchiques: H1 (titre), H2 (sections), H3 (sous-sections)
- Listes pour les étapes et points
- Images dans `static/img/` (utilisez avec parcimonie)

**Code:**
```bash
# Toujours spécifier le langage pour la coloration syntaxique
npm install

# Ajouter des commentaires pour le code complexe
npm start  # Démarre le serveur de développement
```

**Liens:**
- Internes: chemins relatifs `[Projet](../projects/rov/README.md)`
- Externes: URLs absolues `[Docusaurus](https://docusaurus.io/)`

### Nomenclature

- **Répertoires:** minuscules-avec-tirets (`nom-projet`)
- **Fichiers standards:** MAJUSCULES (`README.md`, `CONTRIBUTING.md`)
- **Autres fichiers:** minuscules-descriptifs (`guide-installation.md`)

### Frontmatter

Configurez les métadonnées de page:
```markdown
---
sidebar_position: 1
title: Titre personnalisé
description: Description SEO
---
```

---

## Processus de Pull Request

### Avant de créer une PR

1. **Synchronisez avec la branche main:**
   ```bash
   git checkout main
   git pull origin main
   git checkout your-branch
   git rebase main
   ```

2. **Exécutez les tests localement:**
   ```bash
   npm run test:local
   ```

3. **Révisez vos modifications:**
   ```bash
   git diff main
   ```

### Créer une Pull Request

1. **Poussez votre branche:**
   ```bash
   git push origin your-branch
   ```

2. **Ouvrez une PR sur GitHub:**
   - Cliquez sur "New Pull Request"
   - Sélectionnez `main` comme branche de base
   - Sélectionnez votre branche comme branche de comparaison

3. **Remplissez le modèle de PR:**
   - **Titre:** Résumé clair et descriptif
   - **Description:** Quelles modifications vous avez effectuées et pourquoi
   - **Tests:** Confirmez que vous avez exécuté les tests localement
   - **Captures d'écran:** Ajoutez si vous avez modifié l'UI/le style

4. **Soumettez pour révision**

### Exigences de PR

Votre PR doit:
- ✅ Réussir tous les tests automatisés (GitHub Actions)
- ✅ Avoir une description claire
- ✅ Référencer les issues liées (le cas échéant)
- ✅ Suivre les standards de documentation
- ✅ Ne pas introduire de liens brisés
- ✅ Se construire avec succès

### Processus de révision

1. **Vérifications automatisées** exécutées via GitHub Actions:
   - Vérification de la construction
   - Tests E2E (23 tests sur 3 navigateurs = 69 exécutions)
   - Génération de rapports de test (JUnit XML et HTML)

2. **Révision manuelle** par les mainteneurs:
   - Qualité du code
   - Clarté de la documentation
   - Cohérence avec les standards du projet

3. **Incorporation des retours:**
   - Répondez aux commentaires de révision
   - Poussez les mises à jour vers votre branche
   - Demandez une nouvelle révision

4. **Fusion:**
   - Une fois approuvé, votre PR sera fusionnée
   - Le site sera automatiquement déployé sur GitHub Pages

---

## Code de conduite

### Nos valeurs

En tant que hackerspace collaboratif, SophiaHackLab valorise:

- **Inclusivité** - Accueillir les personnes de tous horizons
- **Respect** - Traiter tout le monde avec gentillesse et considération
- **Collaboration** - Travailler ensemble, partager les connaissances
- **Créativité** - Encourager l'expérimentation et l'innovation
- **Ouverture** - Partager les idées et les ressources librement

### Comportement attendu

- Soyez respectueux et attentionné dans toutes les interactions
- Fournissez des retours constructifs
- Aidez les autres à apprendre et à grandir
- Créditez les autres pour leurs contributions
- Accueillez les nouveaux venus et aidez-les à démarrer

### Comportement inacceptable

- Harcèlement ou discrimination de toute nature
- Commentaires irrespectueux ou inflammatoires
- Attaques personnelles ou trolling
- Publication d'informations privées d'autrui
- Autre conduite inappropriée pour un cadre professionnel

### Signalement de problèmes

Si vous vivez ou êtes témoin d'un comportement inacceptable:
- Contact: crew@shl.contact
- Les mainteneurs examineront et prendront les mesures appropriées
- Tous les signalements seront traités de manière confidentielle

---

## Ressources et aide

### Documentation du projet

- [README.md](https://github.com/SophiaHackLab/docusaurus/blob/main/README.md) - Vue d'ensemble du projet et configuration
- [DEPLOYMENT.md](https://github.com/SophiaHackLab/docusaurus/blob/main/DEPLOYMENT.md) - Instructions de déploiement

### Documentation externe

- [Docusaurus](https://docusaurus.io/docs) - Framework de documentation
- [Playwright](https://playwright.dev/) - Tests E2E
- [GitHub Actions](https://docs.github.com/en/actions) - CI/CD
- [Markdown Guide](https://www.markdownguide.org/) - Syntaxe Markdown

### Support

**Questions sur la documentation:**
- Issues GitHub
- Canaux communautaires SHL
- crew@shl.contact

**Problèmes techniques:**
- Issues GitHub existantes
- [DEPLOYMENT.md](https://github.com/SophiaHackLab/docusaurus/blob/main/DEPLOYMENT.md)
- Documentation Docusaurus

**À propos du SophiaHackLab:**
- **Web:** https://www.shl.contact/
- **Email:** crew@shl.contact
- **Visite:** Space Antipolis, Bâtiment 9, Sophia-Antipolis

### Structure du projet

```
docusaurus/
├── .github/workflows/      # CI/CD GitHub Actions
├── docs/                   # Fichiers Markdown
│   ├── intro.md
│   └── projects/           # Documentation des projets
├── src/                    # Composants React & pages
├── static/                 # Ressources statiques (images)
├── tests/                  # Tests E2E Playwright
├── docusaurus.config.ts    # Configuration principale
├── playwright.config.ts    # Configuration des tests
└── package.json           # Dépendances et scripts
```

### Référence rapide

**Commandes npm:**
```bash
npm start          # Dev server
npm run build      # Production build
npm run serve      # Serve build
npm run test:local # Tests complets
npm run test:report # Rapport HTML
npm run clear      # Vider cache
```

**Commandes Git:**
```bash
git checkout -b feature/nom    # Créer branche
git add . && git commit -m ""  # Commit
git push origin feature/nom    # Push
git checkout main && git pull  # Sync main
git rebase main                # Rebase sur main
```

---

**Merci de contribuer au SophiaHackLab!** 🚀

**Liens utiles:**
[Site web](https://www.shl.contact/) | [Dépôt GitHub](https://github.com/SophiaHackLab/docusaurus) | [Site de documentation](https://sophiahacklab.github.io/docusaurus/)
