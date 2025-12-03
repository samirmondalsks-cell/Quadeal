#!/usr/bin/env pwsh
# Quadeal Platform - Automated Setup & Deployment
# This script installs dependencies and starts the application

$ErrorActionPreference = "Continue"
$WarningPreference = "SilentlyContinue"

# Colors
$headerColor = "Cyan"
$successColor = "Green"
$errorColor = "Red"
$infoColor = "Yellow"

function Write-Header {
    Write-Host "`n╔════════════════════════════════════════════════════════════════╗" -ForegroundColor $headerColor
    Write-Host "║  QUADEAL PLATFORM - AUTOMATED DEPLOYMENT SETUP                  ║" -ForegroundColor $headerColor
    Write-Host "╚════════════════════════════════════════════════════════════════╝`n" -ForegroundColor $headerColor
}

function Write-Section {
    param([string]$Text)
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor $headerColor
    Write-Host "📋 $Text" -ForegroundColor $infoColor
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━`n" -ForegroundColor $headerColor
}

Write-Header

# Check for Docker
Write-Section "Checking System Requirements"

$dockerInstalled = $null -ne (Get-Command docker -ErrorAction SilentlyContinue)
$nodeInstalled = $null -ne (Get-Command node -ErrorAction SilentlyContinue)
$npmInstalled = $null -ne (Get-Command npm -ErrorAction SilentlyContinue)

if ($dockerInstalled) {
    Write-Host "✅ Docker found" -ForegroundColor $successColor
    $useDocker = $true
} else {
    Write-Host "❌ Docker not found (can use local Node.js instead)" -ForegroundColor $infoColor
    $useDocker = $false
}

if ($nodeInstalled) {
    $nodeVersion = & node --version
    Write-Host "✅ Node.js found: $nodeVersion" -ForegroundColor $successColor
} else {
    Write-Host "⚠️  Node.js not found" -ForegroundColor $errorColor
}

if ($npmInstalled) {
    $npmVersion = & npm --version
    Write-Host "✅ npm found: $npmVersion" -ForegroundColor $successColor
} else {
    Write-Host "⚠️  npm not found" -ForegroundColor $errorColor
}

# Option 1: Docker Deployment
if ($dockerInstalled) {
    Write-Section "Starting Docker Deployment"
    
    Write-Host "Starting services with Docker Compose..." -ForegroundColor $infoColor
    Set-Location "c:\Users\USER\Downloads\site"
    
    try {
        Write-Host "`n🐳 Building and starting Docker services..." -ForegroundColor $infoColor
        & docker-compose up -d
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "`n✅ Docker services started successfully!" -ForegroundColor $successColor
            
            Write-Host "`n⏳ Waiting for services to initialize (30 seconds)..." -ForegroundColor $infoColor
            Start-Sleep -Seconds 30
            
            Write-Host "`n📊 Service Status:" -ForegroundColor $infoColor
            & docker-compose ps
            
            Write-Host "`n✅ DEPLOYMENT COMPLETE!" -ForegroundColor $successColor
            Write-Host "`n🌐 Access your application:" -ForegroundColor $headerColor
            Write-Host "   Frontend:    http://localhost:3000" -ForegroundColor $successColor
            Write-Host "   Admin Panel: http://localhost:3000/admin/login" -ForegroundColor $successColor
            Write-Host "   Backend API: http://localhost:5000/api" -ForegroundColor $successColor
            
            Write-Host "`n🔐 Admin Credentials:" -ForegroundColor $headerColor
            Write-Host "   Username: skspoka1" -ForegroundColor $successColor
            Write-Host "   Password: skspokaadmin" -ForegroundColor $successColor
            
            Write-Host "`n📝 Useful Commands:" -ForegroundColor $headerColor
            Write-Host "   View logs:  docker-compose logs -f backend" -ForegroundColor $infoColor
            Write-Host "   Stop:       docker-compose down" -ForegroundColor $infoColor
            Write-Host "   Restart:    docker-compose restart" -ForegroundColor $infoColor
        }
    }
    catch {
        Write-Host "❌ Docker deployment failed: $_" -ForegroundColor $errorColor
    }
}
# Option 2: Local Node.js Deployment
elseif ($nodeInstalled -and $npmInstalled) {
    Write-Section "Starting Local Node.js Deployment"
    
    Set-Location "c:\Users\USER\Downloads\site"
    
    # Backend setup
    Write-Host "📦 Installing backend dependencies..." -ForegroundColor $infoColor
    Set-Location backend
    
    if (-not (Test-Path "node_modules")) {
        & npm install 2>&1 | Select-Object -Last 5
    } else {
        Write-Host "✅ Backend dependencies already installed" -ForegroundColor $successColor
    }
    
    # Frontend setup
    Write-Host "`n📦 Installing frontend dependencies..." -ForegroundColor $infoColor
    Set-Location "..\frontend"
    
    if (-not (Test-Path "node_modules")) {
        & npm install 2>&1 | Select-Object -Last 5
    } else {
        Write-Host "✅ Frontend dependencies already installed" -ForegroundColor $successColor
    }
    
    # Start services
    Write-Host "`n🚀 Starting services..." -ForegroundColor $infoColor
    Set-Location ".."
    
    Write-Host "`n📋 Services to start:" -ForegroundColor $headerColor
    Write-Host "   1. Backend (Express) - Port 5000" -ForegroundColor $infoColor
    Write-Host "   2. Frontend (Next.js) - Port 3000" -ForegroundColor $infoColor
    
    Write-Host "`n⚠️  Note: You need to start services in separate terminal windows" -ForegroundColor $errorColor
    Write-Host "`nOpen 2 terminal windows and run:" -ForegroundColor $infoColor
    Write-Host "`n   Terminal 1 (Backend):" -ForegroundColor $headerColor
    Write-Host "   cd c:\Users\USER\Downloads\site\backend" -ForegroundColor $successColor
    Write-Host "   npm start" -ForegroundColor $successColor
    
    Write-Host "`n   Terminal 2 (Frontend):" -ForegroundColor $headerColor
    Write-Host "   cd c:\Users\USER\Downloads\site\frontend" -ForegroundColor $successColor
    Write-Host "   npm run dev" -ForegroundColor $successColor
    
    Write-Host "`nThen access:" -ForegroundColor $infoColor
    Write-Host "   Frontend:    http://localhost:3000" -ForegroundColor $successColor
    Write-Host "   Backend API: http://localhost:5000/api" -ForegroundColor $successColor
}
else {
    Write-Section "⚠️  Installation Required"
    
    Write-Host "Neither Docker nor Node.js+npm were found.`n" -ForegroundColor $errorColor
    Write-Host "Please choose one installation method:`n" -ForegroundColor $infoColor
    
    Write-Host "Option 1: Install Docker (Recommended)" -ForegroundColor $headerColor
    Write-Host "  Download: https://www.docker.com/products/docker-desktop" -ForegroundColor $successColor
    Write-Host "  Then run this script again`n" -ForegroundColor $infoColor
    
    Write-Host "Option 2: Install Node.js" -ForegroundColor $headerColor
    Write-Host "  Download: https://nodejs.org/ (v18 or higher)" -ForegroundColor $successColor
    Write-Host "  Then run this script again`n" -ForegroundColor $infoColor
}

Write-Host "`n" -ForegroundColor $headerColor
Read-Host "Press Enter to continue"
