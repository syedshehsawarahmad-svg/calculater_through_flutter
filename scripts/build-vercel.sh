#!/usr/bin/env bash
set -euo pipefail

# Use a fixed Flutter release on Vercel's Linux build image.
flutter_version=3.50.4
sdk_dir="$(mktemp -d)"
trap 'rm -rf "$sdk_dir"' EXIT

git clone --depth 1 --branch "$flutter_version" https://github.com/flutter/flutter.git "$sdk_dir/flutter"
export PATH="$sdk_dir/flutter/bin:$PATH"
export CI=true
flutter --version
flutter config --no-analytics
flutter pub get
flutter test
flutter build web --release --no-pub
test -f build/web/index.html
test -f build/web/flutter_bootstrap.js
