#!/bin/bash

LOG_FILE=$1

if [ ! -f "$LOG_FILE" ]; then
    echo "Log file not found!"
    exit 1
fi

echo "Total requests:"
wc -l < "$LOG_FILE"

echo "HTTP 4xx errors:"
awk '$2 >= 400 && $2 < 500 {count++} END {print count+0}' "$LOG_FILE"

echo "HTTP 5xx errors:"
awk '$2 >= 500 && $2 < 600 {count++} END {print count+0}' "$LOG_FILE"

echo "Top 3 common routes:"
awk '{print $4}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -3
