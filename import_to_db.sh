#!/bin/bash

DB_DIR="database"
PLAYLISTS_DIR="../playlists"

# 1. Create the database directory if it doesn't exist
mkdir -p "$DB_DIR"

# 2. Change into the database directory safely
cd "$DB_DIR" || { echo "Error: Could not enter directory $DB_DIR"; exit 1; }

echo "Starting import into $(pwd)..."
echo "----------------------------------------------------"

# 3. Loop through all CSV files in the playlists directory
# Using a nullglob ensures the loop doesn't run if no CSV files exist
shopt -s nullglob
for csv_file in "$PLAYLISTS_DIR"/*.csv; do
    
    echo "Importing: $(basename "$csv_file")"
    
    # Use "--" to prevent freetube-import from misinterpreting 
    # filenames starting with "-" or "--" as command-line flags.
    # Quotes around "$csv_file" handle spaces perfectly.
    freetube-import -- "$csv_file"
    
    echo "----------------------------------------------------"
done

echo "Done! All playlists processed."
