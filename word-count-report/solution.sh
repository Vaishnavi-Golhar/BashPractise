#!/usr/bin/env bash
set -euo pipefail

INPUT_FILE="/app/data/input.txt"
OUTPUT_FILE="/app/report.txt"

# If input file doesn't exist, create empty report
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "" > "$OUTPUT_FILE"
    exit 0
fi

# Count words, sort by frequency descending, take top 5, write only words to report
tr -c '[:alnum:]' '[\n*]' < "$INPUT_FILE" | \
    tr '[:upper:]' '[:lower:]' | \
    grep -v '^$' | \
    sort | uniq -c | sort -rn | awk '{print $2}' | head -n 5 > "$OUTPUT_FILE"
