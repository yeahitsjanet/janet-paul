#!/bin/sh
# Rebuilds public/fonts/allo-subset.woff2 from the allo-font package (AlloVariable.woff2, SIL OFL).
# - keeps the characters the site uses (Latin, Latin-1, punctuation, arrows, ★ ✓ ✗)
# - keeps the OpenType features the site uses (ss03 = open 4, 6, 9; tnum for the receipt; kerning)
# - keeps all three axes, narrowed to what the site uses: opsz 9-32 (all), wght 400-800, ROND 50-100
# Needs fonttools + brotli: pip install fonttools brotli
set -e
cd "$(dirname "$0")/.."
TMP=$(mktemp -d)
pyftsubset node_modules/allo-font/fonts/webfonts/AlloVariable.woff2 \
  --unicodes="U+0020-007E,U+00A0-00FF,U+0131,U+0152-0153,U+02C6,U+02DA,U+02DC,U+2010-2027,U+2030-203A,U+20AC,U+2122,U+2190-2193,U+2212,U+2605,U+2713,U+2717" \
  --layout-features='kern,mark,mkmk,calt,ccmp,clig,liga,locl,case,tnum,ss03' --flavor=woff2 \
  --output-file="$TMP/subset.woff2"
fonttools varLib.instancer "$TMP/subset.woff2" wght=400:800 ROND=50:100 -o public/fonts/allo-subset.woff2
cp node_modules/allo-font/OFL.txt public/fonts/OFL.txt
rm -rf "$TMP"

# Caveat Bold (handwriting, SIL OFL) from the design handoff: Latin + punctuation only.
# Run by hand when needed:
#   pyftsubset path/to/caveat-700.woff2 --unicodes="U+0020-007E,U+00A0-00FF,U+2010-2027,U+2030-203A,U+20AC" \
#     --layout-features='*' --flavor=woff2 --output-file=public/fonts/caveat-700-subset.woff2
