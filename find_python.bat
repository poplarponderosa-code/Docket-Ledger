@echo off
rem Sets PY to a working Python. "python" on some PCs only reaches the Microsoft Store
rem shortcut, so try the py launcher first, then the install manager's copy, then python.
set "PY="
py -3 -c "import sys" >nul 2>&1 && set "PY=py -3" && goto :eof
if exist "%LocalAppData%\Python\bin\python.exe" (
    "%LocalAppData%\Python\bin\python.exe" -c "import sys" >nul 2>&1 && set "PY="%LocalAppData%\Python\bin\python.exe"" && goto :eof
)
python -c "import sys" >nul 2>&1 && set "PY=python" && goto :eof
echo.
echo Python wasn't found. Install it from https://www.python.org/downloads/ and run this again.
