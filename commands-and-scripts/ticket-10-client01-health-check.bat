@echo off
setlocal

echo === Workstation & Domain Context ===
hostname
whoami
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"Domain"

echo.
echo === Network & DC01 Reachability ===
ipconfig | findstr /i "IPv4 Subnet Mask Default Gateway DNS"
ping -n 2 dc01.corp.local

echo.
echo === Key Service Status ===
sc query wuauserv | findstr /C:"SERVICE_NAME" /C:"STATE"
sc query bits | findstr /C:"SERVICE_NAME" /C:"STATE"
sc query LanmanWorkstation | findstr /C:"SERVICE_NAME" /C:"STATE"

endlocal