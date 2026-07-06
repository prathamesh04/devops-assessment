#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="$(dirname "$0")/../backups"

echo "🔎 Inspecting files..."
LATEST_BACKUP=$(ls -t "${BACKUP_DIR}"/backup_*.sql 2>/dev/null | head -n 1 || true)

if [ -z "${LATEST_BACKUP}" ]; then
  echo "❌ Error: Found no valid database dump files inside ${BACKUP_DIR}"
  exit 1
fi

echo "🔄 Restoring latest data state from: ${LATEST_BACKUP}..."
docker exec -i local_postgres_db psql -U engine_user -d booking_engine < "${LATEST_BACKUP}"

echo "✅ System restoration phase completed."
