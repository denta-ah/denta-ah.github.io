@echo off
cd /d "%~dp0"
title Local Server for Test
color 0a
echo ----------------------------------------
echo   Menjalankan server lokal
echo ----------------------------------------
echo.

REM Pastikan Python sudah terinstal
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python tidak ditemukan di komputer ini.
    echo Silakan install Python dari https://www.python.org/downloads/
    pause
    exit /b
)

REM Jalankan server di port 8000
echo ✅ Menjalankan server lokal di port 8000...
start "" http://localhost:8000
python -m http.server 8000

pause
