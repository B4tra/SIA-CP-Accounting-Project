#!/bin/sh
set -eu

echo "[$(date -Iseconds)] Layanan backup harian MySQL aktif (retensi: ${BACKUP_RETENTION_DAYS:-14} hari)."

while true; do
    # Jalankan backup setiap 24 jam
    sleep 86400
    /bin/sh /scripts/backup.sh || echo "[$(date -Iseconds)] PERINGATAN: Backup harian gagal." >&2
done
