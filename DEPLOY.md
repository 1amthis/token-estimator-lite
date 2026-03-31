# Deploiement GitHub Pages

`version-codex/index.html` est une page statique autonome. Elle peut etre publiee telle quelle sur GitHub Pages.

## Option recommandee: repo dedie pour cette page

1. Genere le dossier publiable:

   ```bash
   cd /home/dupuy/codex/token_estimator/lite/version-codex
   bash build-site.sh
   ```

2. Cree un repo GitHub vide, par exemple `token-estimator-lite`.

3. Pousse le contenu de `site/` vers ce repo:

   ```bash
   cd /home/dupuy/codex/token_estimator/lite/version-codex/site
   git init
   git add .
   git commit -m "Initial GitHub Pages site"
   git branch -M main
   git remote add origin git@github.com:<user>/<repo>.git
   git push -u origin main
   ```

4. Dans GitHub:
   Settings -> Pages -> Build and deployment -> Source: `Deploy from a branch`

5. Selectionne:
   Branch: `main`
   Folder: `/(root)`

6. L'URL sera de la forme:
   `https://<user>.github.io/<repo>/`

## Option monorepo: publier seulement `lite/version-codex`

Le repo actuel a pour racine `/home/dupuy/codex/token_estimator`, alors que la page vit dans `lite/version-codex/`.

Dans ce cas, ajoute ce fichier a la racine du repo:

`.github/workflows/deploy-version-codex.yml`

Tu peux partir du template deja prepare ici:

`/home/dupuy/codex/token_estimator/lite/version-codex/deploy-version-codex.yml.template`

Le workflow copiera `lite/version-codex/index.html` dans un artefact Pages et le publiera automatiquement.

## Notes

- `site/.nojekyll` est cree pour eviter les surprises avec le traitement Jekyll de GitHub Pages.
- La page essaie de lire les prix live depuis `https://openrouter.ai/api/v1/models`.
- Si cette requete est bloquee par le navigateur ou indisponible, la page reste fonctionnelle avec les prix fallback embarques.
