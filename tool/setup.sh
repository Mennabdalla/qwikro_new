#!/usr/bin/env bash
# One-time setup: generates android/ios, then patches the Android manifest so
# release builds can download Google Fonts (INTERNET) and show the right name.
set -euo pipefail
cd "$(dirname "$0")/.."

flutter create . --project-name qwikro --org com.qwikro --platforms=android,ios
flutter pub get

MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q 'android.permission.INTERNET' "$MANIFEST"; then
  sed -i.bak 's#<application#<uses-permission android:name="android.permission.INTERNET"/>\n    <application#' "$MANIFEST"
  rm -f "$MANIFEST.bak"
fi
sed -i.bak 's#android:label="qwikro"#android:label="Qwikro"#' "$MANIFEST" && rm -f "$MANIFEST.bak"

echo "Done. Run: flutter test && flutter run"
