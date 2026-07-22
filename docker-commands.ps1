# =============================================
# DOCKER QUICK COMMANDS
# =============================================

# Start all services
function start-aionex {
    docker compose up -d
}

# Stop all services
function stop-aionex {
    docker compose down
}

# View logs
function logs-aionex {
    docker compose logs -f
}

# Check status
function status-aionex {
    docker compose ps
}

# Rebuild and start
function rebuild-aionex {
    docker compose down
    docker compose up -d --build
}

# Restart all services
function restart-aionex {
    docker compose restart
}

# Clean everything
function clean-aionex {
    docker compose down -v
    docker system prune -f
}

# Show URLs
function urls-aionex {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "   AIONEX URLs" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "  API Gateway: http://localhost:3000" -ForegroundColor Gray
    Write-Host "  AI Service:  http://localhost:5000" -ForegroundColor Gray
    Write-Host "  MinIO:       http://localhost:9001" -ForegroundColor Gray
    Write-Host "  Adminer:     http://localhost:8080" -ForegroundColor Gray
    Write-Host ""
    Write-Host "  MinIO Credentials:" -ForegroundColor Yellow
    Write-Host "    Username: admin" -ForegroundColor Gray
    Write-Host "    Password: StrongPassword123" -ForegroundColor Gray
    Write-Host "=========================================" -ForegroundColor Cyan
}

# Show all commands
function help-aionex {
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "   AIONEX DOCKER COMMANDS" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    Write-Host "  start-aionex    - Start all services" -ForegroundColor Gray
    Write-Host "  stop-aionex     - Stop all services" -ForegroundColor Gray
    Write-Host "  restart-aionex  - Restart all services" -ForegroundColor Gray
    Write-Host "  rebuild-aionex  - Rebuild and start" -ForegroundColor Gray
    Write-Host "  logs-aionex     - View logs" -ForegroundColor Gray
    Write-Host "  status-aionex   - Check status" -ForegroundColor Gray
    Write-Host "  clean-aionex    - Clean everything" -ForegroundColor Gray
    Write-Host "  urls-aionex     - Show URLs" -ForegroundColor Gray
    Write-Host "=========================================" -ForegroundColor Cyan
}

Write-Host "✅ AIONEX Docker commands loaded!" -ForegroundColor Green
Write-Host "Run help-aionex to see available commands" -ForegroundColor Yellow
