#!/bin/sh
# Copies the published notes from the learning resource folder into blog/.
# To publish another note, add a copy line here and list it in _pages/blog.md.
# generative-models.html links to ../diffusion/notes/diffusion-models.html, so
# those two keep their relative positions.
# Usage: ./sync_blog.sh [path to the learning resource folder]
set -e
SRC="${1:-$HOME/Desktop/learning resource}"
DEST="$(cd "$(dirname "$0")" && pwd)/blog"

copy() {
  mkdir -p "$(dirname "$DEST/$2")"
  cp "$SRC/$1" "$DEST/$2"
  echo "$1 -> blog/$2"
}

copy "llm/notes/llm.html" "llm/notes/llm.html"
copy "generative model/notes/generative-models.html" "generative-model/notes/generative-models.html"
copy "generative model/diffusion/notes/diffusion-models.html" "generative-model/diffusion/notes/diffusion-models.html"
