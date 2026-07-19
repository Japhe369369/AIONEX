#!/bin/bash
# AIONEX Database Backup Script

# Configuration
BACKUP_DIR="./database/backups"
DB_NAME="aionex"
DB_USER="postgres"
DB_HOST="localhost"
DB_PORT="5432"
RETENTION_DAYS=7

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Database Backup\"
echo -e "\=========================================\"

# Create backup directory if it doesn't exist
mkdir -p \

# Generate backup filename with timestamp
TIMESTAMP=\
BACKUP_FILE="\/aionex_\.sql.gz"

echo -e "\Creating backup: \\"

# Perform backup
PGPASSWORD=\ pg_dump -h \ -p \ -U \ -d \ | gzip > \

# Check if backup was successful
if [ \False -eq 0 ]; then
    echo -e "\Backup completed successfully!\"
    
    # Get file size
    SIZE=\
    echo -e "\Backup size: \\"
else
    echo -e "\Backup failed!\"
    exit 1
fi

# Clean up old backups
echo -e "\Cleaning up backups older than \ days...\"
find \ -name "aionex_*.sql.gz" -mtime +\ -delete

echo -e "\Backup process complete!\"
