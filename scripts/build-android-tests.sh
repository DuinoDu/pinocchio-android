#!/usr/bin/env bash
set -euo pipefail

ABI="${1:-arm64-v8a}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

PINOCCHIO_ANDROID_BUILD_TESTS=ON \
PINOCCHIO_ANDROID_STRIP=OFF \
"$ROOT_DIR/scripts/build-android.sh" "$ABI"

cmake --build "$ROOT_DIR/build/android/$ABI" --target pinocchio_android_smoke_test --parallel
