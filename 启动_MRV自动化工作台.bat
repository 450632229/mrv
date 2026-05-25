@echo off
setlocal
cd /d "%~dp0"
if not exist "%~dp0logs" mkdir "%~dp0logs"
set "LOG=%~dp0logs\launch_latest.log"
echo [%date% %time%] launching MRV workbench > "%LOG%"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0MRV_Workbench.ps1" >> "%LOG%" 2>&1
if errorlevel 1 (
  echo.
  echo 启动失败，错误日志在：
  echo %LOG%
  echo.
  type "%LOG%"
  echo.
  pause
)
endlocal
