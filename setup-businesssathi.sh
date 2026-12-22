#!/usr/bin/env bash
set -euo pipefail

# Run this from the root of your GitHub repository or extracted project.
# It unpacks BusinessSathi-source-ready.zip (if present) and copies the
# Android project files into the current folder, including hidden .github files.

ZIP=""
for candidate in "BusinessSathi-source-ready.zip" "BusinessSathi-v2-source.zip"; do
  if [[ -f "$candidate" ]]; then ZIP="$candidate"; break; fi
done

if [[ -z "$ZIP" ]]; then
  echo "ERROR: Put BusinessSathi-source-ready.zip in this folder, then run this script again."
  exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
unzip -q "$ZIP" -d "$TMP"

SRC="$TMP/BusinessSathi"
if [[ ! -d "$SRC" ]]; then
  echo "ERROR: ZIP does not contain the expected BusinessSathi/ folder."
  exit 1
fi

# Copy dotfiles and all project directories; overwrite matching files.
cp -a "$SRC"/. .

# Ensure key directories exist (mkdir -p is safe if they already exist).
mkdir -p \
  .github/workflows \
  app/src/main/java/com/businesssathi/app \
  app/src/main/res/xml \
  app/src/main/assets/sherpa-onnx \
  app/src/test/java/com/businesssathi/app

echo "BusinessSathi project files and folders are now in place."
echo "Next: commit and push these files, then open GitHub Actions."
