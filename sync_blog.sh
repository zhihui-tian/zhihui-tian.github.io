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
  # Published folders have no spaces, so links between notes are adjusted to match.
  sed 's#\.\./world%20model/#../world-model/#g' "$SRC/$1" > "$DEST/$2"
  echo "$1 -> blog/$2"
}

copy "llm/notes/llm.html" "llm/notes/llm.html"
copy "generative model/notes/generative-models.html" "generative-model/notes/generative-models.html"
copy "generative model/diffusion/notes/diffusion-models.html" "generative-model/diffusion/notes/diffusion-models.html"
copy "SSL/notes/self-supervised-learning.html" "ssl/notes/self-supervised-learning.html"
copy "DRL/notes/deep-reinforcement-learning.html" "drl/notes/deep-reinforcement-learning.html"
copy "world model/notes/world-model.html" "world-model/notes/world-model.html"
copy "ML interpretability/notes/ml-interpretability.html" "ml-interpretability/notes/ml-interpretability.html"
copy "GNN/GNN_v3_en.html" "gnn/notes/graph-neural-networks.html"
