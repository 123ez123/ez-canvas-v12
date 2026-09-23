import { compressImage } from "../src/modules/imageUtils.js";
import { getProviderConfig } from "./configApi.js";
import { post, get } from "./requester.js";
import { resolveImageInputUploadQualityOptions } from "../src/services/imageInputUploadQualityService.js";
import { convertImageBlobToPngBlob, resolveImageMimeType } from "../src/services/imagePngConversionService.js";
import { isApimartReusableUrl, uploadImageToApimart } from "./apimartUploadApi.js";
import { isCustomProviderAssetUploadProvider, isReusableCustomProviderAssetUrl, uploadToCustomProviderAsset } from "./customProviderAssetUploadApi.js";
import { uploadToFreeImageHost } from "./freeImageHostApi.js";
import { isConfiguredObjectStorageEnabled, isConfiguredObjectStoragePublicUrl, OBJECT_STORAGE_UPLOAD_PROVIDER, uploadPublicMediaToConfiguredObjectStorage } from "./objectStorageApi.js";
import { getRunningHubUploadErrorMessage, getRunningHubUploadUrl, hasRunningHubUploadFailureCode } from "./runningHubUploadResponse.js";
function _createLimiter(_0x334e71) {
  let _0x4cd86d = 0;
  const _0x289453 = [];
  return function _0x46a7aa(_0xfec14d) {
    return new Promise((_0x245c99, _0x2a7c3d) => {
      const _0x22bc49 = () => {
        _0x4cd86d++;
        Promise.resolve().then(_0xfec14d).then(_0x3cc25e => {
          _0x4cd86d--;
          if (_0x289453.length && _0x4cd86d < _0x334e71) {
            _0x289453.shift()();
          }
          _0x245c99(_0x3cc25e);
        }, _0x373bc3 => {
          _0x4cd86d--;
          if (_0x289453.length && _0x4cd86d < _0x334e71) {
            _0x289453.shift()();
          }
          _0x2a7c3d(_0x373bc3);
        });
      };
      if (_0x4cd86d < _0x334e71) {
        _0x22bc49();
      } else {
        _0x289453.push(_0x22bc49);
      }
    });
  };
}
const _runLimited = _createLimiter(3);
const _inflight = new Map();
const DEFAULT_IMAGE_UPLOAD_RETRIES = 1;
const DEFAULT_IMAGE_UPLOAD_RETRY_DELAY_MS = 500;
const DEFAULT_IMAGE_UPLOAD_PROVIDER = "freeImageHost";
function sleep(_0x5064b6) {
  const _0x537fb3 = Number(_0x5064b6);
  if (_0x537fb3 > 0) {
    return new Promise(_0x3a9375 => setTimeout(_0x3a9375, _0x537fb3));
  } else {
    return Promise.resolve();
  }
}
function normalizeRetryCount(_0x4c4dbe, _0x18fda9 = DEFAULT_IMAGE_UPLOAD_RETRIES) {
  const _0x3be6ce = Number(_0x4c4dbe);
  if (Number.isFinite(_0x3be6ce) && _0x3be6ce >= 0) {
    return Math.min(5, Math.trunc(_0x3be6ce));
  } else {
    return _0x18fda9;
  }
}
function normalizeDelayMs(_0x590700, _0x26791d = DEFAULT_IMAGE_UPLOAD_RETRY_DELAY_MS) {
  const _0x4f317a = Number(_0x590700);
  if (Number.isFinite(_0x4f317a) && _0x4f317a >= 0) {
    return Math.trunc(_0x4f317a);
  } else {
    return _0x26791d;
  }
}
function getErrorStatus(_0x50650a) {
  const status = _0x50650a?.status ?? _0x50650a?.statusCode ?? _0x50650a?.httpStatus;
  const _0x24d85f = Number(status);
  if (Number.isFinite(_0x24d85f)) {
    return _0x24d85f;
  } else {
    return 0;
  }
}
function isMissingUploadUrlError(_0x27dfa4) {
  const _0x3a3b48 = String(_0x27dfa4?.message || _0x27dfa4 || "");
  return /未返回可用.*(?:URL|链接)/i.test(_0x3a3b48) || /(?:URL|链接).*(?:为空|缺失)/i.test(_0x3a3b48) || /返回格式异常/i.test(_0x3a3b48) || /(?:empty|missing).*(?:url|link)/i.test(_0x3a3b48);
}
function isRetryableImageUploadError(_0x3c3502) {
  if (_0x3c3502?.retryable === true || isMissingUploadUrlError(_0x3c3502)) {
    return true;
  }
  const errorStatus = getErrorStatus(_0x3c3502);
  return errorStatus === 408 || errorStatus === 425 || errorStatus === 429 || errorStatus >= 500;
}
function _buildKey(_0x312fa8, _0x4d4d05, _0x30522b) {
  const {
    compress = true,
    maxDim = 2048,
    quality = 0.9,
    provider = DEFAULT_IMAGE_UPLOAD_PROVIDER,
    preferFree = false,
    apiUrl = "",
    multipartField = "",
    responsePath = "",
    uploadRetries = DEFAULT_IMAGE_UPLOAD_RETRIES,
    retryDelayMs = DEFAULT_IMAGE_UPLOAD_RETRY_DELAY_MS
  } = _0x30522b || {};
  const _0x40dd9b = Math.round(quality * 1000);
  const _0x3d1f28 = _0x4d4d05 ? 1 : 0;
  const _0x16fe96 = compress ? 1 : 0;
  const _0x23df90 = preferFree ? 1 : 0;
  const _0x467799 = _0x30522b?.forceProviderUpload === true ? 1 : 0;
  const _0x563df9 = isConfiguredObjectStorageEnabled() && !_0x467799 ? 1 : 0;
  return [_0x312fa8, provider, _0x16fe96, maxDim, _0x40dd9b, _0x3d1f28, _0x23df90, _0x563df9, _0x467799, apiUrl, multipartField, responsePath, normalizeRetryCount(uploadRetries), normalizeDelayMs(retryDelayMs)].join("|");
}
function _getUploadPromise(_0x4d6a18, _0x2c77b1, _0x596ef7) {
  const _0x2e5b7a = _buildKey(_0x4d6a18, _0x2c77b1, _0x596ef7);
  let _0x20ba92 = _inflight.get(_0x2e5b7a);
  if (!_0x20ba92) {
    _0x20ba92 = _runLimited(() => _processSingle(_0x4d6a18, _0x2c77b1, _0x596ef7));
    _inflight.set(_0x2e5b7a, _0x20ba92);
    _0x20ba92.finally(() => {
      _inflight.delete(_0x2e5b7a);
    }).catch(() => {});
  }
  return _0x20ba92;
}
function isReusableRunningHubUrl(_0x5da6a8, _0xc44fd4 = "") {
  try {
    const hostname = new URL(String(_0x5da6a8 || "").trim()).hostname;
    const hostname2 = new URL(String(_0xc44fd4 || "https://www.runninghub.cn").trim()).hostname;
    return hostname === hostname2;
  } catch {
    return false;
  }
}
function isProviderAssetIdentifier(_0x55d671) {
  return /^asset:\/\//i.test(String(_0x55d671 || "").trim());
}
function guessImageExtension(_0x3280c1, _0x4b155f = "png") {
  try {
    const uRL = new URL(String(_0x3280c1 || "").trim(), "https://local.invalid");
    const _0x41e9b9 = String(uRL.pathname || "").split("/").pop() || "";
    const _0x2db48b = _0x41e9b9.includes(".") ? _0x41e9b9.split(".").pop().toLowerCase() : "";
    if (/^(?:jpe?g|png|webp)$/.test(_0x2db48b)) {
      if (_0x2db48b === "jpeg") {
        return "jpg";
      } else {
        return _0x2db48b;
      }
    }
  } catch {}
  return _0x4b155f;
}
function normalizeImageExtension(_0x59811c) {
  const _0x45dcef = String(_0x59811c || "").trim().toLowerCase().replace(/^\./, "");
  if (_0x45dcef === "jpeg") {
    return "jpg";
  } else {
    return _0x45dcef;
  }
}
function resolveImageExtension(_0x44d48d, _0x14e174) {
  const imageMimeType = resolveImageMimeType(_0x44d48d, _0x14e174);
  return {
    "image/jpeg": "jpg",
    "image/jpg": "jpg",
    "image/png": "png",
    "image/webp": "webp",
    "image/gif": "gif",
    "image/bmp": "bmp",
    "image/x-ms-bmp": "bmp",
    "image/avif": "avif",
    "image/svg+xml": "svg"
  }[imageMimeType] || "";
}
async function normalizeCustomProviderImageBlob(_0x1d8959, _0x39042e, _0x1709aa = {}) {
  if (!isCustomProviderAssetUploadProvider(_0x1709aa.provider)) {
    return _0x1d8959;
  }
  const set = new Set((Array.isArray(_0x1709aa.allowedExtensions) ? _0x1709aa.allowedExtensions : []).map(normalizeImageExtension).filter(Boolean));
  if (!set.size || !set.has("png")) {
    return _0x1d8959;
  }
  const imageExtension = resolveImageExtension(_0x1d8959, _0x39042e);
  if (!imageExtension || set.has(imageExtension)) {
    return _0x1d8959;
  }
  const imageBlobToPngBlob = await convertImageBlobToPngBlob(_0x1d8959);
  if (!imageBlobToPngBlob) {
    throw new Error("中转站素材上传失败：无法将 ." + imageExtension + " 图片转换为支持的 PNG 格式");
  }
  return imageBlobToPngBlob;
}
async function _processSingle(_0x431de5, _0x1d909b, _0x1d4dfa) {
  const {
    compress = true,
    maxDim = 2048,
    quality = 0.9,
    provider = DEFAULT_IMAGE_UPLOAD_PROVIDER,
    fallbackCompressOnError = false,
    fallbackMaxDim = 2048,
    fallbackQuality = 0.9
  } = _0x1d4dfa || {};
  if (isProviderAssetIdentifier(_0x431de5)) {
    return _0x431de5;
  }
  const _0x121f18 = _0x1d4dfa?.forceProviderUpload === true;
  if (!_0x121f18 && isConfiguredObjectStoragePublicUrl(_0x431de5)) {
    return _0x431de5;
  }
  const isConfiguredObjectStorageEnabled2 = isConfiguredObjectStorageEnabled() && !_0x121f18;
  if (!isConfiguredObjectStorageEnabled2 && provider === "runninghub" && isReusableRunningHubUrl(_0x431de5, _0x1d4dfa?.apiUrl)) {
    return _0x431de5;
  }
  if (!isConfiguredObjectStorageEnabled2 && provider === "apimart" && isApimartReusableUrl(_0x431de5)) {
    return _0x431de5;
  }
  const _0x4b62e8 = async _0x1169d0 => {
    if (isConfiguredObjectStorageEnabled2 || provider === OBJECT_STORAGE_UPLOAD_PROVIDER) {
      return await uploadPublicMediaToConfiguredObjectStorage("image", _0x1169d0, {
        ...(_0x1d4dfa || {}),
        fileName: _0x1d4dfa?.filename || _0x1d4dfa?.fileName || "image.png"
      });
    }
    if (provider === "runninghub") {
      return await uploadToRunningHub(_0x1169d0, _0x1d909b, _0x1d4dfa || {});
    }
    if (isCustomProviderAssetUploadProvider(provider)) {
      const customProviderImageBlob = await normalizeCustomProviderImageBlob(_0x1169d0, _0x431de5, _0x1d4dfa);
      return await uploadToCustomProviderAsset(customProviderImageBlob, _0x1d909b, {
        ...(_0x1d4dfa || {}),
        filename: _0x1d4dfa?.filename || "image." + guessImageExtension(_0x431de5)
      });
    }
    if (provider === "apimart") {
      return await uploadImageToApimart(_0x1169d0, {
        ...(_0x1d4dfa || {}),
        apiKey: _0x1d909b
      });
    }
    if (provider === "grsai") {
      return await uploadImageToBed(_0x1169d0, _0x1d909b, {
        ...(_0x1d4dfa || {}),
        preferFree: false
      });
    }
    if (isFreeImageHostProvider(provider)) {
      return await uploadImageToBed(_0x1169d0, "", {
        ...(_0x1d4dfa || {}),
        preferFree: true
      });
    }
    return await uploadImageToBed(_0x1169d0, "", {
      ...(_0x1d4dfa || {}),
      preferFree: true
    });
  };
  const _0xf642cd = async _0x15357b => {
    const retryCount = normalizeRetryCount(_0x1d4dfa?.uploadRetries);
    const delayMs = normalizeDelayMs(_0x1d4dfa?.retryDelayMs);
    for (let _0x2cd5ba = 0;; _0x2cd5ba++) {
      try {
        const _0x1cc525 = String((await _0x4b62e8(_0x15357b)) || "").trim();
        if (!_0x1cc525) {
          const error = new Error(provider + " 图片上传失败: 未返回可用文件 URL，请重试");
          error.retryable = true;
          throw error;
        }
        return _0x1cc525;
      } catch (error_25e98c) {
        if (_0x2cd5ba >= retryCount || !isRetryableImageUploadError(error_25e98c)) {
          throw error_25e98c;
        }
        await sleep(delayMs * (_0x2cd5ba + 1));
      }
    }
  };
  if (compress) {
    let _0x382520;
    try {
      _0x382520 = await compressImage(_0x431de5, maxDim, quality);
    } catch (error_18b3bb) {
      _0x382520 = await get(_0x431de5, {
        provider: "remote",
        buildUrl: false,
        responseType: "blob"
      });
    }
    return await _0xf642cd(_0x382520);
  }
  if (fallbackCompressOnError) {
    try {
      const _0xbe0a63 = await get(_0x431de5, {
        provider: "remote",
        buildUrl: false,
        responseType: "blob"
      });
      return await _0xf642cd(_0xbe0a63);
    } catch (error_27e3af) {
      const _0xaed5a1 = await compressImage(_0x431de5, fallbackMaxDim, fallbackQuality);
      return await _0xf642cd(_0xaed5a1);
    }
  }
  const _0x888ae6 = await get(_0x431de5, {
    provider: "remote",
    buildUrl: false,
    responseType: "blob"
  });
  return await _0xf642cd(_0x888ae6);
}
async function uploadToTelegraph(_0x28ce9a) {
  const formData = new FormData();
  formData.append("file", _0x28ce9a, "image.png");
  const _0x10d9cd = "https://telegra.ph/upload";
  const _0x112e79 = "/api/v2/proxy/upload?apiUrl=" + encodeURIComponent(_0x10d9cd);
  const _0x11c295 = await post(_0x112e79, formData, {
    provider: "telegraph"
  });
  if (Array.isArray(_0x11c295) && _0x11c295[0]?.src) {
    return "https://telegra.ph" + _0x11c295[0].src;
  }
  throw new Error("Telegraph 返回格式异常");
}
function isFreeImageHostProvider(_0x28b341) {
  const _0x186d32 = String(_0x28b341 || "").trim();
  const _0x5805ba = _0x186d32.toLowerCase().replace(/[\s_-]+/g, "");
  return _0x186d32 === "免费图床" || _0x5805ba === "freeimagehost";
}
async function uploadToQiniu(_0x5068d4, _0x275b6b) {
  const _0x325356 = {
    "Content-Type": "application/json"
  };
  if (_0x275b6b) {
    _0x325356.Authorization = "Bearer " + _0x275b6b;
  }
  const _0x59b7e4 = await post(getProviderConfig("grsai").apiUrl.replace(/\/v1\/?$/i, "") + "/client/resource/newUploadTokenZH", {
    sux: "png"
  }, {
    provider: "grsai",
    buildUrl: false,
    headers: _0x325356
  });
  if (!_0x59b7e4.data) {
    throw new Error("GRSAI 返回了无效的上传凭证");
  }
  const {
    token: token,
    key: key,
    url: url,
    domain: domain
  } = _0x59b7e4.data;
  const formData = new FormData();
  formData.append("token", token);
  formData.append("key", key);
  formData.append("file", _0x5068d4, "image.png");
  await post(url, formData, {
    provider: "qiniu",
    buildUrl: false
  });
  return domain + "/" + key;
}
export async function uploadImageToBed(_0x51f2ae, _0x5c3909, _0x5d8e45 = {}) {
  const {
    preferFree = false
  } = _0x5d8e45;
  if (isConfiguredObjectStorageEnabled()) {
    return await uploadPublicMediaToConfiguredObjectStorage("image", _0x51f2ae, _0x5d8e45);
  }
  if (!preferFree && _0x5c3909) {
    try {
      return await uploadToQiniu(_0x51f2ae, _0x5c3909);
    } catch {
      return await uploadToTelegraph(_0x51f2ae);
    }
  }
  try {
    return await uploadToFreeImageHost(_0x51f2ae, _0x5d8e45);
  } catch (error_5e284f) {
    try {
      return await uploadToTelegraph(_0x51f2ae);
    } catch (error_169f3f) {
      throw new Error("免费图床上传失败：" + (error_169f3f?.message || error_5e284f?.message || "未知错误"));
    }
  }
}
export async function uploadToRunningHub(_0x25ac51, _0x17f46c, _0x5d0ce1 = {}) {
  if (isConfiguredObjectStorageEnabled()) {
    return await uploadPublicMediaToConfiguredObjectStorage("image", _0x25ac51, _0x5d0ce1);
  }
  if (!_0x17f46c) {
    throw new Error("RunningHUB API Key 未配置，无法上传图片");
  }
  const _0x18c041 = String(_0x5d0ce1?.apiUrl || "https://www.runninghub.cn").trim().replace(/\/+$/, "");
  const _0x4f3f9f = _0x18c041 + "/openapi/v2/media/upload/binary";
  const _0x1e5deb = "/api/v2/proxy/upload?apiUrl=" + encodeURIComponent(_0x4f3f9f);
  const formData = new FormData();
  formData.append("file", _0x25ac51, "image.png");
  const _0xc1b892 = await post(_0x1e5deb, formData, {
    headers: {
      Authorization: "Bearer " + _0x17f46c
    },
    provider: "runninghub"
  });
  if (hasRunningHubUploadFailureCode(_0xc1b892)) {
    throw new Error("RunningHUB 上传失败: " + getRunningHubUploadErrorMessage(_0xc1b892));
  }
  const runningHubUploadUrl = getRunningHubUploadUrl(_0xc1b892);
  if (!runningHubUploadUrl) {
    throw new Error("RunningHUB 上传失败: 未返回可用文件 URL，请重试");
  }
  return runningHubUploadUrl;
}
async function _processInputImagesOrdered(_0x4f3c10, _0x37fafe, _0x293eb0 = {}) {
  const _0x2e2366 = _0x293eb0?.applyInputQualityProfile === true ? resolveImageInputUploadQualityOptions(_0x293eb0) : _0x293eb0 || {};
  const {
    compress = true,
    maxDim = 2048,
    quality = 0.9,
    provider = DEFAULT_IMAGE_UPLOAD_PROVIDER
  } = _0x2e2366;
  if (!_0x4f3c10 || _0x4f3c10.length === 0) {
    return [];
  }
  const _0x530508 = {
    ..._0x2e2366,
    compress: compress,
    maxDim: maxDim,
    quality: quality,
    provider: provider
  };
  const _0x5090e4 = _0x530508.strictUpload === true;
  const _0x23a59c = _0x530508.forceProviderUpload === true;
  const isConfiguredObjectStorageEnabled2 = isConfiguredObjectStorageEnabled() && !_0x23a59c;
  const _0x5118b3 = new Array(_0x4f3c10.length).fill("");
  const _0x1a1b4f = [];
  for (let _0x26f0c8 = 0; _0x26f0c8 < _0x4f3c10.length; _0x26f0c8++) {
    const _0x4c341f = String(_0x4f3c10[_0x26f0c8] || "").trim();
    if (!_0x4c341f) {
      continue;
    }
    if (isProviderAssetIdentifier(_0x4c341f)) {
      _0x5118b3[_0x26f0c8] = _0x4c341f;
      continue;
    }
    if (!_0x23a59c && isConfiguredObjectStoragePublicUrl(_0x4c341f)) {
      _0x5118b3[_0x26f0c8] = _0x4c341f;
      continue;
    }
    if (!isConfiguredObjectStorageEnabled2 && provider === "runninghub" && isReusableRunningHubUrl(_0x4c341f, _0x530508.apiUrl)) {
      _0x5118b3[_0x26f0c8] = _0x4c341f;
      continue;
    }
    if (!isConfiguredObjectStorageEnabled2 && provider === "apimart" && isApimartReusableUrl(_0x4c341f)) {
      _0x5118b3[_0x26f0c8] = _0x4c341f;
      continue;
    }
    if (!isConfiguredObjectStorageEnabled2 && isCustomProviderAssetUploadProvider(provider) && isReusableCustomProviderAssetUrl(_0x4c341f, _0x530508.apiUrl)) {
      _0x5118b3[_0x26f0c8] = _0x4c341f;
      continue;
    }
    const _0x376bb9 = _getUploadPromise(_0x4c341f, _0x37fafe, _0x530508);
    const _0x6043fd = _0x376bb9.then(_0x25da8e => {
      _0x5118b3[_0x26f0c8] = String(_0x25da8e || "").trim();
    });
    _0x1a1b4f.push(_0x5090e4 ? _0x6043fd : _0x6043fd.catch(() => {
      _0x5118b3[_0x26f0c8] = "";
    }));
  }
  if (_0x1a1b4f.length > 0) {
    if (_0x5090e4) {
      await Promise.all(_0x1a1b4f);
    } else {
      await Promise.allSettled(_0x1a1b4f);
    }
  }
  return _0x5118b3;
}
export async function processInputImages(_0x1b082f, _0x22daf5, _0x5c0e03 = {}) {
  const _0x3c5523 = await _processInputImagesOrdered(_0x1b082f, _0x22daf5, {
    ..._0x5c0e03,
    strictUpload: _0x5c0e03.strictUpload !== false
  });
  return _0x3c5523.filter(Boolean);
}
export async function processInputImagesPreserveOrder(_0xb666b7, _0x356d93, _0x21aab8 = {}) {
  return await _processInputImagesOrdered(_0xb666b7, _0x356d93, _0x21aab8);
}
