#!/bin/bash
set -euo pipefail

if [ $# -lt 2 ]; then
	echo "Usage: $0 <BACKUP_DIR>  <DIR_1> [DIR_2 ...]"
	exit
fi
BACKUP_DIR="$1"
shift

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
mkdir -p "$BACKUP_DIR"

for SOURCE_DIR in "$@"; do
	if [ ! -d "$SOURCE_DIR" ]; then
	echo "Pass: directory '$SOURCE_DIR' does not exist."
	continue
fi

FOLDER_NAME=$(basename "$SOURCE_DIR")
ARCHIVE_PATH="$BACKUP_DIR/${FOLDER_NAME}_${DATE}.tar.gz"

	tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$FOLDER_NAME"
	echo "Successfully: $ARCHIVE_PATH"
done
