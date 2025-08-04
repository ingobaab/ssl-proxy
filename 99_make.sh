#!/bin/sh
set -e

echo "Running setup scripts:"

for file in $(ls -1 0?_*.sh 2>/dev/null | sort); do
  if [ -x "$file" ]; then
    echo "→ Executing: $file"
    ./"$file"
  else
    echo "⚠️  Skipping $file (not executable)"
  fi
done

