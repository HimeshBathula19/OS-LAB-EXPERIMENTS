#!/usr/bin/env bash
set -u
mkdir -p backup2 || exit 1
count=0
skipped=0
for file in *.txt; do
  [ -f "$file" ] || continue
  if [ -e "backup2/$file" ]; then
    printf 'Skipped: %s (exists)\n' "$file"
    skipped=$((skipped + 1))
  elif cp -- "$file" backup2/; then
    printf 'Copied: %s\n' "$file"
    count=$((count + 1))
  else
    printf 'Copy failed: %s\n' "$file" >&2
    exit 1
  fi
done
printf 'Files copied: %d\n' "$count"
printf "Files skipped: %d\n" "$skipped"
