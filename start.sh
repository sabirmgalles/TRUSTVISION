#!/usr/bin/env bash
# One-command launch (Linux / macOS): installs Python deps, builds the UI if needed, starts the app.
set -e
cd "$(dirname "$0")"
[ -d .venv ] || python3 -m venv .venv
. .venv/bin/activate
pip install -q -r backend/requirements.txt
if [ ! -d frontend/dist ]; then (cd frontend && npm install --no-audit --no-fund && npm run build); fi
echo "TRUSTVISION 3D -> http://localhost:8000"
python run.py
