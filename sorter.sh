#!/bin/bash

# Usage: ./sorter.sh [folder]
target="${1:-$HOME/Downloads}"

if [ ! -d "$target" ]; then
  echo "Error: '$target' is not a folder."
  exit 1
fi

# 2: this turns an extension into a category name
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

# 2: everything here to "done" replaces the old echo line
name=$(basename "$file")
ext="${name##*.}"
if [ "$ext" = "$name" ]; then
ext=""
fi
ext=$(echo "$ext" | tr '[:upper:]' '[:lower:]')

category=$(get_category "$ext")
echo "$name -> $category"
done
