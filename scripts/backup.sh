#!/usr/bin/env bash
# backup.sh: Creates a timestamped tar.gz backup of site/ and keeps only the last 3 backups.
PROJECT_DIR="/home/ubuntu/linux-fundamentals-project-70182547"
SOURCE_DIR="${1:-$PROJECT_DIR/site}"
BACKUP_DIR="/home/ubuntu/backups"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
ARCHIVE="$BACKUP_DIR/site_backup_$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory '$SOURCE_DIR' does not exist." >&2
    exit 1
fi

mkdir -p "$BACKUP_DIR"

if ! tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
    echo "Error: Backup archive creation failed." >&2
    exit 2
fi

ls -1t "$BACKUP_DIR"/site_backup_*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm -f
echo "Backup created successfully: $ARCHIVE"
exit 0
