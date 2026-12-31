@echo off
setlocal
rem Builds "dist\Docket Ledger\DocketLedger.exe".
cd /d "%~dp0"
call find_python.bat
if not defined PY goto :fail
%PY% -m pip install --upgrade pip >nul
%PY% -m pip install -r requirements.txt pyinstaller || goto :fail
%PY% -m PyInstaller --noconfirm --clean --windowed --name DocketLedger --icon assets\docket-ledger.ico --add-data "assets;assets" --collect-all pypdfium2 --collect-all pypdfium2_raw run.py || goto :fail
if exist "dist\Docket Ledger" rmdir /s /q "dist\Docket Ledger"
ren "dist\DocketLedger" "Docket Ledger" || goto :fail
echo.
echo Done. Run "dist\Docket Ledger\DocketLedger.exe"
pause
exit /b 0
:fail
echo.
echo Something went wrong; see the messages above.
pause
exit /b 1
