#!/bin/bash
# Creates website backups and keeps the latest three.

SOURCE="$HOME/linux-fundamentals-project/site"
DEST="$HOME/backups"

if [ ! -d "$SOURCE" ]; then
    echo "Website folder not found" >&2
    exit 1
fi

mkdir -p "$DEST"

tar -czf "$DEST/backup_$(date +%Y%m%d_%H%M%S).tar.gz" -C "$HOME/linux-fundamentals-project" site || exit 1

ls -1t "$DEST"/backup_*.tar.gz | tail -n +4 | xargs -r rm --

echo "Backup completed"
