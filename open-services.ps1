# AIONEX Quick Access Script
Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX SERVICES QUICK ACCESS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "🌐 Opening services in browser..." -ForegroundColor Yellow

$services = @(
    @{Name="Web App"; URL="http://localhost"},
    @{Name="API Gateway"; URL="http://localhost/api/v1/health"},
    @{Name="AI Service"; URL="http://localhost/ai/api/v1/health"},
    @{Name="AI Docs"; URL="http://localhost/ai/docs"},
    @{Name="MinIO Console"; URL="http://localhost/minio/"},
    @{Name="Health Check"; URL="http://localhost/health"},
    @{Name="Adminer"; URL="http://localhost:8081"}
)

foreach ($svc in $services) {
    Write-Host "  Opening $($svc.Name): $($svc.URL)" -ForegroundColor Gray
    Start-Process $svc.URL
    Start-Sleep -Milliseconds 300
}

Write-Host ""
Write-Host "✅ All services opened in browser!" -ForegroundColor Green
