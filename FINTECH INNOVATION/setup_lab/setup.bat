@echo off
setlocal
call "%~dp0..\..\.shared\setup_lab\python-env.bat" "%~dp0.." %*
exit /b %errorlevel%
