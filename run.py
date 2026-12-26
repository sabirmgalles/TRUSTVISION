"""Launch TRUSTVISION 3D and open the browser. Created by Sabir MGALLES."""
import json
import os
import sys
import socket
import threading
import time
import urllib.request
import webbrowser

import uvicorn

if sys.stdout is None:  # pythonw: no terminal, log to a file instead
    sys.stdout = sys.stderr = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "app.log"), "w", buffering=1)


def ours(port: int) -> bool:
    try:
        with urllib.request.urlopen(f"http://127.0.0.1:{port}/api/health", timeout=1) as r:
            return json.load(r).get("model_ready") is True
    except Exception:
        return False


def free(port: int) -> bool:
    with socket.socket() as s:
        try:
            s.bind(("127.0.0.1", port))
            return True
        except OSError:
            return False


def open_when_ready(port: int) -> None:
    for _ in range(240):
        if ours(port):
            webbrowser.open(f"http://localhost:{port}")
            return
        time.sleep(0.5)


def main() -> None:
    for port in range(8000, 8020):
        if ours(port):  # already running: just show it
            webbrowser.open(f"http://localhost:{port}")
            return
        if free(port):
            break
    else:
        raise SystemExit("No free port between 8000 and 8019.")
    print(f"TRUSTVISION 3D -> http://localhost:{port}  (close this window to stop)")
    threading.Thread(target=open_when_ready, args=(port,), daemon=True).start()
    from backend.app.main import app

    server = uvicorn.Server(uvicorn.Config(app, host="127.0.0.1", port=port, log_level="warning"))
    app.state.server = server
    server.run()


if __name__ == "__main__":
    main()
