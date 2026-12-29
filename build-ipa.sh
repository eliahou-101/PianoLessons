#!/bin/bash
# Compile Piano Facile et exporte un fichier .ipa (à lancer sur un Mac avec Xcode).
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "${TEAM_ID:-}" ]; then
  echo "Indique ton Team ID Apple, par exemple :"
  echo "  TEAM_ID=ABCDE12345 ./build-ipa.sh"
  echo "Tu le trouves dans Xcode > Settings > Accounts, ou sur developer.apple.com/account (Membership)."
  exit 1
fi

mkdir -p build
sed "s/__TEAM_ID__/${TEAM_ID}/g" ExportOptions.plist > build/ExportOptions.plist

xcodebuild \
  -project PianoFacile.xcodeproj \
  -scheme PianoFacile \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath build/PianoFacile.xcarchive \
  DEVELOPMENT_TEAM="${TEAM_ID}" \
  CODE_SIGN_STYLE=Automatic \
  -allowProvisioningUpdates \
  archive

xcodebuild \
  -exportArchive \
  -archivePath build/PianoFacile.xcarchive \
  -exportPath build/ipa \
  -exportOptionsPlist build/ExportOptions.plist \
  -allowProvisioningUpdates

echo ""
echo "Terminé : le fichier .ipa est dans build/ipa/"
ls -lh build/ipa/*.ipa
