#!/bin/bash

# =============================================
# Docker Image Validation Script
# =============================================

set -e

DOCKER_IMAGE="aionex"

echo "=========================================="
echo "   DOCKER IMAGE VALIDATION"
echo "=========================================="

# List all images
echo ""
echo "📋 Built Docker Images:"
docker images | grep 

# Test each image
images=(
    "-postgres:latest"
    "-redis:latest"
    "-minio:latest"
    "-api-gateway:latest"
    "-ai-service:latest"
    "-nginx:latest"
)

for image in "\"; do
    echo ""
    echo "📋 Testing \..."
    
    # Check if image exists
    if docker image inspect "\" > /dev/null 2>&1; then
        echo "  ✅ Image exists"
        
        # Check image size
        size=\
        echo "  📊 Image size: \1,753"
        
        # Check image layers
        layers=\
        echo "  📊 Layers: \"
    else
        echo "  ❌ Image not found"
        exit 1
    fi
done

echo ""
echo "✅ Docker image validation complete!"
