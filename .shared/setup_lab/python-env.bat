@echo off
setlocal
if defined UTP_LAB_PYTHON goto custom
where py.exe >nul 2>&1
if errorlevel 1 goto python
py -3 -c "import sys" >nul 2>&1
if errorlevel 1 goto python
py -3 "%~dp0python-env.py" %*
exit /b %errorlevel%

:python
where python.exe >nul 2>&1
if errorlevel 1 (
    echo Install Python from https://www.python.org/downloads/ and reopen the terminal. 1>&2
    exit /b 1
)
python "%~dp0python-env.py" %*
exit /b %errorlevel%

:custom
"%UTP_LAB_PYTHON%" "%~dp0python-env.py" %*
exit /b %errorlevel%
