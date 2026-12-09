#!/usr/bin/env bash
# Run on the PC that builds Waves, from this repo's folder:
#   bash waves/set-config.sh D:/dev/baaki/apps/mobile
# Packs the app's local config files and stores them as the BUILD_ARGS secret
# of this repo. Nothing is printed and nothing is committed.
set -euo pipefail
APP=${1:?path to apps/mobile}
cd "$APP"
FILES=()
for f in .env .env.local google-services.json GoogleService-Info.plist; do
  [ -f "$f" ] && FILES+=("$f")
done
[ ${#FILES[@]} -gt 0 ] || { echo "No config files found in $APP"; exit 1; }
echo "Packing: ${FILES[*]}"
tar -cz "${FILES[@]}" | base64 | tr -d '\n' | gh secret set BUILD_ARGS -R dmadan86/waves-testers
echo "Secret BUILD_ARGS set"
