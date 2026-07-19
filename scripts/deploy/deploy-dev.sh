#!/bin/bash
# AIONEX Development Deployment Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Development Deployment\"
echo -e "\=========================================\"

# Check if environment is specified
ENVIRONMENT=\
echo -e "\Deploying to: \\"

# Load environment variables
if [ -f ".env.\" ]; then
    export \
    echo -e "\Loaded environment variables\"
else
    echo -e "\Environment file .env.\ not found!\"
    exit 1
fi

# Build Docker images
echo -e "\Building Docker images...\"
docker-compose -f docker-compose.yml build

# Start services
echo -e "\Starting services...\"
docker-compose -f docker-compose.yml up -d

# Wait for services to be ready
echo -e "\Waiting for services to be ready...\"
sleep 10

# Run database migrations
echo -e "\Running database migrations...\"
docker exec aionex-backend npm run migrate

# Health check
echo -e "\Performing health check...\"
curl -f http://localhost:3000/health || {
    echo -e "\Health check failed!\"
    exit 1
}

echo -e "\Deployment complete!\"
echo -e "\Services running at:\"
echo -e "  Web: http://localhost:80"
echo -e "  API: http://localhost:3000"
echo -e "  AI: http://localhost:5000"
echo -e "  Database: localhost:5432"
echo -e "  Redis: localhost:6379"
