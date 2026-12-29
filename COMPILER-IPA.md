# Compiler Piano Facile en .ipa

## Cas 1 — Tu as un Mac (le plus simple, gratuit pour ton propre iPhone)
1. Installe **Xcode** depuis le Mac App Store (gratuit).
2. Dézippe le projet et ouvre `PianoFacile.xcodeproj`.
3. Menu **Xcode > Settings > Accounts** : ajoute ton compte Apple.
4. Clique le projet **PianoFacile** à gauche, cible **PianoFacile**, onglet **Signing & Capabilities** : coche *Automatically manage signing* et choisis ton équipe (ton nom, « Personal Team » si compte gratuit).
5. Branche ton iPhone, choisis-le comme destination en haut, puis bouton **▶** : l'appli s'installe directement sur ton iPhone.
   - Avec un compte Apple gratuit, l'appli expire après **7 jours** : il suffit de relancer ▶ depuis Xcode pour la réinstaller.
   - La première fois, sur l'iPhone : **Réglages > Général > VPN et gestion de l'appareil** pour faire confiance au développeur.
6. Pour obtenir le fichier **.ipa** : destination **Any iOS Device (arm64)**, puis **Product > Archive**. Dans l'Organizer : **Distribute App > Custom > Development > Export**. Le .ipa est dans le dossier choisi.

## Cas 2 — Compilation en ligne de commande (Mac)
```bash
TEAM_ID=TON_TEAM_ID ./build-ipa.sh
```
Le .ipa signé arrive dans `build/ipa/`.

## Cas 3 — Tu n'as pas de Mac
Un .ipa installable exige macOS/Xcode et une signature Apple. Options :
- Emprunter un Mac quelques minutes (Cas 1, gratuit).
- Utiliser un service de Mac dans le cloud ou de CI macOS (ex. Codemagic, GitHub Actions avec un runner macOS) : il faudra y connecter ton compte Apple / tes certificats de signature.
- En attendant, la version HTML fournie s'ajoute à l'écran d'accueil de l'iPhone et fonctionne comme une appli.

## Distribution à d'autres personnes
Pour TestFlight, l'App Store ou un .ipa Ad Hoc installable sur d'autres iPhone, il faut l'adhésion payante à l'**Apple Developer Program** (99 $/an). Avec un compte gratuit, l'installation est limitée à tes propres appareils et expire après 7 jours.

## Sans Mac : compiler dans le cloud (GitHub Actions)
Le projet contient `.github/workflows/build-ipa.yml` : un Mac de GitHub compile l'appli et produit `PianoFacile-unsigned.ipa` (non signé).

1. Crée un compte GitHub gratuit, puis un nouveau dépôt (public = minutes macOS gratuites).
2. Envoie-y le contenu de ce dossier (bouton « uploading an existing file » sur la page du dépôt, ou git).
3. Onglet **Actions** du dépôt : le workflow « Compiler Piano Facile » démarre ; sinon clique **Run workflow**.
4. Quand il est terminé (coche verte), ouvre le run et télécharge l'artefact **PianoFacile-ipa** : il contient le .ipa.

Attention : ce .ipa est **non signé**. Pour l'installer sur ton iPhone, il doit encore être signé avec ton compte Apple (gratuit = valable 7 jours, renouvelable). Cette signature se fait soit sur un Mac/PC avec un outil de sideloading, soit avec un compte Apple Developer payant et des certificats ajoutés en secrets du dépôt.
