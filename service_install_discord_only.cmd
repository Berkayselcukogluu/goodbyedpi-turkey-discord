@ECHO OFF
chcp 65001 >nul
PUSHD "%~dp0"

net session >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Please run this script as Administrator ^(Right-Click -^> Run as administrator^).
    echo.
    pause
    POPD
    exit /b 1
)

set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

IF NOT EXIST "%CD%\discord_blacklist.txt" (
    echo [ERROR] "%CD%\discord_blacklist.txt" was not found!
    pause
    POPD
    exit /b 1
)

IF NOT EXIST "%CD%\%_arch%\goodbyedpi.exe" (
    echo [ERROR] "%CD%\%_arch%\goodbyedpi.exe" was not found!
    pause
    POPD
    exit /b 1
)

echo ============================================================
echo GoodbyeDPI - Discord-Only Optimized Windows Service Installer
echo ============================================================
echo Install Directory : %CD%
echo Executable        : %CD%\%_arch%\goodbyedpi.exe
echo Blacklist         : %CD%\discord_blacklist.txt
echo DNS               : Google DNS ^(8.8.8.8:53 / Windows DoH compatible^)
echo.
echo [NOTE] Do not move or delete this folder after installing the service.
echo Press any key to continue...
pause >nul

echo.
echo [1/5] Stopping any running goodbyedpi process and removing previous service...
taskkill /F /IM goodbyedpi.exe >nul 2>&1
sc stop "GoodbyeDPI" >nul 2>&1
timeout /t 1 /nobreak >nul
sc delete "GoodbyeDPI" >nul 2>&1
timeout /t 1 /nobreak >nul

echo [2/5] Creating GoodbyeDPI service ^(auto-start with BFE/Tcpip dependency^)...
sc create "GoodbyeDPI" binPath= "\"%CD%\%_arch%\goodbyedpi.exe\" -5 --blacklist \"%CD%\discord_blacklist.txt\" --dns-addr 8.8.8.8 --dns-port 53 --dnsv6-addr 2001:4860:4860::8888 --dnsv6-port 53" start= auto depend= BFE/Tcpip
IF %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to create the GoodbyeDPI service!
    pause
    POPD
    exit /b 1
)

echo [3/5] Configuring service description and crash recovery ^(auto-restart^)...
sc description "GoodbyeDPI" "Optimized Discord-only GoodbyeDPI service (-5 + blacklist + Google DNS)" >nul
sc failure "GoodbyeDPI" reset= 86400 actions= restart/5000/restart/10000/restart/30000 >nul

echo [4/5] Starting GoodbyeDPI service...
sc start "GoodbyeDPI"
IF %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to start the service! Check Windows Defender quarantine or exclusions.
    pause
    POPD
    exit /b 1
)

echo.
echo [5/5] Verifying service status...
timeout /t 2 /nobreak >nul
sc query "GoodbyeDPI"
echo.
echo Installation complete! GoodbyeDPI will start automatically in the background on Windows boot.
echo To uninstall, run service_remove.cmd as Administrator.
echo.
pause
POPD
