@echo off
title TRUSTVISION 3D - Created by Sabir MGALLES
cd /d "%~dp0"
if not exist run.py goto notextracted

set "PY="
py -3 -c "import sys;sys.exit(sys.version_info<(3,10))" >nul 2>&1 && set "PY=py -3"
if not defined PY python -c "import sys;sys.exit(sys.version_info<(3,10))" >nul 2>&1 && set "PY=python"
if not defined PY goto nopython

rem a venv copied from another PC is broken: rebuild it
if exist .venv ".venv\Scripts\python.exe" -c "1" >nul 2>&1 || rmdir /s /q .venv
if not exist .venv %PY% -m venv .venv || goto fail
set "VPY=.venv\Scripts\python.exe"
"%VPY%" -c "import fastapi,uvicorn,pandas,sklearn,joblib" >nul 2>&1
if errorlevel 1 (
  echo First launch: installing, internet needed, a few minutes...
  "%VPY%" -m pip install --disable-pip-version-check -r backend\requirements.txt || goto fail
)
set "ROOT=%~dp0"
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\TRUSTVISION 3D.lnk');$s.TargetPath='wscript.exe';$s.Arguments=[char]34+$env:ROOT+'TRUSTVISION.vbs'+[char]34;$s.WorkingDirectory=$env:ROOT;$s.IconLocation=$env:ROOT+'icon.ico';$s.Save()"
echo ok> .venv\ready.txt
start "" ".venv\Scripts\pythonw.exe" run.py
exit /b 0

:notextracted
echo Extract the ZIP first (right click, Extract All), then open LANCER.bat.
pause
exit /b 1
:nopython
echo Python 3.10+ is missing. Installing it now...
winget install -e --id Python.Python.3.12 --accept-source-agreements --accept-package-agreements
echo Done? Close this window and double click LANCER.bat again.
echo If it failed, install Python from python.org and tick "Add to PATH".
pause
exit /b 1
:fail
echo.
echo ERROR: take a screenshot of this window.
pause
exit /b 1
