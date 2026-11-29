@echo off
rem EZStack quick setup for Windows. Double-click this file.
rem It runs setup.ps1 next to it, which finds Git Bash and runs "bash setup" for you.
rem EZStack by EZBiz, a product line of EZTeck. MIT licensed.
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1" %*
set EZ_RC=%ERRORLEVEL%
echo.
pause
exit /b %EZ_RC%
