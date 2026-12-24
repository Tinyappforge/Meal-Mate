#!/usr/bin/env bash
# Build MealMate.apk from app/index.html.
#
# Needs: Java 17+, Android SDK with platform 34 and build-tools 34.0.0.
# Set ANDROID_HOME (and JAVA_HOME if Java is not on PATH) before running.
# Gradle 8.7+ is used when available; otherwise the included Gradle wrapper is used.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ANDROID_DIR="$ROOT/android"
OUT_DIR="$ROOT/files"

if [ -z "${ANDROID_HOME:-}" ]; then
  for candidate in "$HOME/Android/Sdk" "$HOME/Library/Android/sdk" "/tmp/android-build/android-sdk"; do
    if [ -d "$candidate" ]; then export ANDROID_HOME="$candidate"; break; fi
  done
fi
if [ -z "${ANDROID_HOME:-}" ]; then
  echo "ANDROID_HOME is not set. Install the Android SDK, then set ANDROID_HOME." >&2
  exit 1
fi

if [ -z "${JAVA_HOME:-}" ] && [ -d "/tmp/android-build/jdk" ]; then
  export JAVA_HOME="/tmp/android-build/jdk"
  export PATH="$JAVA_HOME/bin:$PATH"
fi

mkdir -p "$ANDROID_DIR/app/src/main/assets" "$OUT_DIR"
cp "$ROOT/app/index.html" "$ANDROID_DIR/app/src/main/assets/index.html"
rm -rf "$ANDROID_DIR/app/src/main/assets/models"
cp -R "$ROOT/app/models" "$ANDROID_DIR/app/src/main/assets/models"

cd "$ANDROID_DIR"
if command -v gradle >/dev/null 2>&1; then
  gradle assembleDebug --no-daemon
elif [ -x "$ANDROID_DIR/gradlew" ]; then
  ./gradlew assembleDebug --no-daemon
else
  echo "Gradle is not available. Install Gradle 8.7 or newer." >&2
  exit 1
fi

cp "$ANDROID_DIR/app/build/outputs/apk/debug/app-debug.apk" "$OUT_DIR/MealMate.apk"
echo "Built $OUT_DIR/MealMate.apk"
