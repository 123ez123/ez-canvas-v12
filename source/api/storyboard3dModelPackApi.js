import { buildApiUrl, fetchWithTimeoutWithSignal, get, post } from "./apiBase.js";
const MODEL_PACK_API = "/api/v2/storyboard3d/model-pack";
const MODEL_PACK_ASSET_PREFIX = "/data/assets/storyboard3d-model-pack/";
function normalizeText(_0x452913) {
  return String(_0x452913 || "").trim();
}
function normalizeInstallProgress(_0x469e83) {
  const _0x189bc3 = _0x469e83 && typeof _0x469e83 === "object" ? _0x469e83 : {};
  const _0x521b61 = Math.max(0, Number(_0x189bc3.downloadedBytes) || 0);
  const _0x45fedd = Math.max(0, Number(_0x189bc3.totalBytes) || 0);
  const _0x3ef020 = _0x45fedd > 0 ? _0x521b61 / _0x45fedd * 100 : 0;
  return {
    state: normalizeText(_0x189bc3.state),
    downloadedBytes: _0x521b61,
    totalBytes: _0x45fedd,
    percent: Math.min(100, Math.max(0, Number(_0x189bc3.percent) || _0x3ef020)),
    currentSource: normalizeText(_0x189bc3.currentSource),
    completedSources: Math.max(0, Math.floor(Number(_0x189bc3.completedSources) || 0)),
    totalSources: Math.max(0, Math.floor(Number(_0x189bc3.totalSources) || 0)),
    message: normalizeText(_0x189bc3.message)
  };
}
function normalizeStatus(_0x7ccd04) {
  const _0x406034 = _0x7ccd04 && typeof _0x7ccd04 === "object" ? _0x7ccd04 : {};
  return {
    success: _0x406034.success !== false,
    installed: _0x406034.installed === true,
    packId: normalizeText(_0x406034.packId),
    version: normalizeText(_0x406034.version),
    requiredVersion: normalizeText(_0x406034.requiredVersion),
    downloadBytes: Math.max(0, Number(_0x406034.downloadBytes) || 0),
    assetCount: Math.max(0, Math.floor(Number(_0x406034.assetCount) || 0)),
    assets: Array.isArray(_0x406034.assets) ? _0x406034.assets.map(_0x2f0fd4 => ({
      ..._0x2f0fd4
    })) : [],
    installProgress: normalizeInstallProgress(_0x406034.installProgress)
  };
}
function unwrap(_0x4c3735, _0x2b1b0d) {
  if (!_0x4c3735?.success) {
    throw new Error(_0x4c3735?.error || _0x2b1b0d);
  }
  const data = _0x4c3735.data;
  if (!data || typeof data !== "object") {
    throw new Error(_0x2b1b0d);
  }
  if (data.success === false) {
    throw new Error(data.error?.message || data.error || _0x2b1b0d);
  }
  return normalizeStatus(data);
}
export async function getStoryboard3DModelPackStatus() {
  return unwrap(await get(MODEL_PACK_API + "/status", 30000), "无法读取 3D 模型包状态。");
}
export async function installStoryboard3DModelPack() {
  return unwrap(await post(MODEL_PACK_API + "/install", {}, 900000), "3D 模型包安装失败。");
}
export async function fetchStoryboard3DModelPackAssetFile(_0x4fe19b, {
  signal: _0x508ca4
} = {}) {
  const text = normalizeText(_0x4fe19b?.url || _0x4fe19b?.source?.url);
  if (!text.startsWith(MODEL_PACK_ASSET_PREFIX)) {
    throw new Error("模型包资产地址无效。");
  }
  const withTimeoutWithSignal = await fetchWithTimeoutWithSignal(buildApiUrl(text), {
    method: "GET"
  }, 120000, _0x508ca4);
  if (!withTimeoutWithSignal.ok) {
    throw new Error("模型包资产下载失败：HTTP " + withTimeoutWithSignal.status);
  }
  const _0x2651d6 = await withTimeoutWithSignal.blob();
  const _0x2d9cfc = text.split("?")[0];
  const _0x1eb7ef = decodeURIComponent(_0x2d9cfc.slice(_0x2d9cfc.lastIndexOf("/") + 1)) || "asset." + (normalizeText(_0x4fe19b?.format) || "obj");
  const type = withTimeoutWithSignal.headers?.get?.("content-type") || _0x2651d6.type || "application/octet-stream";
  if (typeof File === "function") {
    return new File([_0x2651d6], _0x1eb7ef, {
      type: type
    });
  }
  const blob = new Blob([_0x2651d6], {
    type: type
  });
  Object.defineProperty(blob, "name", {
    value: _0x1eb7ef
  });
  return blob;
}
