#!/bin/bash

# =============================================
# Docker Compose Validation Script
# =============================================

set -e

echo "=========================================="
echo "   DOCKER COMPOSE VALIDATION"
echo "=========================================="

# Validate docker-compose.yml
echo ""
echo "📋 Validating docker-compose.yml..."
docker compose config || exit 1
echo "✅ docker-compose.yml is valid"

# Check required environment variables
echo ""
echo "📋 Checking environment variables..."
grep -q "POSTGRES_USER" docker-compose.yml && echo "✅ POSTGRES_USER found"
grep -q "POSTGRES_PASSWORD" docker-compose.yml && echo "✅ POSTGRES_PASSWORD found"
grep -q "REDIS_HOST" docker-compose.yml && echo "✅ REDIS_HOST found"
grep -q "MINIO_ACCESS_KEY" docker-compose.yml && echo "✅ MINIO_ACCESS_KEY found"

# Check service health
echo ""
echo "📋 Checking service health..."
docker compose ps --format "table {{.Name}}\t{{.Status}}" | grep -v "Exited" || echo "No services running"

echo ""
echo "✅ Docker Compose validation complete!"
