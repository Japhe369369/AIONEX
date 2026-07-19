#!/bin/bash
# AIONEX Database Restore Script

# Configuration
BACKUP_DIR="./database/backups"
DB_NAME="aionex"
DB_USER="postgres"
DB_HOST="localhost"
DB_PORT="5432"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Database Restore\"
echo -e "\=========================================\"

# List available backups
echo -e "\Available backups:\"
ls -lh \/aionex_*.sql.gz

# Ask for backup file
echo ""
read -p "Enter backup filename to restore: " BACKUP_FILE

if [ ! -f "\/\" ]; then
    echo -e "\Backup file not found!\"
    exit 1
fi

echo -e "\WARNING: This will overwrite the current database!\"
read -p "Are you sure? (yes/no): " CONFIRM

if [ "\" != "yes" ]; then
    echo -e "\Restore cancelled.\"
    exit 1
fi

echo -e "\Restoring database from: \\"

# Perform restore
gunzip -c \/\ | PGPASSWORD=\ psql -h \ -p \ -U \ -d \

if [ \True -eq 0 ]; then
    echo -e "\Database restored successfully!\"
else
    echo -e "\Restore failed!\"
    exit 1
fi
