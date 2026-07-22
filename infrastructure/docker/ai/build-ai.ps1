# =============================================
# BUILD AI SERVICE DOCKER IMAGE
# =============================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   BUILD AI SERVICE DOCKER IMAGE" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Navigate to AI service
cd C:\projects\AIONEX\services\ai-service

# Stop and remove existing container
Write-Host "🛑 Removing existing container..." -ForegroundColor Yellow
docker stop aionex-ai-dev 2>&1 | Out-Null
docker rm aionex-ai-dev 2>&1 | Out-Null

# Build the image
Write-Host "📦 Building Docker image..." -ForegroundColor Yellow
docker build -t aionex-ai:dev -f ../infrastructure/docker/ai/Dockerfile .

# Run the container
Write-Host "🚀 Running container..." -ForegroundColor Yellow
docker run -d -p 5000:5000 --name aionex-ai-dev aionex-ai:dev

# Wait for startup
Write-Host "⏳ Waiting for startup..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Test the container
Write-Host "🧪 Testing container..." -ForegroundColor Yellow
{"status":"ok","service":"AIONEX API","version":"1.0.0"} = curl -s http://localhost:5000/api/v1/health
if ({"status":"ok","service":"AIONEX API","version":"1.0.0"} -match "healthy") {
    Write-Host "  ✅ AI Service is running!" -ForegroundColor Green
    Write-Host "  Response: {"status":"ok","service":"AIONEX API","version":"1.0.0"}" -ForegroundColor Gray
} else {
    Write-Host "  ❌ AI Service failed to start" -ForegroundColor Red
    Write-Host "Check logs: docker logs aionex-ai-dev" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=========================================" -ForegroundColor Green
Write-Host "   ✅ AI SERVICE DOCKER BUILD COMPLETE!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
