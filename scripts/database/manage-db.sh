#!/bin/bash
# AIONEX Database Management Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Database Management\"
echo -e "\=========================================\"

# Show menu
echo -e "\Select an option:\"
echo "1. Run migrations"
echo "2. Rollback migration"
echo "3. Seed database"
echo "4. Reset database"
echo "5. Show database status"
echo "6. Exit"

read -p "Enter option (1-6): " OPTION

case \ in
    1)
        echo -e "\Running migrations...\"
        ./database/scripts/migrate.sh
        ;;
    2)
        echo -e "\Rolling back migration...\"
        read -p "Enter migration name to rollback: " MIGRATION
        PGPASSWORD=\ psql -h \ -p \ -U \ -d \ -f "database/migrations/\"
        ;;
    3)
        echo -e "\Seeding database...\"
        PGPASSWORD=\ psql -h \ -p \ -U \ -d \ -f database/seed/seed.sql
        echo -e "\✓ Database seeded\"
        ;;
    4)
        echo -e "\WARNING: This will reset the database!\"
        read -p "Are you sure? (yes/no): " CONFIRM
        if [ "\" = "yes" ]; then
            echo -e "\Resetting database...\"
            PGPASSWORD=\ psql -h \ -p \ -U \ -d \ << EOF
DROP SCHEMA public CASCADE;
CREATE SCHEMA public;
GRANT ALL ON SCHEMA public TO postgres;
EOF
            echo -e "\✓ Database reset\"
            echo -e "\Running migrations...\"
            ./database/scripts/migrate.sh
            echo -e "\Seeding database...\"
            PGPASSWORD=\ psql -h \ -p \ -U \ -d \ -f database/seed/seed.sql
            echo -e "\✓ Database reset complete\"
        fi
        ;;
    5)
        echo -e "\Database status:\"
        PGPASSWORD=\ psql -h \ -p \ -U \ -d \ << EOF
SELECT 
    pg_database_size('aionex')/1024/1024 || ' MB' AS size,
    (SELECT COUNT(*) FROM users) AS users,
    (SELECT COUNT(*) FROM predictions) AS predictions,
    (SELECT COUNT(*) FROM documents) AS documents;
EOF
        ;;
    6)
        echo -e "\Exiting...\"
        exit 0
        ;;
    *)
        echo -e "\Invalid option\"
        exit 1
        ;;
esac

echo -e "\Database management complete!\"
