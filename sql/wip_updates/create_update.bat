@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0create_update.ps1" %*
exit /b %ERRORLEVEL%
