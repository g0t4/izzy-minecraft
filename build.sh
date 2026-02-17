#!/usr/bin/env bash

# Build script to bundle the Minecraft addon into a .mcpack file.
# It verifies required directories and then creates a zip archive.

set -e

ADDON_NAME="izzy-minecraft"
OUTPUT="${ADDON_NAME}.mcpack"

# Ensure we are in the project root
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Verify required directories exist
required_dirs=(blocks textures loot_tables)
for dir in "${required_dirs[@]}"; do
  if [[ ! -d "$dir" ]]; then
    echo "Error: required directory '$dir' not found."
    exit 1
  fi
done

# Create the .mcpack (zip) archive
if [[ -f "$OUTPUT" ]]; then
  rm "$OUTPUT"
fi

zip -r "$OUTPUT" . -x "*.git*" "build.sh" "*.md" "*.zip" "*.mcpack" ".rag*" "*.DS_Store"

echo "Bundle created: $OUTPUT"

