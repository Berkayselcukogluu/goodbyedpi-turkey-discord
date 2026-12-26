@ECHO OFF
PUSHD "%~dp0"
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

IF NOT EXIST "%~dp0discord_blacklist.txt" (
    echo [ERROR] discord_blacklist.txt was not found!
    pause
    POPD
    exit /b 1
)

PUSHD "%_arch%"
start "" goodbyedpi.exe -5 --blacklist "%~dp0discord_blacklist.txt" --dns-addr 8.8.8.8 --dns-port 53 --dnsv6-addr 2001:4860:4860::8888 --dnsv6-port 53
POPD
POPD
