#!/usr/bin/env bash
# Downloads the open Noto fonts the store screenshots need (CJK, Korean,
# Hebrew, Devanagari, emoji, math symbols) into ~/.cache/store_fonts. They are big
# (≈80 MB) and only used to render the screenshots, so they stay out of git.
set -euo pipefail
dir="$HOME/.cache/store_fonts"
mkdir -p "$dir"
base=https://github.com/google/fonts/raw/main/ofl
while read -r name url; do
  [ -s "$dir/$name" ] && continue
  echo "↓ $name"
  curl -sSfL --retry 5 --retry-all-errors -o "$dir/$name" "$url"
done <<EOF
NotoSansVar.ttf $base/notosans/NotoSans%5Bwdth,wght%5D.ttf
NotoSansJP.ttf $base/notosansjp/NotoSansJP%5Bwght%5D.ttf
NotoSansSC.ttf $base/notosanssc/NotoSansSC%5Bwght%5D.ttf
NotoSansKR.ttf $base/notosanskr/NotoSansKR%5Bwght%5D.ttf
NotoSansHebrewVar.ttf $base/notosanshebrew/NotoSansHebrew%5Bwdth,wght%5D.ttf
NotoSansDevanagariVar.ttf $base/notosansdevanagari/NotoSansDevanagari%5Bwdth,wght%5D.ttf
NotoColorEmoji.ttf $base/notocoloremoji/NotoColorEmoji-Regular.ttf
NotoSansMath.ttf $base/notosansmath/NotoSansMath-Regular.ttf
NotoSansSymbols2.ttf $base/notosanssymbols2/NotoSansSymbols2-Regular.ttf
EOF
echo "fonts ready in $dir"
