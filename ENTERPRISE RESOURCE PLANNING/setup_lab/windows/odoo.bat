@echo off
rem Windows launcher. Double-click for the menu, or run setup_lab\setup.bat.
setlocal DisableDelayedExpansion
title Odoo 19 - ERP practicals
set "ODOO_SCRIPT=%~dp0setup_odoo.py"
for %%D in ("%~dp0.") do set "UTP_ERP_HOME=%%~fD"
for %%D in ("%~dp0..\..\tools\windows") do set "LEGACY=%%~fD"
if exist "%UTP_ERP_HOME%\data\" goto paths_ready
if exist "%LEGACY%\data\" set "UTP_ERP_HOME=%LEGACY%"
if not exist "%UTP_ERP_HOME%\data\" if not exist "%UTP_ERP_HOME%\runtime\" if exist "%LEGACY%\runtime\" set "UTP_ERP_HOME=%LEGACY%"

:paths_ready
set "RUNTIME=%UTP_ERP_HOME%\runtime"
set "PY=%RUNTIME%\python\python.exe"
if /i "%~1"=="--help" goto help
if /i "%~1"=="-h" goto help
cd /d "%~dp0..\.." || exit /b 1
if /i "%~1"=="--check" goto check
if exist "%PY%" goto run

set "URL=https://github.com/astral-sh/python-build-standalone/releases/download/20261026/cpython-3.12.16+20261026-x86_64-pc-windows-msvc-install_only.tar.gz"
set "SHA=590dfcbe3a34c07301e6332e13e2188b98655cd072b08afa45a7998dc4c22bc5"
set "SYS=%SystemRoot%\System32"
set "ARCHIVE=%RUNTIME%\python-download.tar.gz"
set "UNPACK=%RUNTIME%\python-unpack"

rem Before anything is downloaded. Windows' tar cannot unpack into some of these paths, and
rem PostgreSQL cannot use any of them. setup_odoo.py checks too, in case a folder is moved here later.
"%SYS%\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "if ($env:UTP_ERP_HOME -match '[^\x00-\x7F]') { exit 3 }" 2>nul
if "%errorlevel%"=="3" goto not_english

echo.
echo First run: downloading Python 3.12 into the lab setup folder.
echo It stays in that folder. Nothing is installed on this computer.
echo.
if not exist "%RUNTIME%" mkdir "%RUNTIME%"
if not exist "%SYS%\curl.exe" goto old_windows
if not exist "%SYS%\tar.exe" goto old_windows

"%SYS%\curl.exe" -fL --retry 3 --progress-bar -o "%ARCHIVE%" "%URL%"
if errorlevel 1 goto no_download

"%SYS%\certutil.exe" -hashfile "%ARCHIVE%" SHA256 | "%SYS%\findstr.exe" /i /x "%SHA%" >nul
if errorlevel 1 goto bad_checksum

if exist "%UNPACK%" rmdir /s /q "%UNPACK%"
mkdir "%UNPACK%"
"%SYS%\tar.exe" -xzf "%ARCHIVE%" -C "%UNPACK%"
if errorlevel 1 goto no_unpack
move "%UNPACK%\python" "%RUNTIME%\python" >nul
if errorlevel 1 goto no_unpack
rmdir /s /q "%UNPACK%"
del "%ARCHIVE%"

:run
if "%~1"=="" goto menu
"%PY%" -I "%ODOO_SCRIPT%" %*
exit /b %errorlevel%

:check
if not exist "%PY%" (
    echo Odoo is not set up yet. Run setup_lab\setup.bat. 1>&2
    exit /b 1
)
"%PY%" -IB "%ODOO_SCRIPT%" preflight
exit /b %errorlevel%

:help
echo Usage: setup_lab\setup.bat [--help^|--check^|menu^|setup^|start^|login^|check^|status^|stop]
echo With no argument, setup installs or repairs Odoo.
echo See setup_lab\README.md for database and lab commands.
exit /b 0

:menu
rem The menu gets its own window, with no batch file behind it. A batch file that has seen
rem Ctrl+C asks "Terminate batch job (Y/N)?" when it ends, and stopping Odoo means Ctrl+C.
rem The doubled percent signs leave the paths for that window's cmd to fill in, inside their quotes.
rem Filled in here, they would fall outside the quotes, and a folder named R&D would split this line.
start "Odoo 19 - ERP practicals" cmd /d /c ""%%PY%%" -I "%%ODOO_SCRIPT%%" || pause"
exit /b 0

:not_english
echo This folder's path has letters that PostgreSQL cannot use on Windows:
echo   "%CD%"
echo Move it to a path with only English letters, for example to C:\ERP, then try again.
goto failed

:old_windows
echo This needs Windows 10 version 1803 or newer, which include curl and tar.
goto failed

:no_download
echo Python could not be downloaded. Check your internet connection and try again.
goto failed

:bad_checksum
echo The download did not match its expected checksum, so it was not used.
del "%ARCHIVE%"
goto failed

:no_unpack
echo Python could not be unpacked. Delete "%RUNTIME%" and try again.
goto failed

:failed
if "%~1"=="" pause
exit /b 1
