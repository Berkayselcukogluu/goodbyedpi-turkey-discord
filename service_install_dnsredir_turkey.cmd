@ECHO OFF
PUSHD "%~dp0"
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

echo To install the DPI/DNS bypass service for Turkey ^(Default Method^):
echo You must run this batch file as Administrator.
echo Right-Click -^> Run as administrator.
echo If you are running as Administrator, press any key to continue.
echo You do not need to change Windows DNS settings when using this method.
pause
sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc create "GoodbyeDPI" binPath= "\"%CD%\%_arch%\goodbyedpi.exe\" -5 --set-ttl 5 --dns-addr 77.88.8.8 --dns-port 1253 --dnsv6-addr 2a02:6b8::feed:0ff --dnsv6-port 1253" start= "auto"
sc description "GoodbyeDPI" "Bypasses DPI and DNS redirection for Turkey (Default Method)"
sc start "GoodbyeDPI"

POPD
