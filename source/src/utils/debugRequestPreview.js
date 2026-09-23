import { maskDebugBearer, maskDebugHeaders, maskDebugPayloadSecrets } from "./debugRequestMasking.js";
import { buildDebugJsonPreview } from "./debugImagePreview.js";
const LOCAL_PROXY_ONLY_PAYLOAD_KEYS = Object.freeze(["__aicAllowTaskProbe", "__aicModelCatalogId", "installId", "install_id", "deviceId", "device_id"]);
export const DEBUG_WRENCH_ICON_HTML = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z\"/></svg>";
export function applyDebugWrenchIcon(_0x37281c) {
  if (!_0x37281c) {
    return;
  }
  _0x37281c.innerHTML = DEBUG_WRENCH_ICON_HTML;
}
export function buildFinalApiDebugRequest(request, _0x4c1a88 = {}) {
  const method = _0x4c1a88.method || "POST";
  const _0x4dba41 = String(request?.url || "");
  const _0x5e1486 = {
    ...(request?.body || {})
  };
  const _0x3d3c17 = String(request?.apiUrl || _0x5e1486.apiUrl || "");
  let headers = request?.headers || {
    "Content-Type": "application/json"
  };
  let _0x405bf8 = _0x5e1486;
  if (_0x5e1486.apiUrl && _0x4dba41.startsWith("/api/v2/proxy/")) {
    const apiKey = _0x5e1486.apiKey || "";
    _0x405bf8 = {
      ..._0x5e1486
    };
    delete _0x405bf8.apiUrl;
    delete _0x405bf8.apiKey;
    LOCAL_PROXY_ONLY_PAYLOAD_KEYS.forEach(_0x59c848 => delete _0x405bf8[_0x59c848]);
    headers = apiKey ? {
      "Content-Type": "application/json",
      Authorization: maskDebugBearer(apiKey)
    } : headers;
  } else if (_0x4dba41 === "/api/v2/runninghubwf/run") {
    headers = {
      "Content-Type": "application/json"
    };
  }
  return {
    method: method,
    url: _0x4dba41,
    apiUrl: _0x3d3c17,
    headers: maskDebugHeaders(headers),
    payload: maskDebugPayloadSecrets(_0x405bf8)
  };
}
export function formatFinalApiDebugRequest(_0x5d2371, _0x4c6a55 = {}) {
  const finalApiDebugRequest = buildFinalApiDebugRequest(_0x5d2371, _0x4c6a55);
  return "🎯 [最终发给 API 的参数]\n\nmethod = \"" + finalApiDebugRequest.method + "\"\n\nurl = \"" + finalApiDebugRequest.url + "\"\n\napiUrl = \"" + finalApiDebugRequest.apiUrl + "\"\n\nheaders = " + JSON.stringify(finalApiDebugRequest.headers, null, 2) + "\n\npayload = " + JSON.stringify(finalApiDebugRequest.payload, null, 2);
}
export function buildFinalApiDebugPreview(_0x259e74, _0x3aae14 = {}) {
  const finalApiDebugRequest = formatFinalApiDebugRequest(_0x259e74, _0x3aae14);
  const debugJsonPreview = buildDebugJsonPreview(buildFinalApiDebugRequest(_0x259e74, _0x3aae14).payload);
  const _0x4f9c6e = finalApiDebugRequest.length - debugJsonPreview.content.length;
  return {
    outputText: finalApiDebugRequest,
    images: debugJsonPreview.images.map(_0x555af8 => ({
      ..._0x555af8,
      start: _0x555af8.start + _0x4f9c6e,
      end: _0x555af8.end + _0x4f9c6e
    }))
  };
}
