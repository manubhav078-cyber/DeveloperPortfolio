#!/bin/bash

# Author: Anubhav Kumar Mishra
# Roll No: 2601730041
# Purpose: Create compressed folder backup

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

FOLDER_NAME=$(basename "$1")

BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "$(date): SUCCESS - $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$(date): FAILED - $1" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
