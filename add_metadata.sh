#!/bin/bash

# Add metadata blocks to files missing them
# Format per documentation guide §3

add_metadata_to_file() {
    local file="$1"
    local title="$2"
    local owner="$3"

    # Check if file already has metadata
    if grep -q "^> \*\*Status:" "$file" 2>/dev/null; then
        echo "Skipping $file - already has metadata"
        return
    fi

    # Extract title if not provided
    if [ -z "$title" ]; then
        title=$(grep "^# " "$file" | head -1 | sed 's/^# //')
    fi

    # Create temp file with metadata
    temp_file="${file}.tmp"

    # Add metadata block
    echo "# $title" > "$temp_file"
    echo "" >> "$temp_file"
    echo "> **Status:** Active" >> "$temp_file"
    echo "> **Owner:** $owner" >> "$temp_file"
    echo "> **Last updated:** 2025-09-29" >> "$temp_file"
    echo "> **Scope:** AS-IS" >> "$temp_file"
    echo "" >> "$temp_file"

    # Add rest of file content (skip existing title line if present)
    if grep -q "^# " "$file"; then
        tail -n +2 "$file" >> "$temp_file"
    else
        cat "$file" >> "$temp_file"
    fi

    # Replace original file
    mv "$temp_file" "$file"
    echo "Added metadata to $file"
}

# Process files by category
echo "Adding metadata to files..."

# Runbooks and playbooks (100s)
for file in 10[3-9]_*.md 11[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Operations Team"
done

# Architecture files (40s)
for file in 4[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Architecture Team"
done

# Domain and data files (50s-60s)
for file in 5[0-9]_*.md 6[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Architecture Team"
done

# Operations files (80s)
for file in 8[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "DevOps Team"
done

# Business files (10s-20s)
for file in 1[0-9]_*.md 2[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Product Team"
done

# Portal pages (30s)
for file in 3[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Product Team"
done

# Testing and governance (90s)
for file in 9[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "QA Team"
done

# Security files (70s)
for file in 7[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Security Team"
done

# High numbered files (120s)
for file in 12[0-9]_*.md; do
    [ -f "$file" ] && add_metadata_to_file "$file" "" "Architecture Team"
done

echo "Metadata addition complete"