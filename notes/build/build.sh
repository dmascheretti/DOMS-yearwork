#!/usr/bin/env bash
# Build notes/DOMS_complete_notes.pdf from the chapter Markdown files.
# Needs: pandoc, node + playwright (Chromium), npm (to fetch KaTeX once).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
NOTES="$(cd "$HERE/.." && pwd)"
CACHE="$HERE/.cache"

if [ ! -f "$CACHE/node_modules/katex/dist/katex.min.js" ]; then
  mkdir -p "$CACHE"
  printf '{"name":"notes-build-cache","private":true}\n' > "$CACHE/package.json"
  (cd "$CACHE" && npm install katex@0.16.11 --silent)
fi

# Chapters in order: index first, then L01..L14, then the written-exam toolkit
# (analysis of past tests, Problem 1, Problem 2), then the final review, then the
# model answers to the oral questions (A01, A02, ...)
cat "$NOTES/00_index.md" > "$HERE/combined.md"
for f in "$NOTES"/L[0-9][0-9]_*.md "$NOTES/written_exam_analysis.md" "$NOTES"/E[0-9]_*.md "$NOTES/99_final_review.md" "$NOTES"/A[0-9][0-9]_*.md; do
  printf '\n\n' >> "$HERE/combined.md"
  cat "$f" >> "$HERE/combined.md"
done

# The chapters use GitHub's math syntax ($`...`$ and ```math blocks) so that they display
# correctly on GitHub; pandoc reads $...$ and $$...$$, so convert back before typesetting.
python3 "$HERE/gfm_math.py" to-pandoc "$HERE/combined.md" "$HERE/combined.md"

pandoc "$HERE/combined.md" -f markdown+tex_math_dollars+task_lists -t html5 --katex -s \
  --css style.css -H "$HERE/header.html" --toc --toc-depth=2 \
  --metadata title="Dynamics of Mechanical Systems — Complete Notes" \
  -o "$HERE/notes.html"

node "$HERE/print.js" "$HERE/notes.html" "$NOTES/DOMS_complete_notes.pdf"
echo "Built $NOTES/DOMS_complete_notes.pdf"
