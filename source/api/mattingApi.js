import { get, post } from "./requester.js";
const DEFAULT_LONG_TIMEOUT = 300000;
export async function prepareSam3Matting(_0x528cc7, options = {}) {
  await post("/api/v2/matting/sam3/prepare", _0x528cc7 || {}, {
    provider: "local",
    signal: options.signal,
    timeout: options.timeout ?? DEFAULT_LONG_TIMEOUT
  });
  return true;
}
export async function fetchSam3RuntimeInfo(options = {}) {
  return await get("/api/v2/matting/sam3/info", {
    provider: "local",
    signal: options.signal,
    timeout: options.timeout
  });
}
export async function segmentSam3Raw(_0x1e7e34, options = {}) {
  try {
    const _0x2e29c9 = await post("/api/v2/matting/sam3/segment_raw", _0x1e7e34 || {}, {
      provider: "local",
      signal: options.signal,
      timeout: options.timeout ?? DEFAULT_LONG_TIMEOUT,
      responseType: "blob",
      returnMeta: true
    });
    return {
      blob: _0x2e29c9?.data || null,
      status: Number(_0x2e29c9?.status) || 0,
      headers: _0x2e29c9?.headers || null,
      contentType: String(_0x2e29c9?.headers?.get("Content-Type") || _0x2e29c9?.headers?.get("content-type") || ""),
      maskWidth: Number(_0x2e29c9?.headers?.get("X-Mask-Width") || _0x2e29c9?.headers?.get("x-mask-width") || NaN),
      maskHeight: Number(_0x2e29c9?.headers?.get("X-Mask-Height") || _0x2e29c9?.headers?.get("x-mask-height") || NaN)
    };
  } catch (error_2a7cf6) {
    if (Number(error_2a7cf6?.status) === 404) {
      return null;
    }
    throw error_2a7cf6;
  }
}
export async function segmentSam3(_0x141a89, options = {}) {
  return await post("/api/v2/matting/sam3/segment", _0x141a89 || {}, {
    provider: "local",
    signal: options.signal,
    timeout: options.timeout ?? DEFAULT_LONG_TIMEOUT
  });
}
