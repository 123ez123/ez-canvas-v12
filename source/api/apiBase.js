const DEFAULT_TIMEOUT = 30000;
export function getApiBase() {
  try {
    if (typeof location !== "undefined" && location.protocol === "file:") {
      return "http://127.0.0.1:8777";
    }
  } catch {}
  return "";
}
export function buildApiUrl(_0x46f5bd) {
  const apiBase = getApiBase();
  const _0x53938c = String(_0x46f5bd || "");
  if (!_0x53938c) {
    return apiBase || "";
  }
  if (!_0x53938c.startsWith("/")) {
    return apiBase + "/" + _0x53938c;
  }
  return "" + apiBase + _0x53938c;
}
export function fetchWithTimeout(_0x2457ab, _0x41648e = {}, _0x4dafe3 = DEFAULT_TIMEOUT) {
  if (_0x4dafe3 === null) {
    return fetch(_0x2457ab, _0x41648e);
  }
  const abortController = new AbortController();
  const _0x5ac0a7 = setTimeout(() => abortController.abort(), _0x4dafe3);
  return fetch(_0x2457ab, {
    ..._0x41648e,
    signal: abortController.signal
  }).finally(() => clearTimeout(_0x5ac0a7));
}
export function fetchWithTimeoutWithSignal(_0x238eff, _0x17184a = {}, _0x478695 = DEFAULT_TIMEOUT, element_520247) {
  if (_0x478695 === null) {
    return fetch(_0x238eff, {
      ..._0x17184a,
      signal: element_520247
    });
  }
  const abortController = new AbortController();
  const _0x2a33b8 = setTimeout(() => abortController.abort(), _0x478695);
  let _0x1c4818 = null;
  if (element_520247) {
    if (element_520247.aborted) {
      abortController.abort();
    } else {
      _0x1c4818 = () => abortController.abort();
      element_520247.addEventListener("abort", _0x1c4818, {
        once: true
      });
    }
  }
  return fetch(_0x238eff, {
    ..._0x17184a,
    signal: abortController.signal
  }).finally(() => {
    clearTimeout(_0x2a33b8);
    if (element_520247 && _0x1c4818) {
      element_520247.removeEventListener("abort", _0x1c4818);
    }
  });
}
function stringifyErrorBodyValue(_0x4c1c23) {
  if (_0x4c1c23 === undefined || _0x4c1c23 === null) {
    return "";
  }
  if (typeof _0x4c1c23 === "string") {
    return _0x4c1c23;
  }
  if (typeof _0x4c1c23 === "number" || typeof _0x4c1c23 === "boolean") {
    return String(_0x4c1c23);
  }
  if (_0x4c1c23 && typeof _0x4c1c23 === "object") {
    const message = _0x4c1c23.message || _0x4c1c23.errorMessage || _0x4c1c23.error_message || _0x4c1c23.reason || _0x4c1c23.detail || _0x4c1c23.details || _0x4c1c23.msg;
    if (message !== undefined && message !== null && message !== _0x4c1c23) {
      const _0x5d69ff = stringifyErrorBodyValue(message);
      if (_0x5d69ff) {
        return _0x5d69ff;
      }
    }
    try {
      return JSON.stringify(_0x4c1c23);
    } catch {
      return "";
    }
  }
  return String(_0x4c1c23 || "");
}
async function parseErrorBody(response_489617) {
  let _0x2323fe = "";
  try {
    _0x2323fe = await response_489617.text();
    const _0x2f4ce0 = JSON.parse(_0x2323fe);
    return stringifyErrorBodyValue(_0x2f4ce0.error?.message || _0x2f4ce0.error || _0x2f4ce0.message || _0x2f4ce0.data?.error || _0x2f4ce0.data?.message || _0x2323fe);
  } catch {
    return _0x2323fe || "HTTP " + response_489617.status;
  }
}
function collectResponseHeaders(_0x3e53a2) {
  const headers = _0x3e53a2?.headers;
  if (!headers || typeof headers.entries !== "function") {
    return {};
  }
  const _0x4a8c09 = {};
  for (const [_0x6a443d, _0x1a21e1] of headers.entries()) {
    const _0x231cdd = String(_0x6a443d || "").trim().toLowerCase();
    if (!_0x231cdd) {
      continue;
    }
    _0x4a8c09[_0x231cdd] = String(_0x1a21e1 || "");
  }
  return _0x4a8c09;
}
function attachResponseHeaders(_0x3a37e3, _0x125971 = {}) {
  if (Object.keys(_0x125971).length) {
    return {
      ..._0x3a37e3,
      headers: _0x125971
    };
  } else {
    return _0x3a37e3;
  }
}
export async function request(_0x507cdd, _0xae77f0 = {}, _0x5e7b3e = DEFAULT_TIMEOUT) {
  const _0x1e7b6f = _0x507cdd.startsWith("http") ? _0x507cdd : buildApiUrl(_0x507cdd);
  try {
    const withTimeout = await fetchWithTimeout(_0x1e7b6f, _0xae77f0, _0x5e7b3e);
    const responseHeaders = collectResponseHeaders(withTimeout);
    if (withTimeout.status === 404) {
      return attachResponseHeaders({
        success: true,
        data: null,
        status: 404
      }, responseHeaders);
    }
    if (!withTimeout.ok) {
      const errorBody = await parseErrorBody(withTimeout);
      return attachResponseHeaders({
        success: false,
        error: "请求失败: HTTP " + withTimeout.status + (errorBody ? " — " + errorBody : ""),
        status: withTimeout.status
      }, responseHeaders);
    }
    const _0x147ce7 = withTimeout.headers.get("content-type") || "";
    let _0x4be065;
    if (_0x147ce7.includes("application/json")) {
      _0x4be065 = await withTimeout.json();
    } else {
      const _0x31f76a = await withTimeout.text();
      try {
        _0x4be065 = JSON.parse(_0x31f76a);
      } catch {
        _0x4be065 = _0x31f76a;
      }
    }
    return attachResponseHeaders({
      success: true,
      data: _0x4be065,
      status: withTimeout.status
    }, responseHeaders);
  } catch (error_36ef3c) {
    if (error_36ef3c.name === "AbortError") {
      return {
        success: false,
        error: "请求超时，请检查网络连接或服务器状态",
        status: 0
      };
    }
    if (error_36ef3c.message?.includes("Failed to fetch")) {
      return {
        success: false,
        error: "网络请求失败。请检查：\n1. 网络连接是否正常\n2. 本地 Python 服务器(server.py)是否已启动\n3. 浏览器是否可以访问 http://localhost:8777\n4. 是否有防火墙拦截了 8777 端口",
        status: 0
      };
    }
    return {
      success: false,
      error: error_36ef3c.message || "未知网络错误",
      status: 0
    };
  }
}
export function get(_0x1dab87, _0x34b14) {
  return request(_0x1dab87, {
    method: "GET"
  }, _0x34b14);
}
export function post(_0x38303e, _0x43d446, _0x2f931e) {
  const _0x53cbd2 = {
    method: "POST",
    headers: {}
  };
  if (_0x43d446 !== undefined) {
    if (_0x43d446 instanceof FormData || _0x43d446 instanceof Blob || _0x43d446 instanceof ArrayBuffer) {
      _0x53cbd2.body = _0x43d446;
    } else if (typeof _0x43d446 === "object") {
      _0x53cbd2.headers["Content-Type"] = "application/json";
      _0x53cbd2.body = JSON.stringify(_0x43d446);
    } else {
      _0x53cbd2.body = _0x43d446;
    }
  }
  return request(_0x38303e, _0x53cbd2, _0x2f931e);
}
export function del(_0x1d8175, _0x29e28a) {
  return request(_0x1d8175, {
    method: "DELETE"
  }, _0x29e28a);
}
