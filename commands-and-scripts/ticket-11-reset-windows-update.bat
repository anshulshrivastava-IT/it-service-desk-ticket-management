@echo off
setlocal

echo === Ticket 11: Restarting BITS and Windows Update Services ===
net stop wuauserv
net stop bits
net start bits
net start wuauserv

echo.
echo === Querying wuauserv State ===
sc query wuauserv

echo.
echo === Triggering Windows Update Scan ===
UsoClient StartScan
echo Scan triggered. Open Settings ^> Windows Update to check progress.
endlocal