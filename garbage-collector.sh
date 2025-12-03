#!/bin/bash

read -p "Enter directory to clean: " dir

if [[ ! -d $dir ]]; then
    echo "Directory not found"
    exit 1
fi

read -p "Are you sure you want to clean this directory? (y/n): " confirm
if [[ $confirm != "y" ]]; then
    echo "Cleanup cancelled"
    exit 0
fi

# Ask for dry-run mode
read -p "Perform a dry run (preview files to be deleted)? (y/n): " dryrun

# Decide whether to delete or just print file names
action="-delete"
if [[ $dryrun == "y" ]]; then
    action="-print"
fi

echo
echo "Running cleanup... (mode: $action)"
echo

# Delete unwanted file types
find "$dir" -type f -name "*.tmp" $action
find "$dir" -type f -name "*.bak" $action
find "$dir" -type f -name "*.swp" $action

# Delete files older than 7 days
find "$dir" -type f -mtime +7 $action

echo
echo "Cleanup completed successfully."

