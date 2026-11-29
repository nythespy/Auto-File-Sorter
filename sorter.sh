#!/bin/bash

# Usage: ./sorter.sh [folder]
target="${1:-$HOME/Downloads}"

if [ ! -d "$target" ]; then
  echo "Error: '$target' is not a folder."
  exit 1
fi

for file in "$target"/*; do
  [ -f "$file" ] || continue
  echo "Found: $(basename "$file")"
done
