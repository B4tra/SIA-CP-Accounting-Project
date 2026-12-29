#!/bin/sh
set -eu

BACKUP_DIR="${BACKUP_DIR:-/backups}"
RETENTION_DAYS="${BACKUP_RETENTION_DAYS:-14}"
MYSQL_HOST="${MYSQL_HOST:-mysql}"
MYSQL_DATABASE="${MYSQL_DATABASE:?MYSQL_DATABASE wajib diisi}"
MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD:?MYSQL_ROOT_PASSWORD wajib diisi}"

mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
TARGET_FILE="${BACKUP_DIR}/sia_db_${TIMESTAMP}.sql.gz"

echo "[$(date -Iseconds)] Memulai backup database ${MYSQL_DATABASE} ke ${TARGET_FILE}..."

mysqldump \
    -h "$MYSQL_HOST" \
    -uroot \
    -p"$MYSQL_ROOT_PASSWORD" \
    --single-transaction \
    --routines \
    --triggers \
    --quick \
    "$MYSQL_DATABASE" | gzip > "$TARGET_FILE"

if [ ! -s "$TARGET_FILE" ]; then
    echo "ERROR: File backup kosong: ${TARGET_FILE}" >&2
    rm -f "$TARGET_FILE"
    exit 1
fi

echo "[$(date -Iseconds)] Backup selesai ($(wc -c < "$TARGET_FILE") byte)."

# Hapus backup lebih lama dari RETENTION_DAYS
find "$BACKUP_DIR" -type f -name "sia_db_*.sql.gz" -mtime "+${RETENTION_DAYS}" -delete
