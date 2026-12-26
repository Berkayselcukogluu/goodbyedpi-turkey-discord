@ECHO OFF
echo To remove the GoodbyeDPI service and WinDivert driver:
echo You must run this batch file as Administrator.
echo Right-Click -^> Run as administrator.
echo If you are running as Administrator, press any key to continue.
pause
sc stop "GoodbyeDPI"
sc delete "GoodbyeDPI"
sc stop "WinDivert"
sc delete "WinDivert"
sc stop "WinDivert14"
sc delete "WinDivert14"
