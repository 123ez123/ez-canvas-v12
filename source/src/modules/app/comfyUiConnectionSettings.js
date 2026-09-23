export const COMFYUI_CONNECTION_TARGETS = Object.freeze(["local", "cloud"]);
export const COMFYUI_LOCAL_DEFAULT_URL = "127.0.0.1:8188";
export function normalizeComfyUiFormUrl(_0x5a12b7, _0x41d348 = "") {
  const _0x174251 = String(_0x5a12b7 || _0x41d348 || "").trim();
  if (!_0x174251) {
    return "";
  }
  const _0x37490e = /^[a-z][a-z0-9+.-]*:\/\//i.test(_0x174251);
  try {
    const uRL = new URL(_0x37490e ? _0x174251 : "http://" + _0x174251);
    uRL.search = "";
    uRL.hash = "";
    return uRL.toString().replace(/\/+$/, "");
  } catch {
    const _0xd36206 = _0x174251.replace(/[?#].*$/, "").replace(/\/+$/, "");
    if (!_0xd36206) {
      return "";
    }
    if (_0x37490e) {
      return _0xd36206;
    } else {
      return "http://" + _0xd36206;
    }
  }
}
export function normalizeComfyUiConnectionTarget(_0x5ade12 = "") {
  const _0x38df17 = String(_0x5ade12 || "").trim().toLowerCase();
  if (COMFYUI_CONNECTION_TARGETS.includes(_0x38df17)) {
    return _0x38df17;
  } else {
    return "";
  }
}
export function getComfyUiStatusElementId(_0x572cca = "") {
  const comfyUiConnectionTarget = normalizeComfyUiConnectionTarget(_0x572cca);
  return "providerTestStatus-comfyui" + (comfyUiConnectionTarget ? "-" + comfyUiConnectionTarget : "");
}
export function isComfyUiEndpointConfigured(_0x42e701 = {}, _0x39467f = "") {
  const comfyUiConnectionTarget = normalizeComfyUiConnectionTarget(_0x39467f);
  const comfyui = _0x42e701?.providers?.comfyui || {};
  const _0x21b904 = comfyUiConnectionTarget === "cloud" ? comfyui.cloudApiUrl : comfyui.apiUrl || COMFYUI_LOCAL_DEFAULT_URL;
  return Boolean(String(_0x21b904 || "").trim());
}
export function getComfyUiEndpointStatusEntries(_0x163d5a = {}) {
  const comfyui = _0x163d5a?.providers?.comfyui || {};
  const capabilities = comfyui?.connectionVerification?.capabilities || {};
  return COMFYUI_CONNECTION_TARGETS.map(_0xfdf23e => {
    if (!isComfyUiEndpointConfigured(_0x163d5a, _0xfdf23e)) {
      return {
        target: _0xfdf23e,
        tone: "unconfigured",
        textKey: "statuses.unconfigured"
      };
    }
    if (capabilities?.[_0xfdf23e]?.status === "passed") {
      return {
        target: _0xfdf23e,
        tone: "success",
        textKey: "diagnostics.passed"
      };
    }
    if (capabilities?.[_0xfdf23e]?.status === "failed") {
      return {
        target: _0xfdf23e,
        tone: "danger",
        textKey: "diagnostics.notPassed"
      };
    }
    return {
      target: _0xfdf23e,
      tone: "configured",
      textKey: "statuses.configured"
    };
  });
}
