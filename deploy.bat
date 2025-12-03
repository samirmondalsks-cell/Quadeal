@echo off
REM Quadeal Platform - Quick Deployment Script
REM This script checks for Docker and deploys the application

setlocal enabledelayedexpansion

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║       Quadeal Platform - Docker Deployment Startup            ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not installed!
    echo.
    echo Please install Docker Desktop from: https://www.docker.com/products/docker-desktop
    echo.
    pause
    exit /b 1
)

echo ✅ Docker detected
echo.

REM Check if Docker daemon is running
docker ps >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker daemon is not running!
    echo.
    echo Please start Docker Desktop first.
    echo.
    pause
    exit /b 1
)

echo ✅ Docker daemon is running
echo.

REM Navigate to project root
cd /d %~dp0

echo 📦 Building and starting services...
echo.

REM Pull latest images
docker-compose pull

REM Build images
docker-compose build

REM Start services
docker-compose up -d

echo.
echo ⏳ Waiting for services to start...
timeout /t 5 /nobreak

echo.
echo 📊 Service Status:
docker-compose ps

echo.
echo ✅ Deployment Complete!
echo.
echo 🌐 Access your application:
echo.
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:5000/api
echo    Admin Panel: http://localhost:3000/admin/login
echo.
echo 🔐 Admin Credentials:
echo    Username: skspoka1
echo    Password: skspokaadmin
echo.
echo 📋 Useful Commands:
echo.
echo    View logs:        docker-compose logs -f backend
echo    Stop services:    docker-compose down
echo    Stop & remove:    docker-compose down -v
echo.
echo 💡 First Time?
echo    1. Create an account at http://localhost:3000
echo    2. Login with: skspoka1 / skspokaadmin
echo    3. Access admin panel at http://localhost:3000/admin
echo.
pause
