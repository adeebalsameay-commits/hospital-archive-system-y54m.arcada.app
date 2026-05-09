@echo off
title Hospital Archive System
color 0B

echo ==========================================
echo    Hospital Archive System
echo ==========================================
echo.

:: Quick start - assumes already installed
if exist "node_modules" (
    echo [*] Starting the system...
    echo [*] Please wait a few seconds...
    echo.
    
    :: Start Desktop version
    npm run electron:dev
    
    if errorlevel 1 (
        echo.
        echo [!] Desktop version failed. Starting Web version...
        start http://localhost:5173
        npm run dev
    )
) else (
    echo [!] System not installed yet!
    echo [*] Please run 'install-and-run.bat' first
    echo.
    pause
)
