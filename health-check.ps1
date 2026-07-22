# AIONEX End-to-End Health Check Script
# Run this to verify all services are working

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX HEALTH CHECK" -ForegroundColor Cyan
Write-Host "   $(Get-Date)" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

$endpoints = @(
    @{Name="API Gateway"; URL="http://localhost:3000/api/v1/health"; Expected="ok"},
    @{Name="AI Service"; URL="http://localhost:5000/api/v1/health"; Expected="healthy"},
    @{Name="Nginx Health"; URL="http://localhost/health"; Expected="healthy"},
    @{Name="Nginx API Gateway"; URL="http://localhost/api/v1/health"; Expected="ok"},
    @{Name="Nginx AI Service"; URL="http://localhost/ai/api/v1/health"; Expected="healthy"},
    @{Name="MinIO Console"; URL="http://localhost/minio/"; Expected="200"},
    @{Name="Adminer"; URL="http://localhost:8081"; Expected="200"}
)

$allHealthy = $true
$results = @()

foreach ($endpoint in $endpoints) {
    $name = $endpoint.Name
    $url = $endpoint.URL
    $expected = $endpoint.Expected
    
    Write-Host "🔍 Checking $name..." -NoNewline
    
    try {
        # Determine check type based on URL
        if ($url -match "minio|adminer") {
            # HTTP status check
            $statusCode = curl -s -o /dev/null -w "%{http_code}" $url 2>$null
            if ($statusCode -eq "200") {
                Write-Host " ✅ (HTTP $statusCode)" -ForegroundColor Green
                $results += [PSCustomObject]@{Name=$name; Status="✅"; Details="HTTP $statusCode"}
            } else {
                Write-Host " ❌ (HTTP $statusCode)" -ForegroundColor Red
                $allHealthy = $false
                $results += [PSCustomObject]@{Name=$name; Status="❌"; Details="HTTP $statusCode"}
            }
        } else {
            # JSON response check
            $response = curl -s $url 2>$null | ConvertFrom-Json
            if ($response -and $response.status -eq $expected) {
                Write-Host " ✅ (Status: $($response.status))" -ForegroundColor Green
                $results += [PSCustomObject]@{Name=$name; Status="✅"; Details="Status: $($response.status)"}
            } else {
                Write-Host " ❌ (Expected: $expected)" -ForegroundColor Red
                $allHealthy = $false
                $results += [PSCustomObject]@{Name=$name; Status="❌"; Details="Expected: $expected"}
            }
        }
    } catch {
        Write-Host " ❌ (Error: $($_.Exception.Message))" -ForegroundColor Red
        $allHealthy = $false
        $results += [PSCustomObject]@{Name=$name; Status="❌"; Details="Error"}
    }
}

Write-Host "`n=========================================" -ForegroundColor Green
if ($allHealthy) {
    Write-Host "   ✅ ALL SERVICES ARE HEALTHY!" -ForegroundColor Green
} else {
    Write-Host "   ⚠️ SOME SERVICES ARE NOT HEALTHY!" -ForegroundColor Red
}
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

# Show detailed results
$results | Format-Table -Property Name, Status, Details -AutoSize

# Return exit code
if ($allHealthy) { exit 0 } else { exit 1 }
