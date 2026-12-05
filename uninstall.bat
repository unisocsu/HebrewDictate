@echo off
setlocal
title HebrewDictate Startup Uninstaller

set "RUN_KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Run"

reg delete "%RUN_KEY%" /v "HebrewDictate" /f >nul 2>&1
if errorlevel 1 (
    echo The startup entry was not present, or could not be removed.
) else (
    echo Automatic startup has been disabled.
)

echo The program files were left in place.
echo To uninstall completely, close HebrewDictate and delete this folder:
echo %~dp0
pause
