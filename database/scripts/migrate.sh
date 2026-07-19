#!/bin/bash
# AIONEX Database Migration Script

# Configuration
DB_NAME="aionex"
DB_USER="postgres"
DB_HOST="localhost"
DB_PORT="5432"
MIGRATIONS_DIR="./database/migrations"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Database Migrations\"
echo -e "\=========================================\"

# Create migrations table if it doesn't exist
PGPASSWORD=\ psql -h \ -p \ -U \ -d \ << EOF
CREATE TABLE IF NOT EXISTS migrations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
EOF

# Get list of applied migrations
APPLIED_MIGRATIONS=\

echo -e "\Applying migrations...\"

# Apply migrations
for migration in \; do
    migration_name=\
    
    if echo "\" | grep -q "\"; then
        echo -e "\  Skipping: \ (already applied)\"
        continue
    fi
    
    echo -e "\  Applying: \\"
    
    PGPASSWORD=\ psql -h \ -p \ -U \ -d \ -f \
    
    if [ \False -eq 0 ]; then
        PGPASSWORD=\ psql -h \ -p \ -U \ -d \ -c "INSERT INTO migrations (name) VALUES ('\');"
        echo -e "\    ✓ Applied successfully\"
    else
        echo -e "\    ✗ Failed to apply migration!\"
        exit 1
    fi
done

echo -e "\Migrations complete!\"
