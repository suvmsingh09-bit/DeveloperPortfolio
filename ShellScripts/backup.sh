#!/bin/bash
# Author: Shubham Kumar
# Description: Creates a compressed backup archive of a target folder and logs the result.

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_FOLDER="$1"

if [ ! -d "$SOURCE_FOLDER" ]; then
  echo "Error: Folder '$SOURCE_FOLDER' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"

if [ $? -eq 0 ]; then
  ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $ARCHIVE_SIZE)"
  echo "$(date +"%Y-%m-%d %H:%M:%S") | SUCCESS | $ARCHIVE_NAME | Size: $ARCHIVE_SIZE" >> "$BACKUP_DIR/backup.log"
else
  echo "Error: Failed to create backup for '$SOURCE_FOLDER'."
  echo "$(date +"%Y-%m-%d %H:%M:%S") | FAILURE | $SOURCE_FOLDER" >> "$BACKUP_DIR/backup.log"
  exit 1
fi
