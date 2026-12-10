#!/usr/bin/env bash
# Dijalankan setelah "npx cap add android": pasang ikon, kunci tanda tangan tetap, dan nomor versi.
set -euo pipefail
RES=android/app/src/main/res
cp -r resources/android/res/. "$RES"/
mkdir -p "$HOME/.android"
cp signing/debug.keystore "$HOME/.android/debug.keystore"
CODE="${GITHUB_RUN_NUMBER:-1}"
sed -i "s/versionCode 1/versionCode ${CODE}/; s/versionName \"1.0\"/versionName \"1.0.${CODE}\"/" android/app/build.gradle
grep -n "versionCode\|versionName" android/app/build.gradle
