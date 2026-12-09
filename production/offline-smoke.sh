#!/usr/bin/env bash
# Render proofs from the included editable SVG, then perform a local photo edit.
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
for bin in inkscape ffmpeg ffprobe; do
  command -v "$bin" >/dev/null || { printf 'Missing local tool: %s\n' "$bin" >&2; exit 2; }
done
if command -v magick >/dev/null; then IM=magick
elif command -v convert >/dev/null; then IM=convert
else printf 'Missing local tool: ImageMagick\n' >&2; exit 2
fi
OUT="${1:-$(mktemp -d)}"
mkdir -p -- "$OUT"
OUT="$(cd -- "$OUT" && pwd)"
for f in proof.png proof.pdf proof.mp4 processed.jpg; do
  [[ ! -e "$OUT/$f" ]] || { printf 'Refusing to overwrite %s\n' "$OUT/$f" >&2; exit 2; }
done
SVG="$HERE/templates/proof-card.svg"
inkscape "$SVG" --export-filename="$OUT/proof.png"
inkscape "$SVG" --export-filename="$OUT/proof.pdf"
"$IM" "$OUT/proof.png" -crop 920x578+80+112 +repage -resize 720x720 -quality 90 "$OUT/processed.jpg"
ffmpeg -nostdin -hide_banner -loglevel error -n -loop 1 -framerate 30 -i "$OUT/proof.png" \
  -t 2 -vf 'scale=1080:1350,pad=1080:1920:0:284:color=0xf8eedb' \
  -c:v libx264 -pix_fmt yuv420p -movflags +faststart "$OUT/proof.mp4"
dims="$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$OUT/proof.mp4")"
[[ "$dims" == 1080,1920 ]] || { printf 'Unexpected dimensions: %s\n' "$dims" >&2; exit 3; }
for f in proof.png proof.pdf proof.mp4 processed.jpg; do test -s "$OUT/$f"; done
printf 'Proofs saved to %s (PNG, PDF, cropped JPG, 1080x1920 MP4).\n' "$OUT"
