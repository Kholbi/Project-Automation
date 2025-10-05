@echo off
:: ====== Elevate Privilege (Run as Admin) ======
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting admin privileges...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

:: ====== Folder Target ======
set "DOWNLOADS=%USERPROFILE%\Downloads"
set "DAYS=7"

echo.
echo 🔥 Cleaning files in "%DOWNLOADS%" older than %DAYS% days...
echo =======================================================

:: ====== Clean Old Files ======
forfiles /p "%DOWNLOADS%" /s /m *.* /d -%DAYS% /c "cmd /c del /q @path"

:: ====== Clean Empty Folders (optional) ======
for /f "delims=" %%i in ('dir "%DOWNLOADS%" /ad /b /s ^| sort /R') do rd "%%i" 2>nul

echo.
echo ✅ Cleanup complete. Files older than %DAYS% days have been removed.
pause
