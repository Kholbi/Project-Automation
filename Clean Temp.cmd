@echo off
title Temp Folder Cleaner
:: ===========================================
:: Elevate to Admin
:: ===========================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

:: ===========================================
:: Paths to clean
:: ===========================================
set "TEMPFOLDERS=%TEMP%;%TMP%;C:\Windows\Temp;C:\Windows\Prefetch"

echo.
echo 🔥 Cleaning temporary folders...
echo ===========================================

for %%A in (%TEMPFOLDERS%) do (
    if exist "%%~A" (
        echo 🧹 Cleaning: %%~A
        del /f /s /q "%%~A\*.*" >nul 2>&1
        for /f "delims=" %%i in ('dir "%%~A" /ad /b /s ^| sort /R') do rd "%%i" 2>nul
    )
)

echo.
echo ✅ Temp folders cleaned successfully.
pause
