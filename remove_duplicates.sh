#!/bin/bash

OUTPUT_DIR="playlists"

if [[ ! -d "$OUTPUT_DIR" ]]; then
    echo "Error: Directory '$OUTPUT_DIR' does not exist."
    exit 1
fi

echo "Cleaning up and renaming files in: $OUTPUT_DIR/"
echo "----------------------------------------------------"

shopt -s nullglob
for file in "$OUTPUT_DIR"/*"videos.csv"; do
    
    # Get the raw filename
    basename=$(basename "$file")
    
    # 1. Create the new clean filename:
    # Remove " videos", remove trailing/leading spaces, replace remaining spaces with underscores
    clean_name=$(echo "$basename" | sed 's/ videos//g' | sed 's/ /_/g')
    new_filepath="$OUTPUT_DIR/$clean_name"
    
    # If the filename didn't change (safety check), skip it
    if [[ "$file" == "$new_filepath" ]]; then
        continue
    fi

    # 2. Handle the renaming/merging
    if [[ -f "$new_filepath" ]]; then
        # If the clean file already exists, append the content (minus the header) to it
        echo "Merging duplicate data: '$basename' -> '$clean_name'"
        tail -n +2 "$file" >> "$new_filepath"
        rm "$file"
    else
        # If no clean file exists, just rename it entirely
        echo "Renaming orphan file:  '$basename' -> '$clean_name'"
        mv "$file" "$new_filepath"
    fi

done

echo "----------------------------------------------------"
echo "Done! Your playlists directory is fully standardized."
