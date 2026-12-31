@echo off
setlocal
cd /d "%~dp0"
call find_python.bat
if not defined PY goto :fail
echo Installing or checking packages ...
%PY% -m pip install -r requirements.txt
if errorlevel 1 goto :fail
echo Starting Docket Ledger ...
%PY% run.py %*
if errorlevel 1 goto :fail
exit /b 0
:fail
echo.
echo Something went wrong; see the messages above.
pause
exit /b 1
