#!/bin/bash
# AIONEX Restore Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Restore\"
echo -e "\=========================================\"

# Configuration
BACKUP_DIR="./backups"

# List available backups
echo -e "\Available database backups:\"
ls -lh \/database_*.sql.gz | awk '{print \, "(\" \ \")"}'

# Ask for backup file
echo ""
read -p "Enter backup filename to restore (e.g., database_20240101_120000.sql.gz): " BACKUP_FILE

if [ ! -f "\/\" ]; then
    echo -e "\Backup file not found!\"
    exit 1
fi

echo -e "\WARNING: This will overwrite the current database!\"
read -p "Are you sure? (yes/no): " CONFIRM

if [ "\" != "yes" ]; then
    echo -e "\Restore cancelled.\"
    exit 0
fi

# Restore database
echo -e "\Restoring database...\"
gunzip -c \/\ | PGPASSWORD=\ psql -h \ -p \ -U \ -d \

if [ \True -eq 0 ]; then
    echo -e "\✓ Database restore successful\"
else
    echo -e "\✗ Database restore failed\"
    exit 1
fi

# Restore application files (optional)
read -p "Restore application files? (yes/no): " RESTORE_APP

if [ "\" = "yes" ]; then
    echo -e "\Available application backups:\"
    ls -lh \/app_*.tar.gz | awk '{print \, "(\" \ \")"}'
    
    read -p "Enter app backup filename: " APP_BACKUP_FILE
    
    if [ ! -f "\/\" ]; then
        echo -e "\App backup file not found!\"
        exit 1
    fi
    
    echo -e "\Restoring application files...\"
    tar -xzf "\/\" -C .
    echo -e "\✓ Application files restored\"
fi

echo -e "\=========================================\"
echo -e "\   Restore Complete!\"
echo -e "\=========================================\"
