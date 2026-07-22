Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX QUICK STATUS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Check Docker
try {
    $dockerVersion = docker version --format '{{.Server.Version}}' 2>$null
    if ($dockerVersion) {
        Write-Host "✅ Docker: $dockerVersion" -ForegroundColor Green
    } else {
        Write-Host "❌ Docker: Not running" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Docker: Not running" -ForegroundColor Red
}

# Check services
Write-Host "`n📦 Services:" -ForegroundColor Yellow
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" 2>$null

Write-Host "`n=========================================" -ForegroundColor Green
