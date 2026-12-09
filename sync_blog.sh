#!/bin/sh
# Copies the published pages of the diffusion course into blog/diffusion-course/.
# Every part*/ folder of the course is mirrored; only its HTML pages and stylesheets are
# copied, so code, data and models stay out. A part that was renamed or removed in the
# course is removed here too.
# Usage: ./sync_blog.sh [path to the diffusion-course folder]
set -e
SRC="${1:-$HOME/Documents/diffusion-course}"
DEST="$(cd "$(dirname "$0")" && pwd)/blog/diffusion-course"

ls -d "$SRC"/part*/ >/dev/null 2>&1 || { echo "No part*/ folders found in $SRC" >&2; exit 1; }

mkdir -p "$DEST"
for dir in "$SRC"/part*/; do
  part="$(basename "$dir")"
  mkdir -p "$DEST/$part"
  rsync -a --delete --include='*.html' --include='*.css' --exclude='*' "$dir" "$DEST/$part/"
done
for dir in "$DEST"/*/; do
  [ -d "$SRC/$(basename "$dir")" ] || { echo "Removing $(basename "$dir") (no longer in the course)"; rm -rf "$dir"; }
done
echo "Synced $SRC -> $DEST"
