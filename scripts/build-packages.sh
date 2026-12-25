#!/bin/bash
set -e

VERSION=${1:-"1.0.0"}
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DIST_DIR="$REPO_DIR/dist"
TMP_DIR="$(mktemp -d)"

trap 'rm -rf "$TMP_DIR"' EXIT
mkdir -p "$DIST_DIR"

build_platform() {
  local PLATFORM=$1
  local STAGE_DIR="$TMP_DIR/$PLATFORM"
  local OUT_ZIP="$DIST_DIR/d-design-studio-${PLATFORM}-v${VERSION}.zip"

  mkdir -p "$STAGE_DIR"
  cp -R "$REPO_DIR/skills" "$STAGE_DIR/"
  cp "$REPO_DIR/README.md" "$STAGE_DIR/"
  cp -R "$REPO_DIR/adapters/$PLATFORM/." "$STAGE_DIR/"

  rm -f "$OUT_ZIP"
  (cd "$STAGE_DIR" && zip -rq "$OUT_ZIP" . -x "*.DS_Store")
  echo "📦 已生成: dist/d-design-studio-${PLATFORM}-v${VERSION}.zip"
}

build_platform "qoder"
build_platform "qwenwork"
