# =============================================
# RUN BACKEND WITH DOCKER - FIXED
# =============================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   RUN BACKEND WITH DOCKER" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Your host IP (found from ipconfig)
 = "10.129.116.187"

Write-Host "📡 Using host IP: " -ForegroundColor Yellow

# Stop and remove container
Write-Host "
🛑 Removing existing container..." -ForegroundColor Yellow
docker stop aionex-backend-dev 2>&1 | Out-Null
docker rm aionex-backend-dev 2>&1 | Out-Null

# Run container with host IP
Write-Host "
🚀 Starting container..." -ForegroundColor Yellow
docker run -d -p 3000:3000 --name aionex-backend-dev 
  -e NODE_ENV=development 
  -e PORT=3000 
  -e DB_HOST= 
  -e DB_PORT=5432 
  -e DB_USERNAME=postgres 
  -e DB_PASSWORD=postgres 
  -e DB_DATABASE=aionex 
  -e REDIS_HOST= 
  -e REDIS_PORT=6379 
  -e MINIO_ENDPOINT= 
  -e MINIO_PORT=9000 
  -e MINIO_ACCESS_KEY=admin 
  -e MINIO_SECRET_KEY=StrongPassword123 
  -e MINIO_USE_SSL=false 
  aionex-backend:dev

# Wait for startup
Write-Host "
⏳ Waiting for container to start..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

# Test health
Write-Host "
🧪 Testing health..." -ForegroundColor Yellow
 = curl -s http://localhost:3000/api/v1/health
if ( -match "ok") {
    Write-Host "  ✅ Health check passed!" -ForegroundColor Green
} else {
    Write-Host "  ❌ Health check failed" -ForegroundColor Red
}

# Test upload
Write-Host "
📤 Testing upload..." -ForegroundColor Yellow
echo "Hello from Docker with host IP!" > test.txt
 = curl -s -X POST -F "file=@test.txt" http://localhost:3000/api/v1/storage/upload/images
if ( -match "success") {
    Write-Host "  ✅ Upload successful!" -ForegroundColor Green
    Write-Host "  Response: " -ForegroundColor Gray
} else {
    Write-Host "  ❌ Upload failed" -ForegroundColor Red
    Write-Host "  Response: " -ForegroundColor Gray
    Write-Host "
Check logs: docker logs aionex-backend-dev" -ForegroundColor Yellow
}
