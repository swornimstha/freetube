#!/bin/bash

# Define input and output files
INPUT_FILE="your_file.html"
OUTPUT_FILE="playlists.txt"

# 1. Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "Error: Input file '$INPUT_FILE' not found!"
    exit 1
fi

# 2. Check if jq is installed
if ! command -v jq &> /dev/null; then
    echo "Error: 'jq' is required but not installed. Please install it first."
    exit 1
fi

echo "Extracting YouTube links..."

# 3. Run the pipeline extracting ONLY the URL
grep -o 'var ytInitialData = .*' "$INPUT_FILE" | \
sed 's/var ytInitialData = //' | \
sed 's/;</\n/g' | head -n 1 | \
sed 's/;$//' | \
jq -r '.. | .lockupViewModel? | select(. != null) | "https://www.youtube.com/playlist?list=\(.contentId)"' > "$OUTPUT_FILE"

# 4. Confirm success
if [ $? -eq 0 ]; then
    echo "Success! Only links saved to $OUTPUT_FILE"
else
    echo "Something went wrong during processing."
fi
