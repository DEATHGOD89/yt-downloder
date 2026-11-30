@echo off
setlocal
cd /d "%~dp0"

rem 1. Portable release layout (EXE directly alongside launcher)
set "PORTABLE_EXE=%~dp0YouTube_Downloader.exe"
if exist "%PORTABLE_EXE%" (
    start "" "%PORTABLE_EXE%"
    exit /b 0
)

rem 2. Developer repo layout (EXE inside dist folder)
set "DIST_EXE=%~dp0dist\YouTube_Downloader\YouTube_Downloader.exe"
if exist "%DIST_EXE%" (
    start "" "%DIST_EXE%"
    exit /b 0
)

rem 3. Dynamic pythonw search avoiding WindowsApps alias (run from source)
if not exist "%~dp0app.py" (
    echo [ERROR] Neither YouTube_Downloader.exe nor app.py was found in this folder.
    pause
    exit /b 1
)

for /f "delims=" %%I in ('where pythonw.exe 2^>nul ^| findstr /i /v "WindowsApps"') do (
    set "PY_EXE=%%I"
    goto :launch
)

set "PY_EXE=%LOCALAPPDATA%\Programs\Python\Python313\pythonw.exe"

:launch
if exist "%PY_EXE%" (
    start "" "%PY_EXE%" "%~dp0app.py"
    exit /b 0
)

start "" python "%~dp0app.py"
exit /b 0
