import { buildApiUrl, fetchWithTimeout } from "./apiBase.js";
export const BINGHUO_MODEL_CATALOG_PATH = "/api/v2/model-catalog?provider=binghuo";
export class ModelCatalogApiError extends Error {
  constructor(_0xb1597a, {
    status = 0,
    cause: _0x2bacdc
  } = {}) {
    super(String(_0xb1597a || "模型目录请求失败"), _0x2bacdc ? {
      cause: _0x2bacdc
    } : undefined);
    this.name = "ModelCatalogApiError";
    this.status = Number(status) || 0;
  }
}
function normalizeIdentity(_0x1239fd) {
  return String(_0x1239fd || "").trim();
}
function readResponseHeader(_0x13ed7e, _0x9f18ef) {
  return String(_0x13ed7e?.headers?.get?.(_0x9f18ef) || "").trim();
}
async function readErrorMessage(response_2777ed) {
  try {
    const _0x5e3eaa = await response_2777ed.text();
    if (!_0x5e3eaa) {
      return "HTTP " + response_2777ed.status;
    }
    try {
      const _0x2b8426 = JSON.parse(_0x5e3eaa);
      return String(_0x2b8426?.message || _0x2b8426?.error || _0x5e3eaa).trim();
    } catch {
      return _0x5e3eaa.trim();
    }
  } catch {
    return "HTTP " + (response_2777ed?.status || 0);
  }
}
export async function fetchBinghuoModelCatalog({
  installId: _0x2b128b,
  deviceId: _0x3dcb98,
  etag = "",
  timeout = 15000
} = {}) {
  const identity = normalizeIdentity(_0x2b128b);
  const identity2 = normalizeIdentity(_0x3dcb98);
  if (!identity || !identity2) {
    throw new ModelCatalogApiError("缺少模型目录授权主体信息");
  }
  const _0x416620 = {
    Accept: "application/json",
    "Cache-Control": "no-cache",
    "X-AIC-Install-Id": identity,
    "X-AIC-Device-Id": identity2
  };
  const _0x194376 = String(etag || "").trim();
  if (_0x194376) {
    _0x416620["If-None-Match"] = _0x194376;
  }
  let response_395f39;
  try {
    response_395f39 = await fetchWithTimeout(buildApiUrl(BINGHUO_MODEL_CATALOG_PATH), {
      method: "GET",
      headers: _0x416620
    }, timeout);
  } catch (error_1178b0) {
    throw new ModelCatalogApiError(error_1178b0?.name === "AbortError" ? "模型目录请求超时" : error_1178b0?.message, {
      cause: error_1178b0
    });
  }
  const _0x37ec79 = {
    httpStatus: Number(response_395f39.status) || 0,
    etag: readResponseHeader(response_395f39, "ETag"),
    cacheControl: readResponseHeader(response_395f39, "Cache-Control"),
    lastModified: readResponseHeader(response_395f39, "Last-Modified")
  };
  if (response_395f39.status === 304) {
    return {
      status: "not-modified",
      bundle: null,
      ..._0x37ec79
    };
  }
  if (!response_395f39.ok) {
    throw new ModelCatalogApiError(await readErrorMessage(response_395f39), {
      status: response_395f39.status
    });
  }
  let _0x1ac709;
  try {
    _0x1ac709 = await response_395f39.json();
  } catch (error_28c4bc) {
    throw new ModelCatalogApiError("模型目录响应不是有效 JSON", {
      status: response_395f39.status,
      cause: error_28c4bc
    });
  }
  return {
    status: "ok",
    bundle: _0x1ac709,
    ..._0x37ec79
  };
}
