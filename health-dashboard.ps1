# AIONEX Health Dashboard
Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX HEALTH DASHBOARD" -ForegroundColor Cyan
Write-Host "   $(Get-Date)" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Check each service
$services = @(
    @{Name="API Gateway"; URL="http://localhost:3000/api/v1/health"; Check="json"},
    @{Name="AI Service"; URL="http://localhost:5000/api/v1/health"; Check="json"},
    @{Name="PostgreSQL"; Check="pg"},
    @{Name="Redis"; Check="redis"},
    @{Name="MinIO"; URL="http://localhost:9000/minio/health/live"; Check="http"},
    @{Name="Nginx"; URL="http://localhost/health"; Check="http"},
    @{Name="Adminer"; URL="http://localhost:8081"; Check="http"}
)

$allHealthy = $true

foreach ($svc in $services) {
    $status = "❌"
    $color = "Red"
    
    switch ($svc.Check) {
        "json" {
            try {
                $response = curl -s $svc.URL 2>$null | ConvertFrom-Json
                if ($response.status -match "ok|healthy") {
                    $status = "✅"
                    $color = "Green"
                }
            } catch {
                $status = "❌"
                $color = "Red"
                $allHealthy = $false
            }
        }
        "http" {
            try {
                $code = curl -s -o /dev/null -w "%{http_code}" $svc.URL 2>$null
                if ($code -eq "200") {
                    $status = "✅"
                    $color = "Green"
                }
            } catch {
                $status = "❌"
                $color = "Red"
                $allHealthy = $false
            }
        }
        "pg" {
            try {
                $result = docker exec aionex-postgres pg_isready -U postgres 2>$null
                if ($result -match "accepting") {
                    $status = "✅"
                    $color = "Green"
                }
            } catch {
                $status = "❌"
                $color = "Red"
                $allHealthy = $false
            }
        }
        "redis" {
            try {
                $result = docker exec aionex-redis redis-cli ping 2>$null
                if ($result -eq "PONG") {
                    $status = "✅"
                    $color = "Green"
                }
            } catch {
                $status = "❌"
                $color = "Red"
                $allHealthy = $false
            }
        }
    }
    
    Write-Host "$status $($svc.Name): " -NoNewline
    Write-Host "$($svc.URL)" -ForegroundColor $color
}

Write-Host ""
if ($allHealthy) {
    Write-Host "✅ ALL SERVICES ARE HEALTHY!" -ForegroundColor Green
} else {
    Write-Host "⚠️ SOME SERVICES ARE NOT HEALTHY!" -ForegroundColor Red
}
Write-Host "=========================================" -ForegroundColor Green
