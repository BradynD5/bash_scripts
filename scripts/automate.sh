#!/bin/bash
DIR="${1:-$HOME/Downloads}"
DEST="$HOME/Documents/pdfs&imgs"
mkdir -p "$DEST"

echo "Organizing: $DIR -> $DEST"

find "$DIR" -maxdepth 1 -type f \
  \( -iname '*.pdf' -o -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) \
  -exec mv -nv {} "$DEST/" \;

echo "Done."

#How to run 
# chmod +x scripts/automate.sh
# ./scripts/automate.sh              # organizes ~/Downloads
# ./scripts/automate.sh ~/Desktop    # or any other folder