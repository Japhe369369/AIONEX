# Nginx Management Commands for AIONEX

param(
    [string]$Action = "status"
)

$ContainerName = "aionex-nginx"

function Show-Status {
    Write-Host "`n=========================================" -ForegroundColor Cyan
    Write-Host "   NGINX STATUS" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    $status = docker inspect -f '{{.State.Status}}' $ContainerName 2>$null
    if ($status -eq "running") {
        Write-Host "✅ Container: Running" -ForegroundColor Green
        Write-Host "✅ Health: $(docker inspect -f '{{.State.Health.Status}}' $ContainerName)" -ForegroundColor Green
        
        Write-Host "`n📊 Nginx Info:" -ForegroundColor Yellow
        Write-Host "  HTTP: http://localhost" -ForegroundColor Gray
        Write-Host "  HTTPS: https://localhost" -ForegroundColor Gray
        
        Write-Host "`n📋 Configuration:" -ForegroundColor Yellow
        docker exec $ContainerName nginx -t 2>$null
    } else {
        Write-Host "❌ Container is not running" -ForegroundColor Red
    }
}

function Show-Logs { docker logs -f $ContainerName }

function Reload {
    Write-Host "🔄 Reloading Nginx configuration..." -ForegroundColor Yellow
    docker exec $ContainerName nginx -s reload
    Write-Host "✅ Nginx reloaded" -ForegroundColor Green
}

function Test-Config {
    Write-Host "🧪 Testing Nginx configuration..." -ForegroundColor Yellow
    docker exec $ContainerName nginx -t
}

function Test-Services {
    Write-Host "`n🧪 Testing all services through Nginx..." -ForegroundColor Yellow
    
    Write-Host "`n🔗 Web Application:" -ForegroundColor Yellow
    curl -s -o /dev/null -w "  HTTP Status: %{http_code}\n" http://localhost/
    
    Write-Host "`n⚙️ API Gateway:" -ForegroundColor Yellow
    curl -s http://localhost/api/v1/health | ConvertFrom-Json | ForEach-Object { Write-Host "  Status: $($_.status)" }
    
    Write-Host "`n🧠 AI Service:" -ForegroundColor Yellow
    curl -s http://localhost/ai/api/v1/health | ConvertFrom-Json | ForEach-Object { Write-Host "  Status: $($_.status)" }
    
    Write-Host "`n❤️ Health Check:" -ForegroundColor Yellow
    curl -s http://localhost/health
}

switch ($Action) {
    "status" { Show-Status }
    "logs" { Show-Logs }
    "reload" { Reload }
    "test" { Test-Config }
    "services" { Test-Services }
    default {
        Write-Host "Usage: .\manage-nginx.ps1 [status|logs|reload|test|services]" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  status    - Show Nginx status"
        Write-Host "  logs      - View Nginx logs"
        Write-Host "  reload    - Reload Nginx configuration"
        Write-Host "  test      - Test Nginx configuration"
        Write-Host "  services  - Test all services through Nginx"
    }
}
