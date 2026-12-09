@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "HOLD=0"
if "%~1"=="" set "HOLD=1"
if /i "%~1"=="--help" goto help
if /i "%~1"=="-h" goto help
if /i "%~1"=="/?" goto help
if not "%~2"=="" goto invalid
if not "%~1"=="" if /i not "%~1"=="--check" if /i not "%~1"=="--yes" goto invalid

if not defined UTP_OS_WSL_DISTRO set "UTP_OS_WSL_DISTRO=Ubuntu"
for %%I in ("%~dp0..") do set "UTP_OS_COURSE=%%~fI"
set "UTP_OS_OPTION=%~1"
set "WSL_UTF8=1"
where.exe wsl.exe >nul 2>&1
if errorlevel 1 (
    set "RESULT=1"
    goto wsl_failed
)
rem PowerShell preserves the course path and lets WSL receive an unquoted distribution name.
powershell.exe -NoProfile -Command "$wslArgs = @('--distribution', $env:UTP_OS_WSL_DISTRO, '--cd', $env:UTP_OS_COURSE, '--exec', '/bin/sh', './setup_lab/setup.sh'); if ($env:UTP_OS_OPTION) { $wslArgs += $env:UTP_OS_OPTION.ToLowerInvariant() }; & wsl.exe @wslArgs; exit $LASTEXITCODE"
set "RESULT=%errorlevel%"
if not "%RESULT%"=="-1" goto finish

:wsl_failed
echo.
echo If WSL could not start, confirm the distribution name with wsl --list --verbose.
echo Install and open Ubuntu once if needed. See setup_lab\README.md for instructions.
goto finish

:invalid
echo Unknown option. 1>&2
set "RESULT=2"
goto usage

:help
set "RESULT=0"
:usage
echo Usage: setup.bat [--check ^| --yes]
echo Set up the course in an existing WSL 2 Ubuntu distribution.
echo   --check  Verify tools and run lab checks without installing packages.
echo   --yes    Install missing packages without the setup confirmation.
echo Set UTP_OS_WSL_DISTRO to use a registered distribution with a different name.

:finish
if "%HOLD%"=="1" pause
endlocal & exit /b %RESULT%
