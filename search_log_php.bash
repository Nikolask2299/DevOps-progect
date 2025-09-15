#!/bin/bash

echo Enter your search query:
read SEARCH_WORD
echo Enter your search log file:
read LOG_DIR

start=$(date +%s)

grep -r "$SEARCH_WORD" "$LOG_DIR" > results.txt

count=$(wc -l < results.txt)

end=$(date +%s)
duration=$((end - start))

echo "Found $count lines with '$SEARCH_WORD'"
echo "Execution time: $duration seconds"