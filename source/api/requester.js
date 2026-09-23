import { buildApiUrl } from "./apiUrl.js";
import { ApiError } from "./errors/ApiError.js";
import { parseError, parseNetworkError } from "./errors/ErrorParser.js";
import { logDiagnosticEvent } from "../src/services/diagnosticsService.js";
const DEFAULT_TIMEOUT = 30000;
function isAbsoluteUrl(_0x3c48fd) {
  return /^https?:\/\//i.test(_0x3c48fd);
}
function getRuntimeDeviceId() {
  return String(globalThis.window?.__aicDeviceId || globalThis.__aicDeviceId || "").trim();
}
function shouldAttachDeviceIdHeader(_0x427b67, _0x21d211, _0x3eb20a) {
  if (String(_0x21d211 || "").trim().toLowerCase() === "local") {
    return true;
  }
  if (_0x3eb20a === false) {
    return false;
  }
  return !isAbsoluteUrl(String(_0x427b67 || ""));
}
function withDeviceIdHeader(_0x2b93be, _0x3e26af, _0x18ce2c, _0x501006) {
  const runtimeDeviceId = getRuntimeDeviceId();
  if (!runtimeDeviceId || !shouldAttachDeviceIdHeader(_0x3e26af, _0x18ce2c, _0x501006)) {
    return _0x2b93be || {};
  }
  const _0x5d0fdf = "X-AIC-Device-Id";
  if (typeof Headers !== "undefined" && _0x2b93be instanceof Headers) {
    const headers = new Headers(_0x2b93be);
    if (!headers.has(_0x5d0fdf)) {
      headers.set(_0x5d0fdf, runtimeDeviceId);
    }
    return headers;
  }
  const _0x3d18b8 = {
    ...(_0x2b93be || {})
  };
  const _0x5c2d18 = Object.keys(_0x3d18b8).some(_0x32827c => String(_0x32827c || "").toLowerCase() === _0x5d0fdf.toLowerCase());
  if (!_0x5c2d18) {
    _0x3d18b8[_0x5d0fdf] = runtimeDeviceId;
  }
  return _0x3d18b8;
}
function sleep(_0x473db1) {
  return new Promise(_0x2226ed => setTimeout(_0x2226ed, _0x473db1));
}
async function fetchWithTimeout(_0x41edc5, _0x2b9a5b = {}, _0x141a1b = DEFAULT_TIMEOUT, element_5ac0ad, _0x1c42da) {
  const abortController = new AbortController();
  const _0x2cbf96 = setTimeout(() => abortController.abort(), _0x141a1b);
  let _0x3761d3 = null;
  if (element_5ac0ad) {
    if (element_5ac0ad.aborted) {
      abortController.abort();
    } else {
      _0x3761d3 = () => abortController.abort();
      element_5ac0ad.addEventListener("abort", _0x3761d3, {
        once: true
      });
    }
  }
  try {
    const _0x49eeca = await fetch(_0x41edc5, {
      ..._0x2b9a5b,
      signal: abortController.signal
    });
    return await _0x1c42da(_0x49eeca);
  } finally {
    clearTimeout(_0x2cbf96);
    if (element_5ac0ad && _0x3761d3) {
      element_5ac0ad.removeEventListener("abort", _0x3761d3);
    }
  }
}
function shouldRetryError(_0x4522f1, _0x2b3b2a, _0x3affd5, _0x4587cb) {
  if (_0x4587cb?.aborted) {
    return false;
  }
  return !!_0x4522f1?.retryable && _0x2b3b2a < _0x3affd5;
}
function safeUrlForDiagnostics(_0x2de3d3) {
  const _0x78b2ae = String(_0x2de3d3 || "");
  try {
    const uRL = new URL(_0x78b2ae, "http://local.invalid");
    if (_0x78b2ae.startsWith("/") || _0x78b2ae.startsWith("http://local.invalid")) {
      return uRL.pathname;
    }
    return "" + uRL.origin + uRL.pathname;
  } catch {
    return _0x78b2ae.split(/[?#]/, 1)[0] || "";
  }
}
function reportRequestFailure({
  fullUrl: _0x3531f6,
  method: _0x476f6e,
  provider: _0x108e52,
  apiErr: _0x483aa4,
  attempt: _0x103215,
  retries: _0x1db159
}) {
  logDiagnosticEvent({
    type: "api.request_failed",
    level: "warn",
    source: "renderer",
    message: _0x483aa4?.message || "API request failed",
    context: {
      method: _0x476f6e,
      url: safeUrlForDiagnostics(_0x3531f6),
      provider: _0x108e52,
      status: _0x483aa4?.status || _0x483aa4?.statusCode || 0,
      errorType: _0x483aa4?.type || _0x483aa4?.name || "",
      retryable: Boolean(_0x483aa4?.retryable),
      attempts: _0x103215 + 1,
      retries: _0x1db159
    },
    stack: _0x483aa4?.stack || ""
  });
}
async function parseResponseBody(response_5c7203, _0x5b7edc) {
  if (_0x5b7edc === "blob") {
    return await response_5c7203.blob();
  }
  if (_0x5b7edc === "text") {
    return await response_5c7203.text();
  }
  if (_0x5b7edc === "auto") {
    const _0x26030b = response_5c7203.headers.get("content-type") || "";
    if (_0x26030b.includes("application/json")) {
      return await response_5c7203.json();
    }
    const _0x3d222c = await response_5c7203.text();
    try {
      return JSON.parse(_0x3d222c);
    } catch {
      return _0x3d222c;
    }
  }
  return await response_5c7203.json();
}
async function parseErrorBody(response_cc7a23) {
  try {
    const _0x1d088f = await response_cc7a23.text();
    try {
      const _0x5c2052 = JSON.parse(_0x1d088f);
      return _0x5c2052;
    } catch {
      return {
        error: _0x1d088f || "HTTP " + response_cc7a23.status
      };
    }
  } catch (error_b94e7d) {
    if (error_b94e7d?.name === "AbortError") {
      throw error_b94e7d;
    }
    return {
      error: "HTTP " + response_cc7a23.status
    };
  }
}
export async function requester(_0x1bee43) {
  const {
    url: url,
    method = "GET",
    headers = {},
    body: body,
    timeout = DEFAULT_TIMEOUT,
    signal: signal,
    retries = 0,
    retryDelay = 600,
    responseType = "auto",
    allow404Null = false,
    provider = "unknown",
    errorParser: errorParser,
    buildUrl = true,
    returnMeta = false
  } = _0x1bee43 || {};
  let _0x4926b1 = url || "";
  if (buildUrl && !isAbsoluteUrl(_0x4926b1)) {
    _0x4926b1 = buildApiUrl(_0x4926b1);
  }
  const _0x168ecd = withDeviceIdHeader(headers, url, provider, buildUrl);
  let _0x2106bd = 0;
  while (true) {
    try {
      return await fetchWithTimeout(_0x4926b1, {
        method: method,
        headers: _0x168ecd,
        body: body
      }, timeout, signal, async response => {
        if (response.status === 404 && allow404Null) {
          if (returnMeta) {
            return {
              data: null,
              status: 404,
              headers: response.headers
            };
          } else {
            return null;
          }
        }
        if (!response.ok) {
          const errorBody = await parseErrorBody(response);
          const _0x18dcd8 = typeof errorParser === "function" ? errorParser(provider, errorBody, response.status) : parseError(provider, errorBody, response.status);
          throw _0x18dcd8 || ApiError.fromHttpStatus(response.status, provider);
        }
        const responseBody = await parseResponseBody(response, responseType);
        if (returnMeta) {
          return {
            data: responseBody,
            status: response.status,
            headers: response.headers
          };
        } else {
          return responseBody;
        }
      });
    } catch (error_198677) {
      const _0x465d20 = error_198677 instanceof ApiError ? error_198677 : parseNetworkError(provider, error_198677, timeout);
      if (shouldRetryError(_0x465d20, _0x2106bd, retries, signal)) {
        _0x2106bd++;
        await sleep(retryDelay * _0x2106bd);
        continue;
      }
      reportRequestFailure({
        fullUrl: _0x4926b1,
        method: method,
        provider: provider,
        apiErr: _0x465d20,
        attempt: _0x2106bd,
        retries: retries
      });
      throw _0x465d20;
    }
  }
}
export function get(_0x39bd6c, _0x5dbda2 = {}) {
  return requester({
    url: _0x39bd6c,
    method: "GET",
    ..._0x5dbda2
  });
}
export function del(_0x59a066, _0x37fba5 = {}) {
  return requester({
    url: _0x59a066,
    method: "DELETE",
    ..._0x37fba5
  });
}
export function post(_0x4cb731, _0x5f1296, _0x4a89f8 = {}) {
  const _0x38973a = {
    ...(_0x4a89f8.headers || {})
  };
  let _0x253095 = _0x5f1296;
  if (_0x5f1296 !== undefined && !(_0x5f1296 instanceof FormData) && !(_0x5f1296 instanceof Blob) && !(_0x5f1296 instanceof ArrayBuffer)) {
    _0x38973a["Content-Type"] = _0x38973a["Content-Type"] || "application/json";
    _0x253095 = typeof _0x5f1296 === "string" ? _0x5f1296 : JSON.stringify(_0x5f1296);
  }
  return requester({
    url: _0x4cb731,
    method: "POST",
    headers: _0x38973a,
    body: _0x253095,
    ..._0x4a89f8
  });
}
