#!/bin/bash
# Author: Aalok Giri

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <source-folder>"
    exit 1
fi

source_folder=$1

if [ ! -d "$source_folder" ]; then
    echo "Error: folder does not exist: $source_folder"
    exit 1
fi

backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
archive="$backup_dir/backup_${timestamp}.tar.gz"
log_file="$backup_dir/backup.log"

if tar -czf "$archive" -C "$(dirname "$source_folder")" "$(basename "$source_folder")"; then
    size=$(du -h "$archive" | cut -f1)
    echo "Backup successful: $(basename "$archive") (size: $size)"
    echo "$timestamp | SUCCESS | $(basename "$archive") | $size" >> "$log_file"
else
    echo "Error: backup failed."
    echo "$timestamp | FAILED | $source_folder" >> "$log_file"
    exit 1
fi
