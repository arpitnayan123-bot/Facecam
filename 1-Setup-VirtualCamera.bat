@echo off
title KageVision Virtual Camera Setup

:: Auto-elevate to Administrator if needed
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator permission to register the virtual camera...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo.
echo [1/2] Registering DirectShow Softcam virtual camera...
regsvr32 /s "%~dp0softcam.dll"
if %errorLevel% neq 0 (
    echo ERROR: Failed to register softcam.dll. Make sure all files are extracted from the zip first.
    pause
    exit /b 1
)

echo [2/2] Configuring Windows Firewall rules (private network)...
netsh advfirewall firewall delete rule name="KageVision (Video)" >nul 2>&1
netsh advfirewall firewall delete rule name="KageVision (Discovery)" >nul 2>&1
netsh advfirewall firewall add rule name="KageVision (Video)" dir=in action=allow protocol=TCP localport=5000 profile=private program="%~dp0KageVision.exe" >nul
netsh advfirewall firewall add rule name="KageVision (Discovery)" dir=in action=allow protocol=UDP localport=5001 profile=private program="%~dp0KageVision.exe" >nul

echo.
echo Setup complete!
echo You can now open KageVision.exe.
echo In Zoom, Teams, Discord, or OBS, select "DirectShow Softcam" as your camera.
echo.
pause
