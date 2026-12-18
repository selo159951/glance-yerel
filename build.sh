#!/bin/bash
# Builds "Glance Yerel.app" into ./build with an ad-hoc signature (no Apple certificate needed).
set -euo pipefail
cd "$(dirname "$0")"
ARCH=$(uname -m)
xcodebuild -project glance.xcodeproj -scheme glance -configuration Release \
  -destination "platform=macOS,arch=$ARCH" -derivedDataPath build/dd -quiet \
  ARCHS="$ARCH" ONLY_ACTIVE_ARCH=YES CODE_SIGN_STYLE=Manual CODE_SIGN_IDENTITY=- \
  DEVELOPMENT_TEAM= PROVISIONING_PROFILE_SPECIFIER= CODE_SIGN_ENTITLEMENTS= \
  ENABLE_HARDENED_RUNTIME=NO PRODUCT_BUNDLE_IDENTIFIER=local.glance.custom build
APP="build/Glance Yerel.app"
rm -rf "$APP"
ditto build/dd/Build/Products/Release/Glance.app "$APP"
codesign --verify --deep --strict "$APP"
echo "Hazır: $PWD/$APP"
