#!/bin/bash
# Reusable OS Data Processing Pipeline (Mission 3 - Option 3)
INPUT_FILE="${1:-campus_logs.txt}"

echo "=== Total Records in Dataset ==="
wc -l < "$INPUT_FILE"

echo "=== Overdue Items Ranked by Category ==="
grep "OVERDUE" "$INPUT_FILE" | cut -d',' -f2 | sort | uniq -c | sort -nr

echo "=== Top 2 Most Overdue Categories ==="
grep "OVERDUE" "$INPUT_FILE" | cut -d',' -f2 | sort | uniq -c | sort -nr | head -n 2
