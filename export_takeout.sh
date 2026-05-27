#!/bin/bash

INPUT_LIST="playlists.txt"
FILTERED_LIST="filtered_playlists.txt"
COOKIES_FILE="${HOME}/downloads/cookies.txt" 
OUTPUT_DIR="playlists"

# Generate a current timestamp in the exact Takeout ISO 8601 format
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%S+00:00")

# Ensure the playlists directory exists
if [[ ! -d "$OUTPUT_DIR" ]]; then
    echo "Creating directory: $OUTPUT_DIR"
    mkdir -p "$OUTPUT_DIR"
fi

# 1. Filter out the private "Liked Videos" (LL) and "Watch Later" (WL) playlists
if [[ ! -f "$INPUT_LIST" ]]; then
    echo "Error: $INPUT_LIST not found!"
    exit 1
fi
grep -vE "list=(LL|WL)(&|$)" "$INPUT_LIST" > "$FILTERED_LIST"

echo "Extracting Video IDs and routing to separate CSVs..."
echo "Using cookies from: $COOKIES_FILE"
echo "Saving CSVs into: $OUTPUT_DIR/"
echo "----------------------------------------------------"

# 2. Run yt-dlp and process it line-by-line natively in bash
yt-dlp --flat-playlist \
       --ignore-errors \
       --cookies "$COOKIES_FILE" \
       --print "%(playlist_title)s:::%(id)s" \
       -a "$FILTERED_LIST" | while read -r line; do
    
    # Split the line strictly at ":::"
    title="${line%%:::*}"
    id="${line##*:::}"
    
    # Skip if ID is missing
    if [[ -z "$id" || "$id" == "NA" ]]; then
        continue
    fi
    
    # Sanitize the playlist title for a safe filename
    safe_title="${title// /_}"                                 # Replace spaces with underscores
    safe_title=$(echo "$safe_title" | sed 's/[^a-zA-Z0-9_-]//g') # Strip weird characters
    
    # Fallback just in case
    if [[ -z "$safe_title" ]]; then
        safe_title="Unknown_Playlist"
    fi
    
    # Prepend the output directory to the filename pathway
    filename="${OUTPUT_DIR}/${safe_title}.csv"
    
    # If this file doesn't exist yet, write the header to it
    if [[ ! -f "$filename" ]]; then
        echo "Video ID,Playlist Video Creation Timestamp" > "$filename"
        echo " -> Created and writing to: $filename"
    fi
    
    # Append the data directly to disk
    echo "${id},${TIMESTAMP}" >> "$filename"
    
done

# Clean up
rm "$FILTERED_LIST"
echo "----------------------------------------------------"
echo "Done! Check your '$OUTPUT_DIR' folder for CSV files."
