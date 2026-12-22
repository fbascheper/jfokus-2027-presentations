#!/bin/sh
set -e

SRC="node_modules/reveal.js"
DEST="reveal/vendor/reveal"
CUSTOM_THEMES="reveal/theme"

rm -rf "$DEST"
mkdir -p "$DEST"

# Core reveal assets
cp "$SRC/dist/reveal.js"   "$DEST/"
cp "$SRC/dist/reveal.css" "$DEST/"
cp "$SRC/dist/reset.css"  "$DEST/"

# Themes
mkdir -p "$DEST/theme"
cp -R "$SRC/dist/theme/"* "$DEST/theme/"

# Theme fonts (required by white.css) — Reveal.js 6.x moved these from dist/theme/fonts to css/theme/fonts
mkdir -p "$DEST/theme/fonts"
cp -R "$SRC/css/theme/fonts/"* "$DEST/theme/fonts/"

# Plugins (Reveal.js 6.x flat dist/plugin/<name>.js layout — no more per-plugin subfolders)
mkdir -p "$DEST/plugin/highlight"
cp "$SRC/dist/plugin/markdown.js"            "$DEST/plugin/markdown.js"
cp "$SRC/dist/plugin/notes.js"               "$DEST/plugin/notes.js"
cp "$SRC/dist/plugin/highlight.js"           "$DEST/plugin/highlight.js"
cp "$SRC/dist/plugin/highlight/monokai.css"  "$DEST/plugin/highlight/monokai.css"

# Patch speaker-view notes font — the popup embeds all CSS inside notes.js;
# theme.css cannot reach it. Reveal.js 6.x ships notes.js as readable,
# real multi-line source (no longer a minified one-liner with escaped \n\t
# sequences), so each rule is patched by matching its preceding line of unique
# context, then substituting on the next line. Targets (from unpatched source):
#   1.2em  → 0.85em : .speaker-controls-notes .value  (notes text, all layouts)
#   1.25em → 0.9em  : #speaker-controls base for wide / tall / notes-only layouts
#   18px   → 13px   : #speaker-controls base for default layout (line after "overflow: auto;")
#   16/14/12px → 12/11/10px : default layout @media breakpoints (1080px, 900px, 800px)
_f="$DEST/plugin/notes.js"
sed -i '' 's/font-size: 1\.2em/font-size: 0.85em/g'  "$_f"
sed -i '' 's/font-size: 1\.25em/font-size: 0.9em/g'   "$_f"
sed -i '' '/overflow: auto;/{n;s/font-size: 18px/font-size: 13px/;}' "$_f"
sed -i '' '/max-width: 1080px/{n;n;s/font-size: 16px/font-size: 12px/;}' "$_f"
sed -i '' '/max-width: 900px/{n;n;s/font-size: 14px/font-size: 11px/;}' "$_f"
sed -i '' '/max-width: 800px/{n;n;s/font-size: 12px/font-size: 10px/;}' "$_f"
echo "✅ Patched speaker-view notes font-size (all layouts)"

# Custom themes — copy last so they overlay the vendor themes
if [ -d "$CUSTOM_THEMES" ]; then
  cp "$CUSTOM_THEMES/"*.css "$DEST/theme/"
  # Copy custom font subfolders (e.g. Cinzel for thank-you slide)
  if [ -d "$CUSTOM_THEMES/fonts" ]; then
    cp -R "$CUSTOM_THEMES/fonts/"* "$DEST/theme/fonts/"
  fi
  echo "✅ Custom themes copied to $DEST/theme"
fi


echo "✅ Reveal.js assets (including fonts) copied to $DEST"