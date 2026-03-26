@echo off
title Sokoni Watch
color 1F

:: Figure out where this .bat file lives and cd into it
cd /d "%~dp0"

echo.
echo  ╔══════════════════════════════════════════════╗
echo  ║        SOKONI WATCH v2.0                     ║
echo  ║   Nairobi Hawker Intelligence System         ║
echo  ╚══════════════════════════════════════════════╝
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] Python not found!
    echo  Please run INSTALL_FIRST.bat first.
    pause
    exit /b 1
)

:: Check Flask
python -c "import flask" >nul 2>&1
if errorlevel 1 (
    echo  [!] Flask not found. Installing now...
    pip install flask --quiet
)

:: Make sure data folder exists
if not exist "data" mkdir data

echo  [*] Starting Sokoni Watch...
echo.
echo  ╔══════════════════════════════════════════════╗
echo  ║  SOKONI WATCH is LIVE!                       ║
echo  ║  Opening: http://localhost:5000              ║
echo  ║                                              ║
echo  ║  Admin:   admin / sokoni2024                 ║
echo  ║  Hawker:  mama_njeri / njeri2024             ║
echo  ║                                              ║
echo  ║  Close this window to STOP the app           ║
echo  ╚══════════════════════════════════ 

:: Wait 2 seconds then open browser
timeout /t 2 /nobreak >nul
start http://localhost:5000

:: Run the app (this window stays open while app runs)
python app.py

echo.
echo  [!] Sokoni Watch has stopped.
pause
