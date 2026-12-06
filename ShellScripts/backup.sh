#!/bin/bash
# Author: Vivek Jakhar (Roll No: 2601060004)
# backup.sh - makes a timestamped .tar.gz backup of a folder
# Usage: ./backup.sh <source-folder>

# check that an argument was given
if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"

# check that the folder exists
if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

STAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$STAMP.tar.gz"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Backup successful: $FILE (size: $SIZE)"
    echo "$STAMP - SUCCESS - $FILE" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed!"
    echo "$STAMP - FAILED - $SRC" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
