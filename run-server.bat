@echo off
REM Quadeal Store - Simple HTTP Server Launcher
REM This starts a basic HTTP server to serve the index.html file

title Quadeal Store - Live Demo Server
color 0A

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║                                                                ║
echo ║          QUADEAL STORE - LIVE DEMO SERVER                     ║
echo ║                                                                ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Python detected - Starting server with Python...
    echo.
    echo 🚀 Server Starting...
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo.
    cd /d "%~dp0"
    python -m http.server 8000
    goto end
)

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✓ Node.js detected - Starting server with Node.js...
    echo.
    echo 🚀 Server Starting...
    echo.
    echo ═══════════════════════════════════════════════════════════════
    echo.
    
    REM Create a simple Node.js server
    cd /d "%~dp0"
    node -e "const http = require('http'); const fs = require('fs'); const path = require('path'); http.createServer((req, res) => { let file = req.url === '/' ? '/index.html' : req.url; file = path.join(__dirname, file); fs.readFile(file, (err, data) => { if (err) { res.writeHead(404); res.end('Not Found'); } else { const ext = path.extname(file); let type = 'text/html'; if (ext === '.css') type = 'text/css'; else if (ext === '.js') type = 'application/javascript'; res.writeHead(200, {'Content-Type': type}); res.end(data); } }); }).listen(8000, () => console.log('✓ Server running at http://localhost:8000')); process.stdin.on('data', () => {});"
    goto end
)

echo ✗ Neither Python nor Node.js found!
echo.
echo Please install one of these to run the server:
echo.
echo Python: https://www.python.org/downloads/
echo Node.js: https://nodejs.org/
echo.
pause
goto end

:end
echo.
pause
