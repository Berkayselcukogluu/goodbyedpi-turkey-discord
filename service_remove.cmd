@ECHO OFF
chcp 65001 >nul

net session >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Please run this script as Administrator ^(Right-Click -^> Run as administrator^).
    echo.
    pause
    exit /b 1
)

echo ============================================================
echo GoodbyeDPI - Service and WinDivert Driver Removal
echo ============================================================
echo Press any key to stop and remove the GoodbyeDPI service...
pause >nul

echo.
echo Stopping running processes and services...
taskkill /F /IM goodbyedpi.exe >nul 2>&1
sc stop "GoodbyeDPI" >nul 2>&1
timeout /t 1 /nobreak >nul
sc delete "GoodbyeDPI"
sc stop "WinDivert" >nul 2>&1
sc delete "WinDivert" >nul 2>&1
sc stop "WinDivert14" >nul 2>&1
sc delete "WinDivert14" >nul 2>&1

echo.
echo Removal complete.
echo.
pause
