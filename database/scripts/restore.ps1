# =============================================
# AIONEX Database Restore Script
# =============================================

param(
    [string],
    [string] = ".\database\backups",
    [string]aionex_db = "aionex_db",
    [string]aionex_user = "aionex_user",
    [string]localhost = "localhost",
    [string]5432 = "5432"
)

# =============================================
# FUNCTIONS
# =============================================

function Write-Log {
    param([string])
     = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[] "
}

# =============================================
# LIST BACKUPS
# =============================================

if (-not ) {
    Write-Log "📋 Available backups:"
     = Get-ChildItem -Path  -Filter "aionex_db_*.sql.gz" | Sort-Object LastWriteTime -Descending
     = 1
    foreach ( in ) {
         = [math]::Round(.Length / 1MB, 2)
        Write-Log "   .  ( MB) - "
        ++
    }
    Write-Log ""
     = Read-Host "Enter backup number or filename to restore"
    
    if ( -match "^\d+$") {
         = [int] - 1
        if ( -lt .Count) {
             = [].Name
        }
    } else {
         = 
    }
}

 = Join-Path  

if (-not (Test-Path )) {
    Write-Log "❌ Backup file not found: "
    exit 1
}

Write-Log ""
Write-Log "⚠️ WARNING: This will overwrite the current database!"
 = Read-Host "Are you sure? (yes/no)"

if ( -ne "yes") {
    Write-Log "❌ Restore cancelled."
    exit 0
}

# =============================================
# RESTORE
# =============================================

Write-Log ""
Write-Log "🔄 Restoring database from: "

 = "ChangeThisPassword!"

# Drop and recreate database
Write-Log "📦 Dropping existing database..."
psql -U aionex_user -h localhost -p 5432 -d postgres -c "DROP DATABASE IF EXISTS aionex_db;" 2>&1 | Out-Null

Write-Log "📦 Creating fresh database..."
psql -U aionex_user -h localhost -p 5432 -d postgres -c "CREATE DATABASE aionex_db;" 2>&1 | Out-Null

# Restore backup
Write-Log "📦 Restoring backup..."
if ( -match "\.gz$") {
    gunzip -c  | psql -U aionex_user -h localhost -p 5432 -d aionex_db
} else {
    psql -U aionex_user -h localhost -p 5432 -d aionex_db -f 
}

if (1 -eq 0) {
    Write-Log "✅ Database restored successfully!"
} else {
    Write-Log "❌ Restore failed!"
}

 = 
