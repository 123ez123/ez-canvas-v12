import { buildApiUrl } from "./apiBase.js";
import { get, post, del, requester } from "./requester.js";
import { normalizeLocalPath } from "../src/utils/localMediaPath.js";
import { assertLocalAssetUploadSize, parseLocalAssetUploadError } from "./localAssetUploadPolicy.js";
const WORKFLOWS_FALLBACK_USER_FILE = "/api/v2/user/workflows.json";
const ASSET_CATEGORIES_USER_FILE = "/api/v2/user/asset-categories.json";
const PROJECT_FILE_EXTENSION_RE = /\.(?:aicanvas|json)$/i;
const _saveOutputFromUrlInflight = new Map();
const _saveOutputFromUrlCache = new Map();
const SAVE_OUTPUT_FROM_URL_CACHE_LIMIT = 500;
export const SAVE_OUTPUT_FROM_URL_TIMEOUT_MS = 300000;
export const ASSET_STAGE_UPLOAD_TIMEOUT_MS = 1800000;
const _localMediaStatInflight = new Map();
const _localMediaStatCache = new Map();
const LOCAL_MEDIA_EXISTS_CACHE_LIMIT = 1000;
const LOCAL_MEDIA_EXISTS_TRUE_CACHE_TTL_MS = 30000;
const LOCAL_MEDIA_EXISTS_FALSE_CACHE_TTL_MS = 3000;
function isLocalRelativeUrl(_0x33bf0b) {
  const _0x1c5ce9 = String(_0x33bf0b || "").trim();
  return _0x1c5ce9.startsWith("/") && !_0x1c5ce9.startsWith("//");
}
function normalizePositiveTimeoutMs(_0x4e6db4, _0x123f3c) {
  const _0x3ca3f4 = Number(_0x4e6db4);
  if (Number.isFinite(_0x3ca3f4) && _0x3ca3f4 > 0) {
    return _0x3ca3f4;
  } else {
    return _0x123f3c;
  }
}
function _rememberSavedOutput(_0x1cc5e6, _0x312e09) {
  if (!_0x1cc5e6 || !_0x312e09 || typeof _0x312e09 !== "object") {
    return;
  }
  _saveOutputFromUrlCache.set(_0x1cc5e6, _0x312e09);
  if (_saveOutputFromUrlCache.size > SAVE_OUTPUT_FROM_URL_CACHE_LIMIT) {
    const value = _saveOutputFromUrlCache.keys().next().value;
    if (value) {
      _saveOutputFromUrlCache.delete(value);
    }
  }
}
function _collectNormalizedLocalPaths(_0xd502e9) {
  const set = new Set();
  for (const _0x8b2a66 of Array.isArray(_0xd502e9) ? _0xd502e9 : []) {
    const localPath = normalizeLocalPath(_0x8b2a66);
    if (localPath) {
      set.add(localPath);
    }
  }
  return set;
}
function _evictSavedOutputCacheByLocalPaths(_0x329a3a) {
  const _0xe48b45 = _collectNormalizedLocalPaths(_0x329a3a);
  if (_0xe48b45.size === 0) {
    return;
  }
  for (const [_0x4d5049, _0x5a0845] of _saveOutputFromUrlCache.entries()) {
    const localPath = normalizeLocalPath(_0x5a0845?.localPath || _0x5a0845?.path || _0x5a0845?.url);
    if (localPath && _0xe48b45.has(localPath)) {
      _saveOutputFromUrlCache.delete(_0x4d5049);
    }
  }
}
function _evictLocalMediaExistsCacheByLocalPaths(_0x35fe3f) {
  const _0x3eae5a = _collectNormalizedLocalPaths(_0x35fe3f);
  for (const _0x2225b7 of _0x3eae5a) {
    const _0x556a93 = _localPathToStaticRequestPath(_0x2225b7);
    if (_0x556a93) {
      _localMediaStatCache.delete(_0x556a93);
    }
  }
}
function _readLocalMediaStatCache(_0x1724bc) {
  const _0x3d20b8 = _localMediaStatCache.get(_0x1724bc);
  if (!_0x3d20b8) {
    return undefined;
  }
  if (Number(_0x3d20b8.expiresAt || 0) <= Date.now()) {
    _localMediaStatCache.delete(_0x1724bc);
    return undefined;
  }
  return _0x3d20b8.stat;
}
function _rememberLocalMediaStat(_0x43c91c, _0x4e295d) {
  if (!_0x43c91c) {
    return;
  }
  const _0x51b3eb = {
    exists: _0x4e295d?.exists === true,
    sizeBytes: Number.isSafeInteger(Number(_0x4e295d?.sizeBytes)) && Number(_0x4e295d.sizeBytes) >= 0 ? Number(_0x4e295d.sizeBytes) : 0,
    contentType: String(_0x4e295d?.contentType || "").trim(),
    lastModified: String(_0x4e295d?.lastModified || "").trim()
  };
  const _0x52ce82 = _0x51b3eb.exists ? LOCAL_MEDIA_EXISTS_TRUE_CACHE_TTL_MS : LOCAL_MEDIA_EXISTS_FALSE_CACHE_TTL_MS;
  _localMediaStatCache.set(_0x43c91c, {
    stat: _0x51b3eb,
    expiresAt: Date.now() + _0x52ce82
  });
  if (_localMediaStatCache.size > LOCAL_MEDIA_EXISTS_CACHE_LIMIT) {
    const value = _localMediaStatCache.keys().next().value;
    if (value) {
      _localMediaStatCache.delete(value);
    }
  }
  return _0x51b3eb;
}
function _normalizeProjectFilename(_0x59d409) {
  const _0x24b782 = String(_0x59d409 || "").trim();
  if (!_0x24b782) {
    return "default_v2_project.aicanvas";
  }
  if (PROJECT_FILE_EXTENSION_RE.test(_0x24b782)) {
    return _0x24b782;
  } else {
    return _0x24b782 + ".aicanvas";
  }
}
function _normalizeLegacyProjectFilename(_0x3be800) {
  const _0x5815ec = String(_0x3be800 || "").trim();
  if (!_0x5815ec) {
    return "default_v2_project.json";
  }
  if (PROJECT_FILE_EXTENSION_RE.test(_0x5815ec)) {
    return _0x5815ec;
  } else {
    return _0x5815ec + ".json";
  }
}
function _isNotFoundError(_0x59c2e1) {
  return Number(_0x59c2e1?.status) === 404 || /not found/i.test(String(_0x59c2e1?.message || ""));
}
function _extractWorkflowItems(_0x4af6ce) {
  if (Array.isArray(_0x4af6ce)) {
    return _0x4af6ce;
  }
  if (_0x4af6ce && typeof _0x4af6ce === "object" && Array.isArray(_0x4af6ce.items)) {
    return _0x4af6ce.items;
  }
  return [];
}
function _upsertWorkflowItems(_0x4cccda, _0x13277b) {
  const _0xce2ef6 = Array.isArray(_0x4cccda) ? [..._0x4cccda] : [];
  const _0x580f0b = String(_0x13277b?.id || "").trim();
  if (!_0x580f0b) {
    return _0xce2ef6;
  }
  const index = _0xce2ef6.findIndex(_0x5c97f4 => String(_0x5c97f4?.id || "").trim() === _0x580f0b);
  if (index >= 0) {
    _0xce2ef6[index] = {
      ..._0xce2ef6[index],
      ...(_0x13277b || {})
    };
  } else {
    _0xce2ef6.unshift(_0x13277b);
  }
  _0xce2ef6.sort((_0x237401, _0x6492d8) => Number(_0x6492d8?.updatedAt || 0) - Number(_0x237401?.updatedAt || 0));
  return _0xce2ef6;
}
export async function fetchV2ProjectFromServer(_0x3fdd19) {
  const _0x331c6c = _normalizeProjectFilename(_0x3fdd19);
  const _0x498121 = "/api/v2/projects/" + encodeURIComponent(_0x331c6c);
  const _0x4c7924 = await get(_0x498121, {
    allow404Null: true,
    provider: "local"
  });
  if (_0x4c7924 || PROJECT_FILE_EXTENSION_RE.test(String(_0x3fdd19 || ""))) {
    return _0x4c7924;
  }
  const _0x55d3c4 = _normalizeLegacyProjectFilename(_0x3fdd19);
  if (_0x55d3c4 !== _0x331c6c) {
    return await get("/api/v2/projects/" + encodeURIComponent(_0x55d3c4), {
      allow404Null: true,
      provider: "local"
    });
  }
  return _0x4c7924;
}
export async function saveV2ProjectToServer(_0x4fdbaf) {
  const _0x392cbf = await post("/api/v2/projects/save", _0x4fdbaf || {}, {
    provider: "local"
  });
  return _0x392cbf;
}
export async function fetchV2ProjectsFromServer() {
  const _0xdadfcc = await get("/api/v2/projects", {
    provider: "local"
  });
  if (Array.isArray(_0xdadfcc)) {
    return _0xdadfcc;
  } else {
    return [];
  }
}
export async function deleteV2ProjectFromServer(_0x4273b2) {
  const _0x2a804b = _normalizeProjectFilename(_0x4273b2);
  try {
    await del("/api/v2/projects/" + encodeURIComponent(_0x2a804b), {
      provider: "local"
    });
    return true;
  } catch {
    const _0x1b52bc = _normalizeLegacyProjectFilename(_0x4273b2);
    if (!PROJECT_FILE_EXTENSION_RE.test(String(_0x4273b2 || "")) && _0x1b52bc !== _0x2a804b) {
      try {
        await del("/api/v2/projects/" + encodeURIComponent(_0x1b52bc), {
          provider: "local"
        });
        return true;
      } catch {
        return false;
      }
    }
    return false;
  }
}
export async function renameV2ProjectOnServer(_0x535b01, _0x1cc162) {
  const _0x153bcc = String(_0x1cc162 || "").trim();
  if (!_0x153bcc) {
    return {
      success: false
    };
  }
  const _0x18102f = _normalizeProjectFilename(_0x535b01);
  return await requester({
    url: "/api/v2/projects/" + encodeURIComponent(_0x18102f),
    method: "PATCH",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({
      name: _0x153bcc
    }),
    provider: "local"
  });
}
export async function fetchAssetsFromServer(_0x46a0ff = {}) {
  try {
    const uRLSearchParams = new URLSearchParams();
    for (const [_0x4d5248, _0x3bc09b] of Object.entries(_0x46a0ff || {})) {
      if (_0x3bc09b === undefined || _0x3bc09b === null || _0x3bc09b === "") {
        continue;
      }
      uRLSearchParams.set(_0x4d5248, String(_0x3bc09b));
    }
    const _0x283f7c = uRLSearchParams.toString() ? "?" + uRLSearchParams.toString() : "";
    const _0x197b0f = await get("/api/v2/assets" + _0x283f7c, {
      provider: "local"
    });
    if (Array.isArray(_0x197b0f)) {
      return _0x197b0f;
    }
    if (_0x197b0f && typeof _0x197b0f === "object" && Array.isArray(_0x197b0f.items)) {
      return _0x197b0f;
    }
    return [];
  } catch {
    if (_0x46a0ff && Object.keys(_0x46a0ff).length > 0) {
      return {
        items: [],
        total: 0,
        nextOffset: null,
        hasMore: false
      };
    } else {
      return [];
    }
  }
}
export async function fetchOutputFilesFromServer(_0xe3ad6 = {}) {
  try {
    const uRLSearchParams = new URLSearchParams();
    for (const [_0x3220f8, _0x49d148] of Object.entries(_0xe3ad6 || {})) {
      if (_0x49d148 === undefined || _0x49d148 === null || _0x49d148 === "") {
        continue;
      }
      uRLSearchParams.set(_0x3220f8, String(_0x49d148));
    }
    const _0x5dcedf = uRLSearchParams.toString() ? "?" + uRLSearchParams.toString() : "";
    const _0x5f14c0 = await get("/api/v2/output-files" + _0x5dcedf, {
      provider: "local"
    });
    if (_0x5f14c0 && typeof _0x5f14c0 === "object") {
      return _0x5f14c0;
    } else {
      return {
        items: []
      };
    }
  } catch {
    return {
      items: []
    };
  }
}
export async function deleteOutputFilesFromServer(_0x59487e = {}) {
  const _0x23c065 = await post("/api/v2/output-files/delete", _0x59487e || {}, {
    provider: "local"
  });
  const _0x131d12 = [...(Array.isArray(_0x59487e?.localPaths) ? _0x59487e.localPaths : []), ...(Array.isArray(_0x23c065?.deleted) ? _0x23c065.deleted : []), ...(Array.isArray(_0x23c065?.deletedDerivatives) ? _0x23c065.deletedDerivatives : []), ...(Array.isArray(_0x23c065?.missing) ? _0x23c065.missing : [])];
  _evictSavedOutputCacheByLocalPaths(_0x131d12);
  _evictLocalMediaExistsCacheByLocalPaths(_0x131d12);
  return _0x23c065;
}
export async function saveOutputVideoThumbnailToServer(_0x30690f = {}) {
  return await post("/api/v2/output-files/video-thumbnail", _0x30690f || {}, {
    provider: "local"
  });
}
export async function saveAssetToServer(_0x2fd0fb) {
  const _0xd61533 = await post("/api/v2/assets/save", _0x2fd0fb || {}, {
    provider: "local"
  });
  return _0xd61533;
}
export async function deleteAssetFromServer(_0x1d9d49) {
  const _0x1e71cb = _0x1d9d49 + ".json";
  try {
    await del("/api/v2/assets/" + encodeURIComponent(_0x1e71cb), {
      provider: "local"
    });
    return true;
  } catch {
    return false;
  }
}
export async function fetchAssetCategorySettingsFromServer() {
  try {
    const _0x256dee = await get(ASSET_CATEGORIES_USER_FILE, {
      provider: "local"
    });
    if (Array.isArray(_0x256dee)) {
      return {
        categories: _0x256dee,
        displayNames: {},
        parents: {}
      };
    }
    if (_0x256dee && typeof _0x256dee === "object") {
      const _0x3d7357 = Array.isArray(_0x256dee.categories) ? _0x256dee.categories : Array.isArray(_0x256dee.items) ? _0x256dee.items : [];
      const _0x51c54b = _0x256dee.displayNames && typeof _0x256dee.displayNames === "object" ? _0x256dee.displayNames : {};
      const _0x12be99 = _0x256dee.parents && typeof _0x256dee.parents === "object" ? _0x256dee.parents : {};
      return {
        categories: _0x3d7357,
        displayNames: _0x51c54b,
        parents: _0x12be99
      };
    }
    return {
      categories: [],
      displayNames: {},
      parents: {}
    };
  } catch {
    return {
      categories: [],
      displayNames: {},
      parents: {}
    };
  }
}
export async function fetchAssetCategoriesFromServer() {
  const assetCategorySettingsFromServer = await fetchAssetCategorySettingsFromServer();
  return assetCategorySettingsFromServer.categories;
}
export async function saveAssetCategoriesToServer(_0x111658 = [], {
  displayNames = {},
  parents = {}
} = {}) {
  const _0x10bcaf = Array.isArray(_0x111658) ? _0x111658 : [];
  const _0x4405f2 = displayNames && typeof displayNames === "object" ? displayNames : {};
  const _0x592406 = parents && typeof parents === "object" ? parents : {};
  const _0x227e34 = await post(ASSET_CATEGORIES_USER_FILE, {
    version: 3,
    categories: _0x10bcaf,
    displayNames: _0x4405f2,
    parents: _0x592406
  }, {
    provider: "local"
  });
  return _0x227e34;
}
export async function saveAssetThumbToServer(_0x5d73a0) {
  const _0x3c0927 = String(_0x5d73a0?.assetId ?? _0x5d73a0?.id ?? "").trim();
  const _0x57264b = String(_0x5d73a0?.dataUrl || "");
  if (!_0x3c0927) {
    throw new Error("保存资产缩略图失败: 缺少 assetId");
  }
  if (!_0x57264b.startsWith("data:image/")) {
    throw new Error("保存资产缩略图失败: dataUrl 非法");
  }
  const _0xa21d1f = await post("/api/v2/assets/thumb/save", {
    ...(_0x5d73a0 || {}),
    assetId: _0x3c0927
  }, {
    provider: "local"
  });
  return _0xa21d1f;
}
export async function fetchWorkflowsFromServer() {
  try {
    const _0x30d3e6 = await get("/api/v2/workflows", {
      provider: "local"
    });
    if (Array.isArray(_0x30d3e6)) {
      return _0x30d3e6;
    } else {
      return [];
    }
  } catch (error_32d6a1) {
    if (!_isNotFoundError(error_32d6a1)) {
      return [];
    }
    try {
      const _0x2c9ad8 = await get(WORKFLOWS_FALLBACK_USER_FILE, {
        provider: "local"
      });
      return _extractWorkflowItems(_0x2c9ad8);
    } catch {
      return [];
    }
  }
}
async function deleteWorkflowFromFallbackFile(_0x4b05d4) {
  const _0x6a6a9d = await get(WORKFLOWS_FALLBACK_USER_FILE, {
    provider: "local"
  }).catch(() => ({}));
  const _0x4a1d5a = String(_0x4b05d4 || "").trim();
  const _0x44f16f = _extractWorkflowItems(_0x6a6a9d).filter(_0x4a7995 => String(_0x4a7995?.id || "").trim() !== _0x4a1d5a);
  await post(WORKFLOWS_FALLBACK_USER_FILE, {
    items: _0x44f16f
  }, {
    provider: "local"
  });
  return true;
}
async function saveWorkflowToFallbackFile(_0x131be9) {
  const _0x2a790c = await get(WORKFLOWS_FALLBACK_USER_FILE, {
    provider: "local"
  }).catch(() => ({}));
  const _0x11782f = _upsertWorkflowItems(_extractWorkflowItems(_0x2a790c), _0x131be9 || {});
  await post(WORKFLOWS_FALLBACK_USER_FILE, {
    items: _0x11782f
  }, {
    provider: "local"
  });
  return {
    success: true,
    id: _0x131be9?.id
  };
}
export async function saveWorkflowToServer(_0x23718c) {
  try {
    const _0x2a3165 = await post("/api/v2/workflows/save", _0x23718c || {}, {
      provider: "local"
    });
    return _0x2a3165;
  } catch (error_20316c) {
    if (!_isNotFoundError(error_20316c)) {
      throw error_20316c;
    }
    return await saveWorkflowToFallbackFile(_0x23718c);
  }
}
export async function deleteWorkflowFromServer(_0x4592b2) {
  const _0x129d4b = String(_0x4592b2 || "").trim();
  if (!_0x129d4b) {
    return false;
  }
  const _0x529e9a = _0x129d4b + ".json";
  try {
    await del("/api/v2/workflows/" + encodeURIComponent(_0x529e9a), {
      provider: "local"
    });
    return true;
  } catch (error_59b533) {
    if (!_isNotFoundError(error_59b533)) {
      return false;
    }
    try {
      return await deleteWorkflowFromFallbackFile(_0x129d4b);
    } catch {
      return false;
    }
  }
}
export async function saveWorkflowThumbToServer(_0xc9f87d) {
  const _0x4d983d = String(_0xc9f87d?.workflowId ?? _0xc9f87d?.id ?? "").trim();
  const _0x13054d = String(_0xc9f87d?.dataUrl || "");
  if (!_0x4d983d) {
    throw new Error("保存工作流封面失败: 缺少 workflowId");
  }
  if (!_0x13054d.startsWith("data:image/")) {
    throw new Error("保存工作流封面失败: dataUrl 非法");
  }
  try {
    const _0x203b8f = await post("/api/v2/workflows/thumb/save", {
      ...(_0xc9f87d || {}),
      workflowId: _0x4d983d
    }, {
      provider: "local"
    });
    return _0x203b8f;
  } catch (error_17e6c0) {
    if (!_isNotFoundError(error_17e6c0)) {
      throw error_17e6c0;
    }
    return {
      success: true,
      url: _0x13054d,
      localPath: _0x13054d,
      filename: _0x4d983d + "_cover.inline"
    };
  }
}
export async function uploadFileToServer(_0x1a278d) {
  assertLocalAssetUploadSize(_0x1a278d);
  const _0x2c6ec3 = _0x1a278d?.name ? String(_0x1a278d.name) : "file";
  const formData = new FormData();
  formData.append("file", _0x1a278d, _0x2c6ec3);
  const _0x5657c7 = await post("/api/upload?filename=" + encodeURIComponent(_0x2c6ec3), formData, {
    provider: "local",
    timeout: ASSET_STAGE_UPLOAD_TIMEOUT_MS,
    errorParser: parseLocalAssetUploadError
  });
  return _0x5657c7;
}
export async function stageAssetUploadToServer(_0x31c5c0) {
  assertLocalAssetUploadSize(_0x31c5c0);
  const _0x30d9d4 = _0x31c5c0?.name ? String(_0x31c5c0.name) : "file";
  return await post("/api/v2/assets/stage?filename=" + encodeURIComponent(_0x30d9d4), _0x31c5c0, {
    provider: "local",
    timeout: ASSET_STAGE_UPLOAD_TIMEOUT_MS,
    retries: 0,
    headers: {
      "Content-Type": "application/octet-stream"
    },
    errorParser: parseLocalAssetUploadError
  });
}
export async function discardStagedAssetUploadToServer(_0x406340) {
  const _0x1dadd2 = String(_0x406340 || "").trim().toLowerCase();
  if (!/^[a-f0-9]{32}$/.test(_0x1dadd2)) {
    return {
      success: false,
      removed: false
    };
  }
  return await post("/api/v2/assets/stage/discard", {
    stageId: _0x1dadd2
  }, {
    provider: "local",
    timeout: 30000,
    retries: 0
  });
}
export async function fetchRemoteBlob(_0x721128, options = {}) {
  const _0x503e05 = String(_0x721128 || "").trim();
  const isLocalRelativeUrl2 = isLocalRelativeUrl(_0x503e05);
  const _0x1fd0b7 = await get(_0x503e05, {
    provider: isLocalRelativeUrl2 ? "local" : "remote",
    buildUrl: isLocalRelativeUrl2,
    responseType: "blob",
    signal: options?.signal,
    timeout: options?.timeout
  });
  return _0x1fd0b7;
}
export async function saveOutputToServer(_0x487863, _0x1d3b0c = {}) {
  const _0x6985f2 = String(_0x1d3b0c?.ext || "").trim().toLowerCase() || "bin";
  const _0x2bb2f9 = String(_0x1d3b0c?.subDir || "").trim();
  const _0x464538 = String(_0x1d3b0c?.kind || "").trim();
  const uRLSearchParams = new URLSearchParams({
    ext: _0x6985f2
  });
  if (_0x2bb2f9) {
    uRLSearchParams.set("subDir", _0x2bb2f9);
  }
  if (_0x464538) {
    uRLSearchParams.set("kind", _0x464538);
  }
  const _0x10efef = await post("/api/v2/save_output?" + uRLSearchParams.toString(), _0x487863, {
    provider: "local",
    headers: {
      "Content-Type": "application/octet-stream"
    }
  });
  return _0x10efef;
}
export async function saveOutputFromUrlToServer(_0x5dc9b3) {
  const _0x204251 = String(_0x5dc9b3?.url || "").trim();
  if (!_0x204251) {
    throw new Error("保存到 output 失败: 缺少 url");
  }
  const _0x24011c = String(_0x5dc9b3?.dedupeKey || (_0x5dc9b3?.taskKey ? _0x5dc9b3.taskKey + ":" + _0x204251 : _0x204251)).trim();
  const _0x2670c6 = _0x24011c || _0x204251;
  if (_saveOutputFromUrlCache.has(_0x2670c6)) {
    return _saveOutputFromUrlCache.get(_0x2670c6);
  }
  if (_saveOutputFromUrlInflight.has(_0x2670c6)) {
    return _saveOutputFromUrlInflight.get(_0x2670c6);
  }
  const _0x550853 = {
    url: _0x204251,
    ext: _0x5dc9b3?.ext,
    maxBytes: _0x5dc9b3?.maxBytes,
    dedupeKey: _0x24011c
  };
  const positiveTimeoutMs = normalizePositiveTimeoutMs(_0x5dc9b3?.timeoutMs ?? _0x5dc9b3?.timeout, SAVE_OUTPUT_FROM_URL_TIMEOUT_MS);
  const _0x4165be = post("/api/v2/save_output_from_url", _0x550853, {
    provider: "local",
    timeout: positiveTimeoutMs
  }).then(_0x4fe972 => {
    _rememberSavedOutput(_0x2670c6, _0x4fe972);
    return _0x4fe972;
  });
  _saveOutputFromUrlInflight.set(_0x2670c6, _0x4165be);
  _0x4165be.finally(() => {
    if (_saveOutputFromUrlInflight.get(_0x2670c6) === _0x4165be) {
      _saveOutputFromUrlInflight.delete(_0x2670c6);
    }
  }).catch(() => {});
  return _0x4165be;
}
export async function cropGridTilesToServer(_0x241a72 = {}) {
  const _0x2b55a2 = String(_0x241a72?.localPath || _0x241a72?.path || "").trim();
  if (!_0x2b55a2) {
    throw new Error("宫格裁切失败: 缺少 localPath");
  }
  const _0x5e92c5 = Math.round(Number(_0x241a72?.cols) || 0);
  const _0x41756e = Math.round(Number(_0x241a72?.rows) || 0);
  if (_0x5e92c5 <= 0 || _0x41756e <= 0) {
    throw new Error("宫格裁切失败: 网格尺寸非法");
  }
  const _0x47b9f0 = {
    localPath: _0x2b55a2,
    cols: _0x5e92c5,
    rows: _0x41756e,
    ext: String(_0x241a72?.ext || "jpg").trim().toLowerCase() || "jpg",
    quality: Number(_0x241a72?.quality || 85)
  };
  const _0x52864f = String(_0x241a72?.subDir || "").trim();
  if (_0x52864f) {
    _0x47b9f0.subDir = _0x52864f;
  }
  const _0x9b3ffe = await post("/api/v2/grid_tiles/crop", _0x47b9f0, {
    provider: "local"
  });
  return _0x9b3ffe;
}
export async function ensureImageDerivativesToServer(_0x4bc857) {
  const _0x3ff72c = String(_0x4bc857?.localPath || _0x4bc857?.path || "").trim();
  if (!_0x3ff72c) {
    throw new Error("生成图片派生文件失败: 缺少 localPath");
  }
  const _0x72f480 = await post("/api/v2/images/derivatives/ensure", {
    localPath: _0x3ff72c
  }, {
    provider: "local"
  });
  return _0x72f480;
}
function _localPathToStaticRequestPath(_0x483ce3) {
  const localPath = normalizeLocalPath(_0x483ce3);
  if (!localPath) {
    return "";
  }
  return "/" + localPath.split("/").map(encodeURIComponent).join("/");
}
export async function statLocalMediaOnServer(_0x45abbc) {
  const _0x2e96d7 = typeof _0x45abbc === "string" ? _0x45abbc : String(_0x45abbc?.localPath || _0x45abbc?.path || "").trim();
  const _0xcdf4fd = _localPathToStaticRequestPath(_0x2e96d7);
  if (!_0xcdf4fd) {
    return {
      exists: false,
      sizeBytes: 0,
      contentType: "",
      lastModified: ""
    };
  }
  const _0x562dcb = _readLocalMediaStatCache(_0xcdf4fd);
  if (_0x562dcb !== undefined) {
    return _0x562dcb;
  }
  if (_localMediaStatInflight.has(_0xcdf4fd)) {
    return await _localMediaStatInflight.get(_0xcdf4fd);
  }
  const _0x44b53c = requester({
    url: _0xcdf4fd,
    method: "HEAD",
    provider: "local",
    responseType: "text",
    allow404Null: true,
    returnMeta: true,
    timeout: 10000
  }).then(_0x5847df => {
    const _0xaf6a10 = Number(_0x5847df?.status || 0);
    const _0x19b172 = _0xaf6a10 >= 200 && _0xaf6a10 < 400;
    const _0x344ebe = Number(_0x5847df?.headers?.get?.("content-length") || 0);
    return _rememberLocalMediaStat(_0xcdf4fd, {
      exists: _0x19b172,
      sizeBytes: _0x19b172 && Number.isSafeInteger(_0x344ebe) && _0x344ebe >= 0 ? _0x344ebe : 0,
      contentType: _0x19b172 ? String(_0x5847df?.headers?.get?.("content-type") || "").trim() : "",
      lastModified: _0x19b172 ? String(_0x5847df?.headers?.get?.("last-modified") || "").trim() : ""
    });
  }).catch(() => {
    return _rememberLocalMediaStat(_0xcdf4fd, {
      exists: false,
      sizeBytes: 0,
      contentType: "",
      lastModified: ""
    });
  });
  _localMediaStatInflight.set(_0xcdf4fd, _0x44b53c);
  _0x44b53c.finally(() => {
    if (_localMediaStatInflight.get(_0xcdf4fd) === _0x44b53c) {
      _localMediaStatInflight.delete(_0xcdf4fd);
    }
  }).catch(() => {});
  return await _0x44b53c;
}
export async function checkLocalMediaExistsOnServer(_0x1b7589) {
  const _0x35b4b0 = await statLocalMediaOnServer(_0x1b7589);
  return _0x35b4b0.exists === true;
}
