#!/bin/bash
# AIONEX Deployment Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "\=========================================\"
echo -e "\   AIONEX Deployment Script\"
echo -e "\=========================================\"

# Check environment
if [ -z "\" ]; then
    echo -e "\Error: Environment not specified\"
    echo "Usage: ./deploy.sh [development|staging|production]"
    exit 1
fi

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
docker-compose -f docker-compose.prod.yml build

# Push to registry (if production)
if [ "\" = "production" ]; then
    echo -e "\Pushing images to registry...\"
    docker-compose -f docker-compose.prod.yml push
fi

# Deploy with Docker Compose
echo -e "\Deploying containers...\"
docker-compose -f docker-compose.prod.yml up -d

# Run migrations
echo -e "\Running database migrations...\"
docker exec aionex-backend npm run migrate

# Health check
echo -e "\Performing health check...\"
sleep 10
curl -f http://localhost:3000/health || {
    echo -e "\Health check failed!\"
    exit 1
}

echo -e "\=========================================\"
echo -e "\   Deployment Complete!\"
echo -e "\=========================================\"
