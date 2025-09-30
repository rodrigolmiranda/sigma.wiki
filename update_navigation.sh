#!/bin/bash

# Update navigation footers for all numbered markdown files
# Pattern: ← **Back:** [Previous] | ↑ **Up:** [Home] | → **Next:** [Next]

files=($(ls [0-9]*.md | sort -V))
total=${#files[@]}

for i in "${!files[@]}"; do
    file="${files[$i]}"

    # Determine previous and next files
    if [ $i -eq 0 ]; then
        prev="Home"
        prev_name="Home"
    else
        prev="${files[$((i-1))]%.md}"
        prev_name=$(grep "^# " "${files[$((i-1))]}" | head -1 | sed 's/^# //')
    fi

    if [ $i -eq $((total-1)) ]; then
        next="Home"
        next_name="Home"
    else
        next="${files[$((i+1))]%.md}"
        next_name=$(grep "^# " "${files[$((i+1))]}" | head -1 | sed 's/^# //')
    fi

    # Remove existing navigation footer (everything after last ---)
    sed -i.bak '/^---$/,$d' "$file"

    # Add new navigation footer
    echo "" >> "$file"
    echo "---" >> "$file"
    echo "← **Back:** [$prev_name]($prev)" >> "$file"
    echo "↑ **Up:** [Home](Home)" >> "$file"
    echo "→ **Next:** [$next_name]($next)" >> "$file"

    echo "Updated $file"
done

# Clean up backup files
rm *.md.bak