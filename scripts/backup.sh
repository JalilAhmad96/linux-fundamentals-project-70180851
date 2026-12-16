#!/bin/bash
# Back up website files and retain the latest three.

set -e
set -o pipefail

BASE="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/backups"
STAMP="$(date +%Y%m%d_%H%M%S_%N)"
FILE="$DEST/portfolio_$STAMP.tar.gz"

if [ ! -d "$BASE/site" ]; then
    echo "Website folder missing" >&2
    exit 1
fi

mkdir -p "$DEST"

if ! tar -czf "$FILE" -C "$BASE" site; then
    rm -f "$FILE"
    echo "Backup failed" >&2
    exit 1
fi

find "$DEST" -maxdepth 1 -type f \
    -name 'portfolio_*.tar.gz' -printf '%f\n' |
    sort -r | tail -n +4 |
    while IFS= read -r OLD; do
        rm -- "$DEST/$OLD"
    done

echo "Backup successful: $FILE"
exit 0
