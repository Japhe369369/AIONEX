# PostgreSQL Management Script for AIONEX

param(
    [string]$Action = "status"
)

$ContainerName = "aionex-postgres"
$Database = "aionex"
$User = "postgres"

function Show-Status {
    Write-Host "`n=========================================" -ForegroundColor Cyan
    Write-Host "   POSTGRESQL STATUS" -ForegroundColor Cyan
    Write-Host "=========================================" -ForegroundColor Cyan
    
    # Check if container is running
    $status = docker inspect -f '{{.State.Status}}' $ContainerName 2>$null
    if ($status -eq "running") {
        Write-Host "✅ Container: Running" -ForegroundColor Green
        Write-Host "✅ Health: $(docker inspect -f '{{.State.Health.Status}}' $ContainerName)" -ForegroundColor Green
        
        # Get connection info
        Write-Host "`n📊 Connection Info:" -ForegroundColor Yellow
        Write-Host "  Host: localhost"
        Write-Host "  Port: 5432"
        Write-Host "  Database: $Database"
        Write-Host "  User: $User"
        
        # Get database size - handle output properly
        try {
            $sizeOutput = docker exec $ContainerName psql -U $User -d $Database -t -c "SELECT pg_database_size('$Database');" 2>$null
            $sizeOutput = $sizeOutput.Trim()
            if ($sizeOutput -match '^\d+$') {
                $sizeMB = [math]::Round([int]$sizeOutput / 1024 / 1024, 2)
                Write-Host "`n📦 Database Size: $sizeMB MB"
            } else {
                Write-Host "`n📦 Database Size: (unable to determine)"
            }
        } catch {
            Write-Host "`n📦 Database Size: (unable to determine)"
        }
        
        # Get table count - handle output properly
        try {
            $tablesOutput = docker exec $ContainerName psql -U $User -d $Database -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'aionex';" 2>$null
            $tablesOutput = $tablesOutput.Trim()
            if ($tablesOutput -match '^\d+$') {
                Write-Host "📋 Tables: $tablesOutput"
            } else {
                Write-Host "📋 Tables: (unable to determine)"
            }
        } catch {
            Write-Host "📋 Tables: (unable to determine)"
        }
    } else {
        Write-Host "❌ Container is not running" -ForegroundColor Red
    }
}

function Show-Logs {
    docker logs -f $ContainerName
}

function Connect {
    docker exec -it $ContainerName psql -U $User -d $Database
}

function Backup {
    $backupFile = "backup_$(Get-Date -Format 'yyyyMMdd_HHmmss').sql"
    Write-Host "Creating backup: $backupFile" -ForegroundColor Yellow
    docker exec $ContainerName pg_dump -U $User -d $Database > $backupFile
    Write-Host "✅ Backup created: $backupFile" -ForegroundColor Green
}

function Restore {
    param([string]$BackupFile)
    if (-not (Test-Path $BackupFile)) {
        Write-Host "❌ Backup file not found: $BackupFile" -ForegroundColor Red
        return
    }
    Write-Host "Restoring from: $BackupFile" -ForegroundColor Yellow
    Get-Content $BackupFile | docker exec -i $ContainerName psql -U $User -d $Database
    Write-Host "✅ Restore complete" -ForegroundColor Green
}

function Reset {
    Write-Host "⚠️  WARNING: This will drop and recreate the database!" -ForegroundColor Red
    $confirm = Read-Host "Are you sure? (yes/no)"
    if ($confirm -eq "yes") {
        Write-Host "Resetting database..." -ForegroundColor Yellow
        docker exec $ContainerName psql -U $User -d postgres -c "DROP DATABASE IF EXISTS $Database;"
        docker exec $ContainerName psql -U $User -d postgres -c "CREATE DATABASE $Database;"
        Write-Host "✅ Database reset complete" -ForegroundColor Green
    } else {
        Write-Host "Operation cancelled" -ForegroundColor Yellow
    }
}

switch ($Action) {
    "status" { Show-Status }
    "logs" { Show-Logs }
    "connect" { Connect }
    "backup" { Backup }
    "restore" { Restore -BackupFile $args[0] }
    "reset" { Reset }
    default {
        Write-Host "Usage: .\manage-postgres.ps1 [status|logs|connect|backup|restore <file>|reset]" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  status   - Show PostgreSQL status"
        Write-Host "  logs     - View PostgreSQL logs"
        Write-Host "  connect  - Connect to PostgreSQL with psql"
        Write-Host "  backup   - Create a database backup"
        Write-Host "  restore  - Restore from backup file"
        Write-Host "  reset    - Reset the database (WARNING: destructive)"
    }
}
