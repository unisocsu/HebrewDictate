@echo off
setlocal
title HebrewDictate Installer

set "SOURCE_EXE=%~dp0HebrewDictate.exe"
set "INSTALL_DIR=%LOCALAPPDATA%\Programs\HebrewDictate"
set "TARGET_EXE=%INSTALL_DIR%\HebrewDictate.exe"
set "RUN_KEY=HKCU\Software\Microsoft\Windows\CurrentVersion\Run"

if not exist "%SOURCE_EXE%" (
    echo HebrewDictate.exe was not found next to this installer.
    echo Extract the complete ZIP file before running install.bat.
    pause
    exit /b 1
)

if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"
if errorlevel 1 (
    echo Could not create the installation folder.
    pause
    exit /b 1
)

if /I not "%SOURCE_EXE%"=="%TARGET_EXE%" copy /Y "%SOURCE_EXE%" "%TARGET_EXE%" >nul
if errorlevel 1 (
    echo Could not copy HebrewDictate.exe.
    pause
    exit /b 1
)

if exist "%~dp0uninstall.bat" copy /Y "%~dp0uninstall.bat" "%INSTALL_DIR%\uninstall.bat" >nul

reg add "%RUN_KEY%" /v "HebrewDictate" /t REG_SZ /d "\"%TARGET_EXE%"\"" /f >nul
if errorlevel 1 (
    echo Could not add the Windows startup registry entry.
    pause
    exit /b 1
)

echo.
echo HebrewDictate was installed successfully.
echo It will now start automatically when you sign in to Windows.
start "" "%TARGET_EXE%"
echo.
pause
