#!/bin/bash
# AIONEX Production Deployment Script

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "\=========================================\"
echo -e "\   AIONEX Production Deployment\"
echo -e "\=========================================\"

# Confirmation
echo -e "\WARNING: This will deploy to PRODUCTION!\"
read -p "Are you sure? (yes/no): " CONFIRM

if [ "\" != "yes" ]; then
    echo -e "\Deployment cancelled.\"
    exit 0
fi

# Load production environment variables
if [ -f ".env.production" ]; then
    export \
    echo -e "\Loaded production environment variables\"
else
    echo -e "\Production environment file not found!\"
    exit 1
fi

# Build production images
echo -e "\Building production Docker images...\"
docker-compose -f docker-compose.prod.yml build

# Push to registry
echo -e "\Pushing images to registry...\"
docker-compose -f docker-compose.prod.yml push

# Deploy with Docker Compose
echo -e "\Deploying containers...\"
docker-compose -f docker-compose.prod.yml up -d

# Run database migrations
echo -e "\Running database migrations...\"
docker exec aionex-backend npm run migrate

# Health check
echo -e "\Performing health check...\"
sleep 10
curl -f http://localhost:3000/health || {
    echo -e "\Health check failed!\"
    exit 1
}

# Verify deployment
echo -e "\Verifying deployment...\"
kubectl get pods -n production

echo -e "\=========================================\"
echo -e "\   Production Deployment Complete!\"
echo -e "\=========================================\"
echo -e "\Application URL: https://aionex.com\"
