#!/usr/bin/env bash
# Rebuild web screenshots from PNG/JPEG captures.
# Usage: scripts/optimize-screenshots.sh [source-dir]
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
src="${1:-$root/assets/screens/source}"
out="$root/assets/screens"

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ffmpeg is required to optimize screenshots." >&2
  exit 1
fi

if [[ ! -d "$src" ]]; then
  echo "Source directory not found: $src" >&2
  echo "Add captures named 01-dashboard.png, 02-ai-report.png, and so on." >&2
  exit 1
fi

shopt -s nullglob
found=0
for file in "$src"/*.png "$src"/*.jpg "$src"/*.jpeg "$src"/*.webp; do
  found=1
  base="$(basename "$file")"
  name="${base%.*}"
  ffmpeg -y -i "$file" -vf "scale=780:-1:flags=lanczos" -c:v libwebp -quality 78 -compression_level 6 "$out/${name}.webp" >/dev/null
  echo "Wrote assets/screens/${name}.webp"
done

if [[ "$found" -eq 0 ]]; then
  echo "No PNG, JPEG, or WebP files found in $src" >&2
  exit 1
fi
