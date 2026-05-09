@echo off
title Installing Node.js
color 0E

echo ==========================================
echo  Installing Node.js (Required)
echo ==========================================
echo.
echo [*] This will download and install Node.js
echo [*] Please wait...
echo.

:: Check if already installed
node --version >nul 2>&1
if not errorlevel 1 (
    echo [+] Node.js is already installed!
    node --version
    echo.
    pause
    exit /b 0
)

:: Download Node.js
echo [*] Downloading Node.js v20.11.1...
powershell -Command "Invoke-WebRequest -Uri 'https://nodejs.org/dist/v20.11.1/node-v20.11.1-x64.msi' -OutFile '%TEMP%\node-installer.msi' -UseBasicParsing"

if not exist "%TEMP%\node-installer.msi" (
    echo [!] Download failed. Trying alternative method...
    bitsadmin /transfer nodejs /download /priority normal https://nodejs.org/dist/v20.11.1/node-v20.11.1-x64.msi %TEMP%\node-installer.msi
)

echo [*] Installing Node.js... Please wait...
echo [*] This may take a few minutes...
start /wait msiexec /i "%TEMP%\node-installer.msi" /qn /norestart

:: Cleanup
del "%TEMP%\node-installer.msi" 2>nul

:: Verify installation
echo.
echo [*] Verifying installation...
call refreshenv.cmd >nul 2>&1

node --version >nul 2>&1
if errorlevel 1 (
    echo [!] Installation may have failed.
    echo [!] Please restart your computer and try again.
    echo.
    pause
    exit /b 1
) else (
    echo [+] Node.js installed successfully!
    node --version
    echo.
    echo [+] You can now run 'start-hospital.bat'
    echo.
    pause
)
