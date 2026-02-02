#!/bin/bash
# Merge references.bib across all registered projects
# Consolidates entries (skipping duplicates) and updates all projects
# Usage: ./merge_bib.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RESEARCH_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Registry of projects to sync (paths relative to Research folder)
TRACKED_PROJECTS=(
    "template"
    "mps_basis"
    "earnings_announcements"
)

# Temporary file for consolidated entries
CONSOLIDATED=$(mktemp)
trap "rm -f $CONSOLIDATED" EXIT

# Extract citation keys from a bib file
extract_keys() {
    grep -oE '@[a-zA-Z]+\{[^,]+' "$1" 2>/dev/null | sed 's/@[a-zA-Z]*{//' || true
}

# Merge entries from source to target, skipping duplicates
# Arguments: source_bib target_bib
merge_bib() {
    local source_bib="$1"
    local target_bib="$2"

    # Write existing keys to a temp file
    local keys_file
    keys_file=$(mktemp)
    extract_keys "$target_bib" > "$keys_file"

    awk -v keys_file="$keys_file" -v target_bib="$target_bib" '
    BEGIN {
        while ((getline line < keys_file) > 0) {
            if (line != "") {
                existing[line] = 1
            }
        }
        close(keys_file)
        in_entry = 0
        brace_count = 0
        entry = ""
        key = ""
        added = 0
        skipped = 0
    }

    /^@[a-zA-Z]+\{/ {
        if (in_entry) {
            print "Warning: Unexpected new entry while parsing" > "/dev/stderr"
        }
        in_entry = 1
        brace_count = 0
        entry = ""

        key = $0
        sub(/^@[a-zA-Z]+\{/, "", key)
        sub(/,.*$/, "", key)
        gsub(/^[ \t]+|[ \t]+$/, "", key)
    }

    in_entry {
        entry = entry $0 "\n"

        for (i = 1; i <= length($0); i++) {
            c = substr($0, i, 1)
            if (c == "{") brace_count++
            else if (c == "}") brace_count--
        }

        if (brace_count == 0) {
            in_entry = 0

            if (key in existing) {
                skipped++
            } else {
                printf "%s", entry >> target_bib
                printf "  \033[32mAdded:\033[0m %s\n", key > "/dev/stderr"
                existing[key] = 1
                added++
            }
            entry = ""
            key = ""
        }
    }

    END {
        if (added > 0 || skipped > 0) {
            printf "  Added %d, skipped %d duplicates\n", added, skipped > "/dev/stderr"
        }
    }
    ' "$source_bib"

    rm -f "$keys_file"
}

echo ""
echo "=== Consolidating references from all projects ==="

# First pass: collect all entries into consolidated file
touch "$CONSOLIDATED"
for project in "${TRACKED_PROJECTS[@]}"; do
    project_bib="$RESEARCH_DIR/$project/Writing/references.bib"
    if [ -f "$project_bib" ]; then
        echo "Collecting from $project..."
        merge_bib "$project_bib" "$CONSOLIDATED"
    else
        echo "Warning: $project_bib not found, skipping"
    fi
done

echo ""
echo "=== Updating all projects with consolidated references ==="

# Second pass: update all projects with the consolidated entries
for project in "${TRACKED_PROJECTS[@]}"; do
    project_bib="$RESEARCH_DIR/$project/Writing/references.bib"
    if [ -f "$project_bib" ]; then
        echo "Updating $project..."
        merge_bib "$CONSOLIDATED" "$project_bib"
    else
        echo "Warning: $project_bib not found, skipping"
    fi
done

echo ""
echo "Done."
