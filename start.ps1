#!/usr/bin/env pwsh

# ===========================================
# Quadeal Platform - PowerShell Startup Script
# ===========================================

$ErrorActionPreference = "Stop"

function Write-Header {
    param([string]$Text)
    Write-Host "`n" -NoNewline
    Write-Host "╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║" + (" " * 66) + "║" -ForegroundColor Cyan
    Write-Host "║  $($Text.PadRight(64))  ║" -ForegroundColor Cyan
    Write-Host "║" + (" " * 66) + "║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
}

function Write-Section {
    param([string]$Text)
    Write-Host "📋 $Text" -ForegroundColor Blue
}

function Write-Success {
    param([string]$Text)
    Write-Host "✅ $Text" -ForegroundColor Green
}

function Write-Error-Custom {
    param([string]$Text)
    Write-Host "❌ $Text" -ForegroundColor Red
}

function Test-Software {
    param([string]$Software, [string]$Command)
    
    try {
        $version = & $Command 2>$null
        Write-Success "$Software detected: $version"
        return $true
    }
    catch {
        Write-Error-Custom "$Software not found. Please install it first."
        return $false
    }
}

function Start-DevMode {
    Write-Header "DEVELOPMENT MODE - Starting Both Services"
    
    Write-Section "Installing backend dependencies..."
    Push-Location backend
    npm install | Out-Null
    Write-Success "Backend dependencies installed"
    Pop-Location
    
    Write-Host ""
    Write-Section "Starting backend server (Port 5000)..."
    Start-Process PowerShell -ArgumentList "-NoExit", "-Command", "cd backend; npm start"
    Write-Success "Backend started in new window"
    
    Start-Sleep -Seconds 3
    
    Write-Host ""
    Write-Section "Installing frontend dependencies..."
    Push-Location frontend
    npm install | Out-Null
    Write-Success "Frontend dependencies installed"
    Pop-Location
    
    Write-Host ""
    Write-Section "Starting frontend server (Port 3000)..."
    Start-Process PowerShell -ArgumentList "-NoExit", "-Command", "cd frontend; npm run dev"
    Write-Success "Frontend started in new window"
    
    Show-Access-Info
}

function Start-ProdMode {
    Write-Header "PRODUCTION MODE - Building & Starting Services"
    
    Write-Section "Building backend..."
    Push-Location backend
    npm install --production | Out-Null
    Write-Success "Backend dependencies installed"
    Pop-Location
    
    Write-Host ""
    Write-Section "Starting backend server..."
    Start-Process PowerShell -ArgumentList "-NoExit", "-Command", "cd backend; npm start"
    Write-Success "Backend started in new window"
    
    Start-Sleep -Seconds 3
    
    Write-Host ""
    Write-Section "Building frontend..."
    Push-Location frontend
    npm install --production | Out-Null
    npm run build | Out-Null
    Write-Success "Frontend built successfully"
    Pop-Location
    
    Write-Host ""
    Write-Section "Starting frontend server..."
    Start-Process PowerShell -ArgumentList "-NoExit", "-Command", "cd frontend; npm start"
    Write-Success "Frontend started in new window"
    
    Show-Access-Info
}

function Start-BackendOnly {
    Write-Header "BACKEND ONLY - Starting API Server"
    
    Push-Location backend
    
    if (-not (Test-Path "node_modules")) {
        Write-Section "Installing dependencies..."
        npm install | Out-Null
    }
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║  QUADEAL BACKEND STARTING                                          ║" -ForegroundColor Green
    Write-Host "║  API: http://localhost:5000                                         ║" -ForegroundColor Green
    Write-Host "║  Health: http://localhost:5000/api/health                           ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    
    npm start
    
    Pop-Location
}

function Start-FrontendOnly {
    Write-Header "FRONTEND ONLY - Starting UI Server"
    
    Push-Location frontend
    
    if (-not (Test-Path "node_modules")) {
        Write-Section "Installing dependencies..."
        npm install | Out-Null
    }
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║  QUADEAL FRONTEND STARTING                                         ║" -ForegroundColor Green
    Write-Host "║  UI: http://localhost:3000                                          ║" -ForegroundColor Green
    Write-Host "║  Admin: http://localhost:3000/admin                                 ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    
    npm run dev
    
    Pop-Location
}

function Install-Dependencies {
    Write-Header "INSTALLING DEPENDENCIES"
    
    Write-Section "Installing backend dependencies..."
    Push-Location backend
    npm install | Out-Null
    Write-Success "Backend dependencies installed"
    Pop-Location
    
    Write-Host ""
    Write-Section "Installing frontend dependencies..."
    Push-Location frontend
    npm install | Out-Null
    Write-Success "Frontend dependencies installed"
    Pop-Location
    
    Write-Host ""
    Write-Success "All dependencies installed successfully!"
}

function Show-Access-Info {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║              🚀 QUADEAL PLATFORM STARTED                          ║" -ForegroundColor Green
    Write-Host "╠════════════════════════════════════════════════════════════════════╣" -ForegroundColor Green
    Write-Host "║  Frontend:  http://localhost:3000                                  ║" -ForegroundColor Green
    Write-Host "║  Admin:     http://localhost:3000/admin                            ║" -ForegroundColor Green
    Write-Host "║  API:       http://localhost:5000/api                              ║" -ForegroundColor Green
    Write-Host "║                                                                    ║" -ForegroundColor Green
    Write-Host "║  Admin Credentials:                                               ║" -ForegroundColor Green
    Write-Host "║  Username: skspoka1                                               ║" -ForegroundColor Green
    Write-Host "║  Password: skspokaadmin                                            ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
}

# Main Script
try {
    Clear-Host
    
    Write-Header "QUADEAL ECOMMERCE PLATFORM - STARTUP WIZARD"
    
    # Check prerequisites
    Write-Section "Checking prerequisites..."
    
    if (-not (Test-Software "Node.js" "node --version")) {
        exit 1
    }
    
    if (-not (Test-Software "npm" "npm --version")) {
        exit 1
    }
    
    Write-Host ""
    Write-Host "Select startup option:" -ForegroundColor Yellow
    Write-Host "  1. Development Mode (Backend + Frontend)" -ForegroundColor Cyan
    Write-Host "  2. Production Build (Backend + Frontend)" -ForegroundColor Cyan
    Write-Host "  3. Backend Only" -ForegroundColor Cyan
    Write-Host "  4. Frontend Only" -ForegroundColor Cyan
    Write-Host "  5. Install Dependencies Only" -ForegroundColor Cyan
    Write-Host "  6. Exit" -ForegroundColor Cyan
    Write-Host ""
    
    $choice = Read-Host "Enter your choice (1-6)"
    
    switch ($choice) {
        "1" { Start-DevMode }
        "2" { Start-ProdMode }
        "3" { Start-BackendOnly }
        "4" { Start-FrontendOnly }
        "5" { Install-Dependencies }
        "6" { Write-Host "Goodbye! 👋`n" }
        default {
            Write-Error-Custom "Invalid choice. Please run the script again."
        }
    }
}
catch {
    Write-Error-Custom "An error occurred: $_"
    exit 1
}
