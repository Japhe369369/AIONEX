# =============================================
# DOCKER SETUP SCRIPT
# =============================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX DOCKER SETUP" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check Docker
Write-Host "🔍 Checking Docker..." -ForegroundColor Yellow
$dockerVersion = docker --version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✅ Docker installed: $dockerVersion" -ForegroundColor Green
} else {
    Write-Host "  ❌ Docker not installed!" -ForegroundColor Red
    exit 1
}

# Check Docker Compose
Write-Host ""
Write-Host "🔍 Checking Docker Compose..." -ForegroundColor Yellow
$composeVersion = docker compose version 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  ✅ Docker Compose: $composeVersion" -ForegroundColor Green
} else {
    Write-Host "  ❌ Docker Compose not available!" -ForegroundColor Red
    exit 1
}

# Stop existing containers
Write-Host ""
Write-Host "🛑 Stopping existing containers..." -ForegroundColor Yellow
docker compose down 2>&1 | Out-Null
Write-Host "  ✅ Containers stopped" -ForegroundColor Green

# Build and start
Write-Host ""
Write-Host "🚀 Building and starting services..." -ForegroundColor Yellow
docker compose up -d --build

# Check services
Write-Host ""
Write-Host "🔍 Checking services..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host ""
Write-Host "📊 Services Status:" -ForegroundColor Yellow
docker compose ps

Write-Host ""
Write-Host "=========================================" -ForegroundColor Green
Write-Host "   ✅ DOCKER SETUP COMPLETE!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 URLs:" -ForegroundColor Yellow
Write-Host "  API Gateway: http://localhost:3000" -ForegroundColor Gray
Write-Host "  AI Service:  http://localhost:5000" -ForegroundColor Gray
Write-Host "  MinIO:       http://localhost:9001" -ForegroundColor Gray
Write-Host "  Adminer:     http://localhost:8080" -ForegroundColor Gray
Write-Host ""
Write-Host "📋 Commands:" -ForegroundColor Yellow
Write-Host "  docker compose up -d     # Start all services" -ForegroundColor Gray
Write-Host "  docker compose down      # Stop all services" -ForegroundColor Gray
Write-Host "  docker compose logs -f   # View logs" -ForegroundColor Gray
Write-Host "  docker compose ps        # Check status" -ForegroundColor Gray
