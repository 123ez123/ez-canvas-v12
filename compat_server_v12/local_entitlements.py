"""Application-owned permissions for the V12 local/LAN deployment.

These permissions never assert that a third-party provider or model is ready.
"""
from __future__ import annotations

import json
from pathlib import Path

LOCAL_UNRESTRICTED_MODE = True
ROOT = Path(__file__).resolve().parent.parent
GATE_MANIFEST = ROOT / "source" / "src" / "manifests" / "subscription" / "subscriptionGateManifest.json"


def local_entitlement_payload(install_id: str = "") -> dict:
    gates = json.loads(GATE_MANIFEST.read_text(encoding="utf-8"))["gates"]
    model_ids = list(dict.fromkeys(str(gate["modelId"]) for gate in gates))
    return {
        "success": True,
        "status": "active",
        "active": True,
        "authorized": True,
        "subscriptionRequired": False,
        "plan": "local-unrestricted",
        "mode": "local_unrestricted",
        "recoveryBypass": True,
        "licensedProductCodes": ["aicanvas", "comfyui"],
        "entitledModelIds": model_ids,
        "features": {"*": True},
        "installId": str(install_id or ""),
    }
