#!/usr/bin/env bash
# iOS Simulator build of Waves (arm64, unsigned). Output: waves-sim.app in the app folder.
. "$GITHUB_WORKSPACE/waves/common.sh"
CI=1 pnpm exec expo prebuild --platform ios --clean
WS=$(find ios -maxdepth 1 -name '*.xcworkspace' | head -1)
SCHEME=$(basename "$WS" .xcworkspace)
# -destination, never -sdk: -sdk forces the embedded watch target onto the iPhone SDK and its
# AppIcon step fails. Ad-hoc signed, not unsigned: an unsigned simulator app has no keychain
# entitlement, so it renders blank and nobody can sign in.
xcodebuild -workspace "$WS" -scheme "$SCHEME" -configuration Release \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath ios/build \
  ARCHS=arm64 ONLY_ACTIVE_ARCH=NO \
  CODE_SIGN_IDENTITY=- CODE_SIGNING_REQUIRED=NO CODE_SIGNING_ALLOWED=YES build
rm -rf waves-sim.app
cp -R "ios/build/Build/Products/Release-iphonesimulator/$SCHEME.app" waves-sim.app
