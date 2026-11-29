#!/bin/bash

# Usage: ./sorter.sh [folder] [--dry-run]
target="${1:-$HOME/Downloads}"
dry_run=false
if [ "$2" = "--dry-run" ]; then
  dry_run=true
fi

if [ ! -d "$target" ]; then
  echo "Error: '$target' is not a folder."
  exit 1
fi

get_category() {
  case "$1" in
    jpg|jpeg|png|gif|webp|heic|svg) echo "Images" ;;
    pdf|doc|docx|txt|md|ppt|pptx|xls|xlsx|csv) echo "Documents" ;;
    mp4|mov|avi|mkv) echo "Videos" ;;
    mp3|wav|m4a|flac) echo "Audio" ;;
    zip|tar|gz|rar|7z) echo "Archives" ;;
    sh|py|js|java|c|cpp|html|css) echo "Code" ;;
    dmg|pkg|exe|msi) echo "Installers" ;;
    *) echo "Other" ;;
  esac
}

for file in "$target"/*; do
  [ -f "$file" ] || continue

  name=$(basename "$file")
  ext="${name##*.}"
  if [ "$ext" = "$name" ]; then
    ext=""
  fi
  ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')

  category=$(get_category "$ext")
  month=$(  month=$(date -r "$file" +%Y-%m 2>/dev/null || stat -f %Sm -t %Y-%m "$file")stat -f %Sm -t %Y-%m "$file")
  dest="$target/$category/$month"

  if [ "$dry_run" = true ]; then
    echo "Would move: $name -> $category/$month/"
  else
# checks for duplicate names
    mkdir -p "$dest"
    if [ -e "$dest/$name" ]; then
    echo "Skipped: $name already exists in $category/$month/"
    else
     mv "$file" "$dest/"
     echo "Moved: $name -> $category/$month/"
     fi
   fi
done
