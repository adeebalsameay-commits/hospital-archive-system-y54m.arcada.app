@echo off
title Hospital Archive System - Installer
color 0A

echo ==========================================
echo  Hospital Archive System - Auto Installer
echo ==========================================
echo.

:: Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo [!] Node.js not found. Downloading and installing...
    echo.
    
    :: Download Node.js installer
    echo [*] Downloading Node.js...
    powershell -Command "Invoke-WebRequest -Uri 'https://nodejs.org/dist/v20.11.1/node-v20.11.1-x64.msi' -OutFile 'node-installer.msi'"
    
    echo [*] Installing Node.js... Please wait...
    start /wait msiexec /i node-installer.msi /qn /norestart
    
    :: Refresh environment variables
    call refreshenv.cmd 2>nul || set "PATH=%PATH%;C:\Program Files\nodejs\"
    
    del node-installer.msi
    echo [+] Node.js installed successfully!
    echo.
)

echo [*] Checking Node.js version:
node --version
echo.

:: Check if dependencies are installed
if not exist "node_modules" (
    echo [*] Installing system dependencies... This may take 5-10 minutes...
    echo [*] Please wait and don't close this window...
    echo.
    call npm install
    if errorlevel 1 (
        echo [!] Installation failed. Trying again with different settings...
        call npm install --legacy-peer-deps
    )
    echo.
    echo [+] Dependencies installed successfully!
    echo.
)

:: Start the application
echo [*] Starting Hospital Archive System...
echo [*] Please wait...
echo.
echo ==========================================
echo  The system will open in your browser
echo  Or use the Desktop app when ready
echo ==========================================
echo.

:: Try to start Electron first
echo [*] Trying to start Desktop Application...
start /min cmd /c "npm run electron:dev"

timeout /t 5 /nobreak >nul

:: If Electron fails, start web version
if errorlevel 1 (
    echo [*] Starting Web Version...
    start http://localhost:5173
    npm run dev
) else (
    echo [+] Desktop application is starting...
    echo [+] Check your taskbar for the application window
)

echo.
echo [*] Press any key to close this window...
pause >nul
