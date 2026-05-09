@echo off
title Hospital Archive System
color 0B
mode con: cols=80 lines=25

echo ==========================================
echo     Hospital Archive System
echo ==========================================
echo.

:: Check Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [!] Node.js not found!
    echo [*] Please run 'install-nodejs.bat' first
    echo.
    pause
    exit /b 1
)

:: Check if installed
if not exist "node_modules" (
    echo [!] System not installed yet!
    echo [*] Running first-time setup...
    echo [*] This will take 5-10 minutes. Please wait...
    echo.
    
    call npm install
    
    if errorlevel 1 (
        echo [!] Installation failed!
        echo [*] Trying alternative method...
        call npm install --legacy-peer-deps
    )
    
    echo.
    echo [+] Installation complete!
    echo.
)

:: Start the system
echo [*] Starting Hospital Archive System...
echo [*] Please wait 5-10 seconds...
echo.
echo ==========================================
echo  Opening in your browser...
echo  URL: http://localhost:5173
echo ==========================================
echo.

:: Open browser first
start http://localhost:5173

:: Start the server
npm run dev

echo.
echo [*] System closed.
pause
