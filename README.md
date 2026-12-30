# Piano Facile — application iPhone

Projet SwiftUI prêt à ouvrir dans Xcode.

## Contenu
- Clavier de piano tactile d'une octave, notes en français
- Leçon guidée « Avia Renanot — Tunis » en do majeur
- Page partition avec tonalité, tempo et accords

## Créer le fichier .ipa
Un fichier .ipa installable doit être compilé et signé avec Xcode sur macOS, avec un compte Apple.

1. Ouvrir `PianoFacile.xcodeproj` dans Xcode.
2. Sélectionner la cible **PianoFacile**, onglet **Signing & Capabilities**.
3. Choisir ton équipe Apple (Team). Xcode créera le certificat et le profil.
4. Pour tester sur ton iPhone : brancher l'iPhone, le choisir comme destination, puis bouton ▶.
5. Pour exporter un .ipa : **Product > Archive**, puis **Distribute App** et choisir le mode de distribution voulu (TestFlight / App Store / Ad Hoc selon ton compte).

> Sans signature Apple, un .ipa ne peut pas s'installer sur un iPhone standard.

Compilation IPA : GitHub Actions (workflow « Compiler Piano Facile »).

Relance compilation : 2026-12-29 17:13.

Relance compilation : 2026-12-29 17:57.

Relance compilation : 2026-12-29 20:12.

Relance compilation : 2026-12-29 21:57.

Relance compilation : 2026-12-29 23:57.

Relance compilation : 2026-12-30 06:04.
