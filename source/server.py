# -*- coding: utf-8 -*-
"""EZ Canvas V12 backend launcher.

On Windows/Linux (and by default in recovery development mode), launch the reconstructed
FastAPI backend. The preserved macOS-arm64 Nuitka binary remains under runtime/backend
for forensic/reference use and can be opted into with SHUO_USE_NATIVE_BACKEND=1 on a
compatible Mac.
"""
from __future__ import annotations
import os, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECT_ROOT = HERE.parent


def _native_candidate() -> Path | None:
    names = ["aicanvas-backend.exe"] if os.name == "nt" else ["aicanvas-backend"]
    candidates = [PROJECT_ROOT / "runtime" / "backend" / n for n in names]
    if sys.platform == "darwin":
        candidates.append(Path('/Applications/SHUO Canvas.app/Contents/Resources/runtime/backend/aicanvas-backend'))
    return next((p for p in candidates if p.is_file()), None)


def _run_recovered() -> None:
    compat = PROJECT_ROOT / 'compat_server_v12'
    if not (compat / 'app.py').is_file():
        raise SystemExit(f'Recovery backend missing: {compat}')
    sys.path.insert(0, str(compat))
    import uvicorn
    from app import app

    host = '127.0.0.1'
    port = int(os.environ.get('AICANVAS_PORT') or 8777)
    for i, arg in enumerate(sys.argv[1:]):
        if arg.startswith('--host='):
            host = arg.split('=',1)[1]
        elif arg == '--host' and i + 2 <= len(sys.argv[1:]):
            host = sys.argv[1:][i+1]
        elif arg.startswith('--port='):
            port = int(arg.split('=',1)[1])
        elif arg == '--port' and i + 2 <= len(sys.argv[1:]):
            port = int(sys.argv[1:][i+1])
    uvicorn.run(app, host=host, port=port, log_level='info')


if os.environ.get('SHUO_USE_NATIVE_BACKEND') == '1':
    native = _native_candidate()
    if native is None:
        raise SystemExit('SHUO_USE_NATIVE_BACKEND=1 but no compatible native backend was found.')
    os.execv(os.fspath(native), [os.fspath(native), *sys.argv[1:]])
else:
    _run_recovered()
