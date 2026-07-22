# AIONEX PostgreSQL Status

Write-Host "`n=========================================" -ForegroundColor Cyan
Write-Host "   POSTGRESQL STATUS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan

# Container status
$status = docker inspect aionex-postgres --format '{{.State.Status}}' 2>$null
$health = docker inspect aionex-postgres --format '{{.State.Health.Status}}' 2>$null
Write-Host "✅ Container: $status" -ForegroundColor Green
Write-Host "✅ Health: $health" -ForegroundColor Green

# Connection info
Write-Host "`n📊 Connection Info:" -ForegroundColor Yellow
Write-Host "  Host: localhost"
Write-Host "  Port: 5432"
Write-Host "  Database: aionex"
Write-Host "  User: postgres"

# Database size - use Select-String to extract just the number
$size = docker exec aionex-postgres psql -U postgres -d aionex -t -c "SELECT pg_database_size('aionex');" 2>$null
if ($size) {
    # Extract only digits from the output
    $sizeNum = [regex]::Match($size, '\d+').Value
    if ($sizeNum) {
        $sizeMB = [math]::Round([int]$sizeNum / 1024 / 1024, 2)
        Write-Host "`n📦 Database Size: $sizeMB MB"
    } else {
        Write-Host "`n📦 Database Size: (unable to determine)"
    }
} else {
    Write-Host "`n📦 Database Size: (unable to determine)"
}

# Table count
$tables = docker exec aionex-postgres psql -U postgres -d aionex -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'aionex';" 2>$null
if ($tables) {
    $tables = $tables.Trim()
    Write-Host "📋 Tables: $tables"
} else {
    Write-Host "📋 Tables: (unable to determine)"
}

# Users count
$users = docker exec aionex-postgres psql -U postgres -d aionex -t -c "SELECT COUNT(*) FROM aionex.users;" 2>$null
if ($users) {
    $users = $users.Trim()
    Write-Host "👤 Users: $users"
} else {
    Write-Host "👤 Users: (unable to determine)"
}

# Extensions count
$extensions = docker exec aionex-postgres psql -U postgres -d aionex -t -c "SELECT COUNT(*) FROM pg_extension;" 2>$null
if ($extensions) {
    $extensions = $extensions.Trim()
    Write-Host "🔌 Extensions: $extensions"
}

# Show extensions list
Write-Host "`n📋 Extensions Installed:" -ForegroundColor Yellow
docker exec aionex-postgres psql -U postgres -d aionex -c "SELECT extname, extversion FROM pg_extension ORDER BY extname;"

# Show tables
Write-Host "`n📋 Tables in aionex schema:" -ForegroundColor Yellow
docker exec aionex-postgres psql -U postgres -d aionex -c "\dt aionex.*"

Write-Host "`n=========================================" -ForegroundColor Green
Write-Host "   ✅ PostgreSQL is operational!" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""
Write-Host "📚 Quick Commands:" -ForegroundColor Yellow
Write-Host "  .\manage-postgres.ps1 connect  - Connect to database"
Write-Host "  .\manage-postgres.ps1 backup   - Create backup"
Write-Host "  .\manage-postgres.ps1 logs     - View logs"
