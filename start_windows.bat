@echo off
cd /d "%~dp0"
set PY=python
where py >nul 2>nul && set PY=py
%PY% --version >nul 2>nul
if errorlevel 1 (
  echo Python not found. Install it from https://www.python.org/downloads/
  echo and tick "Add python.exe to PATH", then run this file again.
  pause
  exit /b 1
)
if not exist venv\Scripts\python.exe %PY% -m venv venv
venv\Scripts\python.exe -m pip install -q -r requirements.txt
if errorlevel 1 goto failed
venv\Scripts\python.exe manage.py migrate
if errorlevel 1 goto failed
venv\Scripts\python.exe manage.py demo
start "" /min cmd /c "timeout /t 3 >nul & start http://127.0.0.1:8000/"
venv\Scripts\python.exe manage.py runserver
pause
exit /b 0
:failed
echo Something went wrong. Send the text above to Claude.
pause
exit /b 1
