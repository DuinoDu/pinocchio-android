#!/usr/bin/env bash
set -euo pipefail

TRIPLET="${1:-arm64-android}"
: "${VCPKG_ROOT:?Set VCPKG_ROOT to your vcpkg checkout}"

"$VCPKG_ROOT/vcpkg" install --triplet "$TRIPLET" --x-manifest-root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
