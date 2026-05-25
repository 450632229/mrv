@echo off
setlocal
cd /d "%~dp0"
if not exist "%~dp0logs" mkdir "%~dp0logs"
set "LOG=%~dp0logs\diagnostic_latest.log"
echo [%date% %time%] running self test > "%LOG%"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0MRV_Workbench.ps1" -SelfTest >> "%LOG%" 2>&1
echo.
type "%LOG%"
echo.
pause
endlocal
