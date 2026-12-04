@echo off
setlocal
cd /d "%~dp0tools"
echo.
echo Sunrider CR Mod Framework installer
echo Close the game first. See START_HERE.txt if this fails.
echo.
REM Bypass applies to THIS window only — it does not change Windows security settings.
powershell -NoProfile -ExecutionPolicy Bypass -File ".\install.ps1" %*
set ERR=%ERRORLEVEL%
echo.
if %ERR% neq 0 (
  echo INSTALL FAILED  exit code %ERR%
  echo Read START_HERE.txt and tools\README.md
) else (
  echo INSTALL FINISHED
)
pause
exit /b %ERR%
