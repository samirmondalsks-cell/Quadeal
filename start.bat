@echo off
REM ===========================================
REM  Quadeal Platform - Complete Startup Script
REM ===========================================

cls
echo.
echo ╔════════════════════════════════════════════════════════════════════╗
echo ║                                                                    ║
echo ║              QUADEAL ECOMMERCE PLATFORM - STARTUP WIZARD          ║
echo ║                                                                    ║
echo ╚════════════════════════════════════════════════════════════════════╝
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo ✅ Node.js detected
node --version

REM Check if npm is installed
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ ERROR: npm is not installed!
    pause
    exit /b 1
)

echo ✅ npm detected
npm --version
echo.

REM Offer startup options
echo Select startup option:
echo 1. Development Mode (Backend + Frontend)
echo 2. Production Build (Backend + Frontend)
echo 3. Backend Only
echo 4. Frontend Only
echo 5. Install Dependencies Only
echo 6. Exit
echo.

set /p choice="Enter your choice (1-6): "

if "%choice%"=="1" goto dev_mode
if "%choice%"=="2" goto prod_mode
if "%choice%"=="3" goto backend_only
if "%choice%"=="4" goto frontend_only
if "%choice%"=="5" goto install_deps
if "%choice%"=="6" goto end
goto invalid

:dev_mode
echo.
echo 📋 Starting Development Mode...
echo.
echo Installing backend dependencies...
cd backend
call npm install
if errorlevel 1 (
    echo ❌ Backend installation failed
    pause
    exit /b 1
)

echo.
echo ✅ Backend dependencies installed
echo.

REM Start backend in new window
start "Quadeal Backend" cmd /k npm start
echo ✅ Backend started in new window (Port 5000)
echo.

timeout /t 3 /nobreak

echo Installing frontend dependencies...
cd ..\frontend
call npm install
if errorlevel 1 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)

echo.
echo ✅ Frontend dependencies installed
echo.

REM Start frontend in new window
start "Quadeal Frontend" cmd /k npm run dev
echo ✅ Frontend started in new window (Port 3000)
echo.

echo.
echo ╔════════════════════════════════════════════════════════════════════╗
echo ║                    🚀 QUADEAL PLATFORM STARTED                     ║
echo ╠════════════════════════════════════════════════════════════════════╣
echo ║  Backend:  http://localhost:5000                                   ║
echo ║  Frontend: http://localhost:3000                                   ║
echo ║  Admin:    http://localhost:3000/admin                             ║
echo ║                                                                    ║
echo ║  Admin Credentials:                                               ║
echo ║  Username: skspoka1                                               ║
echo ║  Password: skspokaadmin                                            ║
echo ╚════════════════════════════════════════════════════════════════════╝
echo.

timeout /t 5
goto end

:prod_mode
echo.
echo 📦 Starting Production Build...
echo.

echo Building backend...
cd backend
call npm install --production
if errorlevel 1 (
    echo ❌ Backend installation failed
    pause
    exit /b 1
)

echo ✅ Backend ready
echo.

REM Start backend
start "Quadeal Backend" cmd /k npm start
echo ✅ Backend started in new window (Port 5000)

timeout /t 3 /nobreak

echo.
echo Building frontend...
cd ..\frontend
call npm install --production
if errorlevel 1 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)

echo Building Next.js...
call npm run build
if errorlevel 1 (
    echo ❌ Frontend build failed
    pause
    exit /b 1
)

echo ✅ Frontend build complete
echo.

REM Start frontend
start "Quadeal Frontend" cmd /k npm start
echo ✅ Frontend started in new window (Port 3000)

echo.
echo ╔════════════════════════════════════════════════════════════════════╗
echo ║                    🚀 QUADEAL PLATFORM STARTED                     ║
echo ╠════════════════════════════════════════════════════════════════════╣
echo ║  Frontend: http://localhost:3000  (Production Mode)               ║
echo ║  Admin:    http://localhost:3000/admin                             ║
echo ║  API:      http://localhost:5000/api                               ║
echo ║                                                                    ║
echo ║  Admin Credentials:                                               ║
echo ║  Username: skspoka1                                               ║
echo ║  Password: skspokaadmin                                            ║
echo ╚════════════════════════════════════════════════════════════════════╝
echo.

timeout /t 5
goto end

:backend_only
echo.
echo 🔧 Starting Backend Only...
echo.

cd backend
if not exist node_modules (
    echo Installing dependencies...
    call npm install
)

echo.
echo ╔════════════════════════════════════════════════════════════════════╗
echo ║                   QUADEAL BACKEND STARTING                         ║
echo ║                                                                    ║
echo ║  API will run on: http://localhost:5000                            ║
echo ║  Health check:    http://localhost:5000/api/health                 ║
echo ║                                                                    ║
echo ╚════════════════════════════════════════════════════════════════════╝
echo.

npm start
goto end

:frontend_only
echo.
echo 🎨 Starting Frontend Only...
echo.

cd frontend
if not exist node_modules (
    echo Installing dependencies...
    call npm install
)

echo.
echo ╔════════════════════════════════════════════════════════════════════╗
echo ║                  QUADEAL FRONTEND STARTING                         ║
echo ║                                                                    ║
echo ║  Frontend will run on: http://localhost:3000                       ║
echo ║  Admin panel:         http://localhost:3000/admin                  ║
echo ║                                                                    ║
echo ╚════════════════════════════════════════════════════════════════════╝
echo.

npm run dev
goto end

:install_deps
echo.
echo 📥 Installing Dependencies...
echo.

echo Installing backend dependencies...
cd backend
call npm install
if errorlevel 1 (
    echo ❌ Backend installation failed
    pause
    exit /b 1
)
echo ✅ Backend dependencies installed
echo.

echo Installing frontend dependencies...
cd ..\frontend
call npm install
if errorlevel 1 (
    echo ❌ Frontend installation failed
    pause
    exit /b 1
)
echo ✅ Frontend dependencies installed
echo.

echo.
echo ✅ All dependencies installed successfully!
echo Next time, run the startup script again to start the platform.
echo.

pause
goto end

:invalid
echo.
echo ❌ Invalid choice. Please try again.
echo.
timeout /t 2
goto dev_mode

:end
echo.
echo Goodbye! 👋
echo.
