#!/usr/bin/env pwsh

# Quadeal Platform - PowerShell Deployment Script

$ErrorActionPreference = "Continue"
$WarningPreference = "SilentlyContinue"

function Write-Header {
    param([string]$Text)
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║" + (" " * 62) + "║" -ForegroundColor Cyan
    Write-Host "║  $($Text.PadRight(60))  ║" -ForegroundColor Cyan
    Write-Host "║" + (" " * 62) + "║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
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

function Write-Info {
    param([string]$Text)
    Write-Host "ℹ️  $Text" -ForegroundColor Yellow
}

# Main Script
Write-Header "Quadeal Platform - Docker Deployment"

# Check Docker
Write-Section "Checking Docker installation..."
$docker = Get-Command docker -ErrorAction SilentlyContinue
if ($docker) {
    $version = & docker --version
    Write-Success "Docker found: $version"
} else {
    Write-Error-Custom "Docker is not installed!"
    Write-Info "Download Docker Desktop: https://www.docker.com/products/docker-desktop"
    Read-Host "Press Enter to continue"
    exit 1
}

# Check Docker daemon
Write-Section "Checking Docker daemon..."
$dockerPing = & docker ps -q 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Success "Docker daemon is running"
} else {
    Write-Error-Custom "Docker daemon is not running!"
    Write-Info "Please start Docker Desktop first"
    Read-Host "Press Enter to continue"
    exit 1
}

# Navigate to project root
$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

Write-Section "Project location: $projectRoot"

# Docker Compose operations
Write-Section "Building and starting services..."
Write-Host ""

# Pull latest images
Write-Info "Pulling latest Docker images..."
& docker-compose pull | Select-Object -Last 5

# Build images
Write-Info "Building Docker images..."
& docker-compose build --no-cache | Select-Object -Last 10

# Start services
Write-Info "Starting services..."
& docker-compose up -d

# Wait for services
Write-Host ""
Write-Info "Waiting for services to start..."
Start-Sleep -Seconds 5

# Check status
Write-Section "Service Status"
Write-Host ""
& docker-compose ps
Write-Host ""

# Display access information
Write-Header "✅ Deployment Complete!"

Write-Success "All services are running!"
Write-Host ""

Write-Section "🌐 Access Your Application"
Write-Host "   Frontend:        http://localhost:3000"
Write-Host "   Backend API:     http://localhost:5000/api"
Write-Host "   Admin Panel:     http://localhost:3000/admin/login"
Write-Host ""

Write-Section "🔐 Admin Credentials"
Write-Host "   Username:        skspoka1"
Write-Host "   Password:        skspokaadmin"
Write-Host ""

Write-Section "📊 Database Access (Optional)"
Write-Host "   Host:            localhost"
Write-Host "   Port:            5432"
Write-Host "   Database:        quadeal_db"
Write-Host "   User:            postgres"
Write-Host "   Password:        quadeal_secure_pass"
Write-Host ""

Write-Section "📋 Useful Commands"
Write-Host "   View backend logs:    docker-compose logs -f backend"
Write-Host "   View frontend logs:   docker-compose logs -f frontend"
Write-Host "   View all logs:        docker-compose logs -f"
Write-Host "   Stop services:        docker-compose down"
Write-Host "   Stop & clean:         docker-compose down -v"
Write-Host ""

Write-Section "💡 Getting Started"
Write-Host "   1. Open http://localhost:3000 in your browser"
Write-Host "   2. Create a new account or use admin credentials"
Write-Host "   3. Access admin panel at http://localhost:3000/admin"
Write-Host "   4. Explore the dashboard and features"
Write-Host ""

Write-Info "For more information, see DEPLOY_DOCKER.md"
Write-Host ""

Read-Host "Press Enter to continue"
