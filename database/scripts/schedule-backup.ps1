# =============================================
# AIONEX Scheduled Backup Setup
# =============================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   SCHEDULED BACKUP SETUP" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

 = "C:\projects\AIONEX\database\scripts\backup.ps1"
 = "AIONEX-Database-Backup"

# Create scheduled task
Write-Host "📦 Creating scheduled backup task..." -ForegroundColor Yellow

 = New-ScheduledTaskAction -Execute "PowerShell.exe" -Argument "-File """
 = New-ScheduledTaskTrigger -Daily -At 2am
 = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries

Register-ScheduledTask -TaskName  -Action  -Trigger  -Settings  -Description "Daily AIONEX database backup" -User Japhet BYIRINGIRO

if (1 -eq 0) {
    Write-Host "✅ Scheduled backup created!" -ForegroundColor Green
    Write-Host "   Task Name: " -ForegroundColor Gray
    Write-Host "   Time: Daily at 2 AM" -ForegroundColor Gray
    Write-Host "   Script: " -ForegroundColor Gray
} else {
    Write-Host "❌ Failed to create scheduled task!" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 To create manually:" -ForegroundColor Yellow
    Write-Host "   Run as Administrator: schtasks /create /tn  /tr "powershell -File " /sc daily /st 02:00" -ForegroundColor Gray
}

Write-Host ""
Write-Host "📋 To view the scheduled task:" -ForegroundColor Yellow
Write-Host "   schtasks /query /tn " -ForegroundColor Gray
