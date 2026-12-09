#!/usr/bin/env bash
# iOS Simulator build of Waves (arm64, unsigned). Output: waves-sim.app in the app folder.
. "$GITHUB_WORKSPACE/waves/common.sh"
CI=1 pnpm exec expo prebuild --platform ios --clean
WS=$(find ios -maxdepth 1 -name '*.xcworkspace' | head -1)
SCHEME=$(basename "$WS" .xcworkspace)
xcodebuild -workspace "$WS" -scheme "$SCHEME" -configuration Release \
  -sdk iphonesimulator -arch arm64 -derivedDataPath ios/build \
  CODE_SIGNING_ALLOWED=NO ONLY_ACTIVE_ARCH=YES build
rm -rf waves-sim.app
cp -R "ios/build/Build/Products/Release-iphonesimulator/$SCHEME.app" waves-sim.app
