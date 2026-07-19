#!/bin/bash
# AIONEX Backup Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Backup\"
echo -e "\=========================================\"

# Configuration
BACKUP_DIR="./backups"
TIMESTAMP=\
RETENTION_DAYS=7

# Create backup directory
mkdir -p \

# Database backup
echo -e "\Backing up database...\"
PGPASSWORD=\ pg_dump -h \ -p \ -U \ -d \ | gzip > "\/database_\.sql.gz"

if [ \False -eq 0 ]; then
    echo -e "\✓ Database backup successful\"
else
    echo -e "\✗ Database backup failed\"
    exit 1
fi

# Application backup
echo -e "\Backing up application files...\"
tar -czf "\/app_\.tar.gz" \\
    apps/ \\
    services/ \\
    packages/ \\
    --exclude='node_modules' \\
    --exclude='*.log' \\
    --exclude='tmp/*'

if [ \False -eq 0 ]; then
    echo -e "\✓ Application backup successful\"
else
    echo -e "\✗ Application backup failed\"
    exit 1
fi

# Backup configuration
echo -e "\Backing up configuration...\"
tar -czf "\/config_\.tar.gz" \\
    .env* \\
    docker-compose*.yml \\
    infrastructure/nginx/conf.d/ \\
    infrastructure/kubernetes/overlays/production/

# Clean up old backups
echo -e "\Cleaning up backups older than \ days...\"
find \ -name "*.sql.gz" -mtime +\ -delete
find \ -name "*.tar.gz" -mtime +\ -delete

echo -e "\=========================================\"
echo -e "\   Backup Complete!\"
echo -e "\=========================================\"
echo -e "\Backup files:\"
ls -lh \
