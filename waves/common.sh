#!/usr/bin/env bash
# Shared setup for the Waves builds. Sourced from android.sh / ios.sh with the
# working directory at the app folder (src/apps/mobile).
#
# The workflow gives Node 20 and npm; Waves is a pnpm monorepo that needs Node 24
# and pnpm 11, so both are installed here, under $HOME, without sudo.
#
# The app's config files are not in the Waves repo (.env, .env.local,
# google-services.json, GoogleService-Info.plist). They arrive as one secret,
# BUILD_ARGS: a base64 tar.gz made on the owner's PC by waves/set-config.sh.
set -euo pipefail
APP=$(pwd)
REPO=$(cd ../.. && pwd)

if [ -z "${BUILD_ARGS_SECRET:-}" ]; then
  echo "BUILD_ARGS secret missing: run waves/set-config.sh on the PC that builds Waves" >&2
  exit 1
fi
printf '%s' "$BUILD_ARGS_SECRET" | base64 -d | tar -xz -C "$APP"
# Release builds block screenshots unless this is set: without it every tester
# screenshot (and every card of the map) is black.
export EXPO_PUBLIC_ALLOW_SCREENSHOTS=1
# Phone sign-in on the CI emulator: Play Integrity fails there, so Firebase falls back to
# reCAPTCHA. This skips app verification, which Firebase allows only for test numbers.
export EXPO_PUBLIC_PHONE_TEST_MODE=1

export N_PREFIX="$HOME/.n"
export PATH="$N_PREFIX/bin:$PATH"
if ! node -v 2>/dev/null | grep -q '^v24'; then
  npx -y n@10 24 >/dev/null
fi
hash -r
npm install -g pnpm@11.20.0 >/dev/null
echo "node $(node -v), pnpm $(pnpm -v)"

cd "$REPO"
pnpm install --frozen-lockfile --filter "@waves/mobile..."
cd "$APP"

# Tester builds only: show the Forecast and Reminders preview switches in Profile. The app hides
# them unless the build is a dev build or its id ends in ".preview" (src/lib/forecast/enabled.ts);
# this copy of the source is built for the testers and thrown away. Warn if the app changed.
SWITCH=src/lib/forecast/enabled.ts
if grep -q 'return __DEV__ ||' "$SWITCH"; then
  sed -i.bak 's/return __DEV__ ||/return true ||/' "$SWITCH" && rm -f "$SWITCH.bak"
else
  echo "warning: $SWITCH changed: the preview switches may be hidden in this build" >&2
fi
