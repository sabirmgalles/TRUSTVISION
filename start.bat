@echo off
cd /d "%~dp0"
if not exist .venv python -m venv .venv
call .venv\Scripts\activate.bat
pip install -q -r backend\requirements.txt
if not exist frontend\dist ( cd frontend && call npm install --no-audit --no-fund && call npm run build && cd .. )
echo TRUSTVISION 3D -^> http://localhost:8000
python run.py
