#!/bin/bash

INPUT_MD=$1
OUTPUT_HTML=$2
NAV_HTML_PATH=$3

STDPRE_CONTENT=$(sed -E 's/\[\[([^]|]+)\|([^]]+)\]\]/[\2](\1.html)/g' "$INPUT_MD" | \
                 sed -E 's/\[\[([^]]+)\]\]/[\1](\1.html)/g' | \
                 sed -E 's/==([^=]+)==/<mark>\1<\/mark>/g')

echo "$STDPRE_CONTENT" | pandoc \
    --from markdown \
    --to html5 \
    --mathjax \
    --template=".github/templates/layout.html" \
    -V navigation="$(cat "$NAV_HTML_PATH")" \
    -V title="$(basename "$INPUT_MD" .md)" \
    -o "$OUTPUT_HTML"
