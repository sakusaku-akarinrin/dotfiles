#!/usr/bin/env sh
# Violet Evergarden — regenerate the blurred wallpaper used by the niri Overview
# backdrop, then restart the Quickshell surface that displays it.
#
#   wallpaper-blur.sh                        # blur ~/.config/wallpaper/wallpaper.jpg
#   wallpaper-blur.sh ~/Pictures/lake.jpg    # blur something else
#   DIM=62 wallpaper-blur.sh                 # darker backdrop (default 78)
#
# Run it whenever you change the wallpaper — the blur is baked into a JPEG, so
# the compositor does no work at runtime. The last line prints the matching
# backdrop-color, which is the flat tint niri shows for the one frame before
# the surface appears.

set -eu

WALL=${1:-$HOME/.config/wallpaper/wallpaper.jpg}
OUT=$HOME/.cache/niri-blur/wallpaper-blur.jpg
DIM=${DIM:-78}          # brightness, 100 = untouched
SAT=${SAT:-112}         # saturation, nudged up because blur averages colours out
SIZE=${SIZE:-1920x1080} # 1x output size; the backdrop gets blurred anyway

[ -f "$WALL" ] || { echo "no such wallpaper: $WALL" >&2; exit 1; }

mkdir -p "${OUT%/*}"
magick "$WALL" -resize "${SIZE}^" -gravity center -extent "$SIZE" \
       -blur 0x30 -modulate "$DIM","$SAT",100 -quality 92 "$OUT"

TINT=$(magick "$OUT" -resize 1x1 -format '%[hex:p{0,0}]' info:)

qs kill -p "$HOME/.config/quickshell/blur-backdrop" 2>/dev/null || true
sleep 0.3
qs -n -d -p "$HOME/.config/quickshell/blur-backdrop"

echo "overview backdrop updated from $WALL (dim ${DIM}%, sat ${SAT}%)"
echo "backdrop tint for config.kdl: overview { backdrop-color \"#$TINT\" }"
