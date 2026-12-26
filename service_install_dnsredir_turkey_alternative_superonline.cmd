@ECHO OFF
PUSHD "%~dp0"
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

echo To install the DPI bypass service ^(Alternative Method 1^):
echo You must run this batch file as Administrator.
echo Right-Click -^> Run as administrator.
echo If you are running as Administrator, press any key to continue.
echo Remember to configure a custom DNS in Windows network settings after this finishes.
echo Restart your computer after changing your DNS settings.
pause
sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc create "GoodbyeDPI" binPath= "\"%CD%\%_arch%\goodbyedpi.exe\" --set-ttl 3" start= "auto"
sc description "GoodbyeDPI" "Bypasses DPI for Turkey (Alternative Method 1)"
sc start "GoodbyeDPI"

POPD
