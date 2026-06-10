INSTALLATION GRATUITE AVEC GITHUB PAGES
Application : Suivi Matériel Chantiers synchronisé Supabase

IMPORTANT
GitHub Pages sert uniquement à afficher l'application.
Les données restent dans Supabase.
Donc téléphone + ordinateur affichent les mêmes chantiers si tu te connectes au même compte.

LIENS
GitHub : https://github.com/
GitHub Pages : https://pages.github.com/
Supabase : https://supabase.com/

ÉTAPE 1 - SUPABASE
1. Va sur https://supabase.com/
2. Crée un compte gratuit.
3. Crée un nouveau projet.
4. Va dans SQL Editor.
5. Ouvre le fichier supabase_schema.sql de ce dossier.
6. Copie tout.
7. Colle dans Supabase.
8. Clique sur Run.

ÉTAPE 2 - RÉCUPÉRER LES CLÉS SUPABASE
1. Dans Supabase, va dans Project Settings.
2. Va dans API.
3. Copie :
   - Project URL
   - anon public key

ÉTAPE 3 - GITHUB PAGES
1. Va sur https://github.com/
2. Crée un compte ou connecte-toi.
3. Clique sur New repository.
4. Nom possible : suivi-materiel-chantiers
5. Mets le dépôt en Public.
6. Clique sur Create repository.
7. Clique sur Add file > Upload files.
8. Dépose ces fichiers :
   - index.html
   - .nojekyll
9. Clique sur Commit changes.

ÉTAPE 4 - ACTIVER LE SITE
1. Dans ton dépôt GitHub, va dans Settings.
2. Va dans Pages.
3. Dans Branch, choisis main.
4. Choisis /root.
5. Clique sur Save.
6. Attends 1 à 3 minutes.
7. GitHub donnera un lien du type :
   https://tonpseudo.github.io/suivi-materiel-chantiers/

ÉTAPE 5 - PREMIÈRE CONNEXION
1. Ouvre le lien GitHub Pages.
2. Colle le Project URL Supabase.
3. Colle la anon public key.
4. Crée ton compte utilisateur.
5. Fais la même chose sur téléphone.
6. Les données seront synchronisées.

REMARQUE
Si tu mets à jour l'application plus tard :
1. Retourne dans ton dépôt GitHub.
2. Ouvre index.html.
3. Clique sur le crayon pour modifier.
4. Remplace le contenu par la nouvelle version.
5. Commit changes.
