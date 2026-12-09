@echo off
setlocal
if /i "%~1"=="--help" goto help
if /i "%~1"=="-h" goto help

if defined RSCRIPT goto run
where.exe /q Rscript.exe
if not errorlevel 1 (
    set "RSCRIPT=Rscript.exe"
    goto run
)
if defined R_HOME if exist "%R_HOME%\bin\Rscript.exe" set "RSCRIPT=%R_HOME%\bin\Rscript.exe"
if defined RSCRIPT goto run

rem CRAN registers its active installation, even if Rscript is absent from PATH.
for %%K in (HKCU HKLM) do for /f "tokens=2,*" %%A in ('reg.exe query "%%K\SOFTWARE\R-core\R" /v InstallPath 2^>nul') do (
    if /i "%%A"=="REG_SZ" if exist "%%B\bin\Rscript.exe" (
        set "RSCRIPT=%%B\bin\Rscript.exe"
        goto run
    )
)
echo Rscript was not found. Install R from https://cran.r-project.org/bin/windows/base/ 1>&2
echo For a custom installation, set RSCRIPT to the full path to Rscript.exe and retry. 1>&2
exit /b 1

:run
pushd "%~dp0.." || exit /b 1
"%RSCRIPT%" --vanilla "setup_lab\setup.R" %*
set "RESULT=%ERRORLEVEL%"
popd
exit /b %RESULT%

:help
echo Usage: setup_lab\setup.bat [--check] [--labs-only]
echo        setup_lab\setup.bat --run LAB_SCRIPT.R
echo Set RSCRIPT to select a particular installation of R.
