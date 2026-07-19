#!/bin/bash
# AIONEX Utilities Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Utilities\"
echo -e "\=========================================\"

# Show menu
echo -e "\Select a utility:\"
echo "1. Clean project (remove node_modules, build, dist)"
echo "2. Check dependencies (audit and update)"
echo "3. Run all tests"
echo "4. Generate API documentation"
echo "5. Check code formatting"
echo "6. Format code"
echo "7. Exit"

read -p "Enter option (1-7): " OPTION

case \ in
    1)
        echo -e "\Cleaning project...\"
        find . -name "node_modules" -type d -prune -exec rm -rf {} \;
        find . -name "dist" -type d -prune -exec rm -rf {} \;
        find . -name "build" -type d -prune -exec rm -rf {} \;
        find . -name "*.log" -type f -delete
        echo -e "\✓ Project cleaned\"
        ;;
    2)
        echo -e "\Checking dependencies...\"
        npm audit
        echo -e "\Checking for updates...\"
        npm outdated
        echo -e "\Do you want to update? (yes/no): \"
        read UPDATE
        if [ "\" = "yes" ]; then
            npm update
            echo -e "\✓ Dependencies updated\"
        fi
        ;;
    3)
        echo -e "\Running all tests...\"
        npm test
        ;;
    4)
        echo -e "\Generating API documentation...\"
        npx redoc-cli build docs/api/openapi.json -o docs/api/index.html
        echo -e "\✓ API documentation generated at docs/api/index.html\"
        ;;
    5)
        echo -e "\Checking code formatting...\"
        npx prettier --check . && npx eslint .
        if [ \True -eq 0 ]; then
            echo -e "\✓ Code formatting is correct\"
        else
            echo -e "\✗ Code formatting issues found\"
        fi
        ;;
    6)
        echo -e "\Formatting code...\"
        npx prettier --write .
        npx eslint --fix .
        echo -e "\✓ Code formatted\"
        ;;
    7)
        echo -e "\Exiting...\"
        exit 0
        ;;
    *)
        echo -e "\Invalid option\"
        exit 1
        ;;
esac

echo -e "\Utility complete!\"
