#!/bin/bash

# Loop through all CSV files in the current directory
for csv_file in *.csv; do
    # Ensure it's an actual file, not a literal '*.csv' when no files exist
    [ -f "$csv_file" ] || continue
    
    # Get the base name without the extension
    base_name="${csv_file%.csv}"
    
    # Define the expected database file name
    db_file="${base_name}.db"
    
    # Check if the matching .db file exists
    if [ -f "$db_file" ]; then
        echo "Removing: $csv_file (Found matched database: $db_file)"
        rm "$csv_file"
    fi
done
