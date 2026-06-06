#!/usr/bin/env bash
set -euo pipefail

PINOCCHIO_REPO="${PINOCCHIO_REPO:-https://github.com/stack-of-tasks/pinocchio.git}"
PINOCCHIO_REF="${PINOCCHIO_REF:-devel}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DST_DIR="$ROOT_DIR/third_party/pinocchio"

if [[ -d "$DST_DIR/.git" ]]; then
  git -C "$DST_DIR" fetch --depth 1 origin "$PINOCCHIO_REF"
  git -C "$DST_DIR" checkout FETCH_HEAD
else
  rm -rf "$DST_DIR"
  git clone --depth 1 --branch "$PINOCCHIO_REF" "$PINOCCHIO_REPO" "$DST_DIR"
fi
