#!/bin/sh
set -eu

REPO_PATH=$(cd "$(dirname "$0")/.." && pwd)
FONT_PATH=${1:-"$HOME/Library/Fonts"}

mkdir -p "$FONT_PATH"

for directory in "$REPO_PATH/assets/Dank Mono" "$REPO_PATH/assets/DankMono Nerd Font"; do
  for font in "$directory"/*.otf; do
    cp "$font" "$FONT_PATH/"
  done
done

echo "Fonts installed in $FONT_PATH"
