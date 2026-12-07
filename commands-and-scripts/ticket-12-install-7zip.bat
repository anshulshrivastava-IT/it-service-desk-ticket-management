@echo off
setlocal

set "INSTALLER_PATH=%USERPROFILE%\Downloads\7z-x64.exe"
set "INSTALLER_URL=https://www.7-zip.org/a/7z2409-x64.exe"
set "EXE_PATH=C:\Program Files\7-Zip\7z.exe"

echo === Ticket 12: Checking Existing 7-Zip Installation ===
if exist "%EXE_PATH%" (
    echo 7-Zip is already installed at "%EXE_PATH%".
    "%EXE_PATH%" | findstr /i "7-Zip"
    exit /b 0
)

echo === Resetting winget Sources ===
winget source reset --force

echo === Attempting winget Install ===
winget install --id 7zip.7zip --source winget -e --accept-package-agreements --accept-source-agreements
if exist "%EXE_PATH%" goto :verify

echo === winget Unavailable/Failed: Downloading Official 7-Zip Installer ===
if not exist "%INSTALLER_PATH%" (
    curl.exe -L -o "%INSTALLER_PATH%" "%INSTALLER_URL%"
)

if exist "%INSTALLER_PATH%" (
    echo Installing 7-Zip silently...
    "%INSTALLER_PATH%" /S
    timeout /t 5 /nobreak >nul
)

:verify
echo.
echo === Verifying 7-Zip Installation ===
if exist "%EXE_PATH%" (
    dir "C:\Program Files\7-Zip"
    "%EXE_PATH%" | findstr /i "7-Zip"
    echo SUCCESS: 7-Zip installed and verified.
) else (
    echo ERROR: 7-Zip installation could not be verified.
    exit /b 1
)

endlocal