# Redis Management Commands for AIONEX

param(
    [string]$Action = "status"
)

$ContainerName = "aionex-redis"

function Show-Status {
    Write-Host "`n=========================================" -ForegroundColor Cyan
    Write-Host "   REDIS STATUS" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    $status = docker inspect -f '{{.State.Status}}' $ContainerName 2>$null
    if ($status -eq "running") {
        Write-Host "✅ Container: Running" -ForegroundColor Green
        Write-Host "✅ Health: $(docker inspect -f '{{.State.Health.Status}}' $ContainerName)" -ForegroundColor Green
        
        Write-Host "`n📊 Redis Info:" -ForegroundColor Yellow
        docker exec $ContainerName redis-cli INFO server | Select-String "redis_version|uptime_in_days"
        
        Write-Host "`n📊 Memory Info:" -ForegroundColor Yellow
        docker exec $ContainerName redis-cli INFO memory | Select-String "used_memory_human|maxmemory_human"
        
        Write-Host "`n📊 Stats:" -ForegroundColor Yellow
        docker exec $ContainerName redis-cli INFO stats | Select-String "total_connections_received|total_commands_processed"
    } else {
        Write-Host "❌ Container is not running" -ForegroundColor Red
    }
}

function Show-Logs { docker logs -f $ContainerName }
function Connect { docker exec -it $ContainerName redis-cli }
function Monitor { docker exec -it $ContainerName redis-cli MONITOR }

function Flush {
    Write-Host "⚠️  WARNING: This will flush all Redis data!" -ForegroundColor Red
    $confirm = Read-Host "Are you sure? (yes/no)"
    if ($confirm -eq "yes") {
        docker exec $ContainerName redis-cli FLUSHALL
        Write-Host "✅ Redis data flushed" -ForegroundColor Green
    } else {
        Write-Host "Operation cancelled" -ForegroundColor Yellow
    }
}

switch ($Action) {
    "status" { Show-Status }
    "logs" { Show-Logs }
    "connect" { Connect }
    "monitor" { Monitor }
    "flush" { Flush }
    default {
        Write-Host "Usage: .\manage-redis.ps1 [status|logs|connect|monitor|flush]" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  status   - Show Redis status"
        Write-Host "  logs     - View Redis logs"
        Write-Host "  connect  - Connect to Redis with redis-cli"
        Write-Host "  monitor  - Monitor Redis commands in real-time"
        Write-Host "  flush    - Flush all Redis data (WARNING: destructive)"
    }
}
