# =============================================
# AIONEX Database Backup Script
# =============================================

param(
    [string] = ".\database\backups",
    [int] = 7,
    [string]aionex_db = "aionex_db",
    [string]aionex_user = "aionex_user",
    [string]localhost = "localhost",
    [string]5432 = "5432"
)

# =============================================
# CONFIGURATION
# =============================================

 = Get-Date -Format "yyyyMMdd_HHmmss"
 = Join-Path  "aionex_db_.sql"
 = ".gz"
 = Join-Path  "backup.log"

# Ensure backup directory exists
if (-not (Test-Path )) {
    New-Item -ItemType Directory -Path  -Force | Out-Null
}

# =============================================
# FUNCTIONS
# =============================================

function Write-Log {
    param([string])
     = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
     = "[] "
    Write-Host 
    Add-Content -Path  -Value 
}

# =============================================
# BACKUP
# =============================================

Write-Log "========================================="
Write-Log "AIONEX Database Backup Started"
Write-Log "========================================="

# Set password
 = "ChangeThisPassword!"

# Create backup
Write-Log "📦 Creating backup: "
pg_dump -U aionex_user -h localhost -p 5432 -F p -b -v -f  aionex_db

if (1 -eq 0) {
    # Compress backup
    Write-Log "📦 Compressing backup..."
    gzip -f 
    
    if (Test-Path ) {
         = (Get-Item ).Length / 1MB
        Write-Log "✅ Backup completed:  (0 MB)"
    } else {
        Write-Log "✅ Backup completed: "
    }
} else {
    Write-Log "❌ Backup failed!"
     = 
    exit 1
}

# Clean up old backups
Write-Log ""
Write-Log "🧹 Cleaning up backups older than  days..."
 = Get-ChildItem -Path  -Filter "aionex_db_*.sql.gz" | Where-Object { .LastWriteTime -lt (Get-Date).AddDays(-) }

foreach (src/config/database.config.ts in ) {
    Remove-Item src/config/database.config.ts.FullName -Force
    Write-Log "   Removed: "
}

# Show backup list
Write-Log ""
Write-Log "📋 Current backups:"
 = Get-ChildItem -Path  -Filter "aionex_db_*.sql.gz" | Sort-Object LastWriteTime -Descending
foreach ( in ) {
     = [math]::Round(.Length / 1MB, 2)
    Write-Log "    ( MB) - "
}

# Clear password
 = 

Write-Log ""
Write-Log "========================================="
Write-Log "✅ Backup Complete!"
Write-Log "========================================="
