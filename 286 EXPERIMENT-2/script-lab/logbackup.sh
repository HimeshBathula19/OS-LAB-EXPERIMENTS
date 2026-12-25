#!/usr/bin/env bash
set -u
mkdir -p logbackup || exit 1
count=0
for file in *.log; do
  [ -f "$file" ] || continue
  if [ -e "logbackup/$file" ]; then
    printf 'Skipped: %s (exists)\n' "$file"
  elif cp -- "$file" logbackup/; then
    printf 'Copied: %s\n' "$file"
    count=$((count + 1))
  else
    printf 'Copy failed: %s\n' "$file" >&2
    exit 1
  fi
done
printf 'Files copied: %d\n' "$count"
