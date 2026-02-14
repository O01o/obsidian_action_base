#!/bin/bash
echo '<nav class="sidebar"><ul>'
find . -type d \( -name ".trash" -o \
                  -name ".obsidian" -o \
                  -name ".github" -o \
                  -name "dist" -o \
                  -name "scripts" -o \
                  -name "templates" \) -prune -o \
-name "*.md" -print | sort | while read -r file; do
    if [[ "$file" == "./index.md" ]]; then continue; fi
    rel="${file#./}"
    name="${rel%.md}"
    echo "<li><a href=\"/${name}.html\">${name}</a></li>"
done
echo '</ul></nav>'
