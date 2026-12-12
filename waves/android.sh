#!/usr/bin/env bash
# Android build of Waves for the emulator. Output: waves.apk in the app folder.
# Release build (bundled JS, no Metro), debug-signed: withReleaseSigning falls
# back to the debug key when no upload key is configured, which is what we want.
. "$GITHUB_WORKSPACE/waves/common.sh"
CI=1 pnpm exec expo prebuild --platform android --clean --no-install
cd android
./gradlew :app:assembleRelease -PreactNativeArchitectures=x86_64 --no-daemon
cd ..
cp "$(find android/app/build/outputs/apk/release -name '*.apk' | head -1)" waves.apk
