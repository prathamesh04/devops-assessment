#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="$(dirname "$0")/../backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
EXPORT_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.sql"

mkdir -p "${BACKUP_DIR}"

echo "🔄 Initiating Database Backup stream..."
docker exec -t local_postgres_db pg_dump -U engine_user -d booking_engine --clean --if-exists > "${EXPORT_FILE}"

echo "✅ Backup successfully exported to: ${EXPORT_FILE}"
