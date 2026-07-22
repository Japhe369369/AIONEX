# Generate self-signed SSL certificate for development
New-Item -ItemType Directory -Force -Path "nginx\ssl" | Out-Null
Write-Host "🔐 Creating placeholder SSL certificate..." -ForegroundColor Yellow
@"
# Placeholder SSL Certificate
# For development only. Generate proper certificate with OpenSSL.
"@ | Out-File -FilePath "nginx\ssl\server.crt" -Encoding UTF8
@"
# Placeholder SSL Key
# For development only. Generate proper certificate with OpenSSL.
"@ | Out-File -FilePath "nginx\ssl\server.key" -Encoding UTF8
Write-Host "✅ Placeholder SSL files created" -ForegroundColor Green
