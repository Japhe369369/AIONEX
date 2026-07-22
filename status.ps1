# Quick AIONEX Status Check

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX SERVICE STATUS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

$services = @(
    @{Name="PostgreSQL"; Host="localhost"; Port=5432},
    @{Name="Redis"; Host="localhost"; Port=6379},
    @{Name="MinIO"; Host="localhost"; Port=9000},
    @{Name="API Gateway"; Host="localhost"; Port=3000},
    @{Name="AI Service"; Host="localhost"; Port=5000},
    @{Name="Adminer"; Host="localhost"; Port=8080}
)

foreach ($svc in $services) {
    $color = "Red"
    $status = "❌"
    try {
        $test = Test-NetConnection -ComputerName $svc.Host -Port $svc.Port -WarningAction SilentlyContinue -ErrorAction SilentlyContinue
        if ($test.TcpTestSucceeded) {
            $color = "Green"
            $status = "✅"
        }
    } catch {
        $color = "Red"
        $status = "❌"
    }
    Write-Host "$status $($svc.Name): " -NoNewline
    Write-Host "$($svc.Host):$($svc.Port)" -ForegroundColor $color
}

Write-Host "`n=========================================" -ForegroundColor Green
Write-Host "   Container Status" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | findstr aionex

Write-Host "`n=========================================" -ForegroundColor Green
Write-Host "   Health Check Results" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green

Write-Host "`nAPI Gateway: " -NoNewline
curl -s http://localhost:3000/api/v1/health 2>$null | ConvertFrom-Json | ForEach-Object { Write-Host "✅ $($_.status)" -ForegroundColor Green }

Write-Host "AI Service: " -NoNewline
curl -s http://localhost:5000/api/v1/health 2>$null | ConvertFrom-Json | ForEach-Object { Write-Host "✅ $($_.status)" -ForegroundColor Green }
