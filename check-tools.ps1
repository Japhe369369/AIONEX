# AIONEX Developer Tools Check Script

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   AIONEX DEVELOPER TOOLS CHECK" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

$tools = @(
    @{Name="Git"; Command="git --version"},
    @{Name="Docker"; Command="docker --version"},
    @{Name="Docker Compose"; Command="docker compose version"},
    @{Name="Flutter"; Command="flutter --version"},
    @{Name="Node.js"; Command="node --version"},
    @{Name="npm"; Command="npm --version"},
    @{Name="NestJS CLI"; Command="nest --version"},
    @{Name="Python"; Command="python --version"},
    @{Name="PostgreSQL Client"; Command="psql --version"},
    @{Name="Redis CLI"; Command="redis-cli --version"},
    @{Name="curl"; Command="curl --version"},
    @{Name="jq"; Command="jq --version"}
)

$allGood = $true
foreach ($tool in $tools) {
    $result = Invoke-Expression "$($tool.Command) 2>&1" 2>$null
    if ($result -and $result -notmatch "not found|not recognized") {
        $version = if ($result -is [array]) { $result[0] } else { $result }
        Write-Host "  ✅ $($tool.Name): $version" -ForegroundColor Green
    } else {
        Write-Host "  ❌ $($tool.Name): Not found" -ForegroundColor Red
        $allGood = $false
    }
}

Write-Host ""
if ($allGood) {
    Write-Host "✅ All tools are installed and accessible!" -ForegroundColor Green
} else {
    Write-Host "⚠️ Some tools are missing. Please install them." -ForegroundColor Yellow
}
Write-Host "=========================================" -ForegroundColor Green
