#!/usr/bin/env bash
# Downloads the pinned Sauce Labs My Demo App APK from the official release.
# The APK is not stored in this repo.
set -euo pipefail
VERSION="${APP_VERSION:-2.3.0}"
FILE="mda-${VERSION}-27.apk"
URL="https://github.com/saucelabs/my-demo-app-android/releases/download/${VERSION}/${FILE}"
mkdir -p apps
curl -fL --retry 3 -o apps/my-demo-app.apk "$URL"
echo "Saved apps/my-demo-app.apk ($(du -h apps/my-demo-app.apk | cut -f1)) from $URL"
