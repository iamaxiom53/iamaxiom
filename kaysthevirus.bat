@echo off
title Image Flood Simulation (Safe)
setlocal

:: Path to your image
set "image=kays.jpg"

:: Number of windows to open
set "count=5000"

:: Check if file exists
if not exist "%image%" (
    echo ERROR: "%image%" not found in %cd%
    pause
    exit /b
)

echo Opening %count% windows of "%image%"...
echo Press CTRL+C to stop.
echo.

for /l %%i in (1,1,%count%) do (
    start "" "%image%"
    :: Very short delay to make it look fast but avoid instant overload
    timeout /t 0 >nul
)
