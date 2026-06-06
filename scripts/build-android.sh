#!/usr/bin/env bash
set -euo pipefail

ABI="${1:-arm64-v8a}"
API_LEVEL="${ANDROID_PLATFORM:-android-24}"
STRIP_INSTALL="${PINOCCHIO_ANDROID_STRIP:-ON}"
BUILD_TESTS="${PINOCCHIO_ANDROID_BUILD_TESTS:-OFF}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NDK_ROOT="${ANDROID_NDK_ROOT:-${ANDROID_NDK_HOME:-}}"

if [[ -z "$NDK_ROOT" && -n "${ANDROID_HOME:-}" ]]; then
  NDK_ROOT="$(find "$ANDROID_HOME/ndk" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort -V | tail -n 1 || true)"
fi

if [[ -z "$NDK_ROOT" || ! -f "$NDK_ROOT/build/cmake/android.toolchain.cmake" ]]; then
  echo "Android NDK not found. Set ANDROID_NDK_ROOT or ANDROID_NDK_HOME." >&2
  exit 1
fi

if [[ -z "${VCPKG_ROOT:-}" ]]; then
  echo "VCPKG_ROOT is required so CMake can find Android Eigen3 and Boost." >&2
  exit 1
fi

case "$ABI" in
  arm64-v8a) VCPKG_TRIPLET="arm64-android" ;;
  armeabi-v7a) VCPKG_TRIPLET="arm-neon-android" ;;
  x86_64) VCPKG_TRIPLET="x64-android" ;;
  x86) VCPKG_TRIPLET="x86-android" ;;
  *) echo "Unsupported ABI: $ABI" >&2; exit 1 ;;
esac

BUILD_DIR="$ROOT_DIR/build/android/$ABI"
INSTALL_DIR="$BUILD_DIR/install"

cmake -S "$ROOT_DIR" -B "$BUILD_DIR" -G Ninja \
  -DANDROID_ABI="$ABI" \
  -DANDROID_PLATFORM="$API_LEVEL" \
  -DANDROID_STL=c++_shared \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" \
  -DPINOCCHIO_ANDROID_BUILD_TESTS="$BUILD_TESTS" \
  -DCMAKE_TOOLCHAIN_FILE="$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake" \
  -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE="$NDK_ROOT/build/cmake/android.toolchain.cmake" \
  -DVCPKG_TARGET_TRIPLET="$VCPKG_TRIPLET"

if [[ "$STRIP_INSTALL" == "ON" || "$STRIP_INSTALL" == "1" || "$STRIP_INSTALL" == "true" ]]; then
  cmake --build "$BUILD_DIR" --target install/strip --parallel
else
  cmake --build "$BUILD_DIR" --target install --parallel
fi
