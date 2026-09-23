import { post } from "./requester.js";
import { DEFAULT_APIMART_API_URL } from "../src/modules/providers.js";
import { isConfiguredObjectStorageEnabled, uploadToConfiguredObjectStorage } from "./objectStorageApi.js";
const DEFAULT_APIMART_BASE_URL = DEFAULT_APIMART_API_URL;
const APIMART_UPLOAD_CDN_HOSTS = Object.freeze(["cdn.apimart.ai", "upload.apimart.ai", "cdn.apib.ai", "upload.apib.ai", "cdn.aishuch.com", "upload.aishuch.com"]);
export function normalizeApimartBaseUrl(_0x3e4e6a) {
  return String(_0x3e4e6a || DEFAULT_APIMART_BASE_URL).trim().replace(/\/+$/, "").replace(/\/v1$/i, "");
}
function getBlobType(_0x414d4c, _0x5dcec6) {
  return String(_0x414d4c?.type || _0x5dcec6 || "application/octet-stream").trim();
}
function extensionFromContentType(_0x1030d9, _0x5541be) {
  const _0xb2413e = String(_0x1030d9 || "").toLowerCase();
  const _0xae95a7 = {
    "image/jpeg": "jpg",
    "image/jpg": "jpg",
    "image/png": "png",
    "image/webp": "webp",
    "image/gif": "gif",
    "image/bmp": "bmp"
  };
  return _0xae95a7[_0xb2413e] || String(_0x5541be || "").replace(/^\./, "") || "bin";
}
function isApimartUploadUrl(_0x260e47) {
  try {
    const uRL = new URL(String(_0x260e47 || ""));
    return APIMART_UPLOAD_CDN_HOSTS.includes(uRL.hostname.toLowerCase());
  } catch {
    return false;
  }
}
export function isApimartAssetUrl(_0x6c2892) {
  return /^asset:\/\//i.test(String(_0x6c2892 || "").trim());
}
export function isApimartReusableUrl(_0x539ead) {
  return isApimartAssetUrl(_0x539ead) || isApimartUploadUrl(_0x539ead);
}
async function uploadBlobToApimart(_0x19f562, config = {}) {
  if (!_0x19f562) {
    throw new Error("APIMART 上传文件不能为空");
  }
  if (isConfiguredObjectStorageEnabled()) {
    return await uploadToConfiguredObjectStorage(_0x19f562, config);
  }
  const _0x330a0c = String(config.apiKey || "").trim().replace(/^Bearer\s+/i, "");
  if (!_0x330a0c) {
    throw new Error("APIMART API Key 未配置，无法上传素材");
  }
  const blobType = getBlobType(_0x19f562, config.contentType);
  if (!/^image\//i.test(blobType)) {
    throw new Error("APIMART 仅提供图片上传；视频和音频请使用 RunningHub 上传");
  }
  const _0x5a9004 = extensionFromContentType(blobType, config.fileExtension);
  const formData = new FormData();
  formData.append("file", _0x19f562, config.filename || "upload." + _0x5a9004);
  formData.append("contentType", blobType);
  formData.append("fileExtension", _0x5a9004);
  formData.append("permanent", config.permanent === true ? "1" : "0");
  formData.append("apiKey", _0x330a0c);
  formData.append("apiUrl", normalizeApimartBaseUrl(config.apiUrl));
  const _0x1fa29d = await post("/api/v2/proxy/apimart-upload", formData, {
    provider: "apimart",
    timeout: config.uploadTimeout || 300000
  });
  const cdnUrl = _0x1fa29d?.cdnUrl || _0x1fa29d?.url || "";
  if (!cdnUrl) {
    throw new Error("APIMART 上传返回 URL 为空");
  }
  return String(cdnUrl).trim();
}
export async function uploadImageToApimart(_0x37fc92, _0x2dc29e = {}) {
  return await uploadBlobToApimart(_0x37fc92, {
    ..._0x2dc29e,
    contentType: _0x2dc29e.contentType || getBlobType(_0x37fc92, "image/jpeg"),
    fileExtension: _0x2dc29e.fileExtension || "jpg"
  });
}
export function isApimartUploadedUrl(_0x4128d7) {
  return isApimartUploadUrl(_0x4128d7);
}
