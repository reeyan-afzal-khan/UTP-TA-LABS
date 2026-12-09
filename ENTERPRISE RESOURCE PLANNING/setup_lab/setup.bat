@echo off
setlocal DisableDelayedExpansion
if not "%~1"=="" goto dispatch
"%~dp0windows\odoo.bat" setup
exit /b %errorlevel%

:dispatch
"%~dp0windows\odoo.bat" %*
exit /b %errorlevel%
