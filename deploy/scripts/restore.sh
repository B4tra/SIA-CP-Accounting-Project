#!/bin/sh
set -eu

if [ "$#" -lt 1 ]; then
    echo "Penggunaan: $0 <path-file-backup.sql.gz>" >&2
    exit 1
fi

BACKUP_FILE="$1"
if [ ! -f "$BACKUP_FILE" ]; then
    echo "ERROR: File tidak ditemukan: $BACKUP_FILE" >&2
    exit 1
fi

MYSQL_CONTAINER="${MYSQL_CONTAINER:-sia-mysql}"
MYSQL_DATABASE="${MYSQL_DATABASE:?MYSQL_DATABASE wajib diisi}"
MYSQL_ROOT_PASSWORD="${MYSQL_ROOT_PASSWORD:?MYSQL_ROOT_PASSWORD wajib diisi}"

printf "PERINGATAN: Database '%s' di kontainer '%s' akan ditimpa dari '%s'. Lanjutkan? (ketik YA): " \
    "$MYSQL_DATABASE" "$MYSQL_CONTAINER" "$BACKUP_FILE"
read -r CONFIRM

if [ "$CONFIRM" != "YA" ]; then
    echo "Restore dibatalkan."
    exit 0
fi

gunzip -c "$BACKUP_FILE" | docker exec -i "$MYSQL_CONTAINER" \
    mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"

echo "Restore database '${MYSQL_DATABASE}' selesai."
