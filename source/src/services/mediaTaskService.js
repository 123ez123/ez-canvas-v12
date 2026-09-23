import AppStoreDefault from "../core/stores/appStore.js";
import { buildCanvasLocalAudioFields, buildCanvasLocalVideoFields, resolveCanvasVideoUrl, normalizeCanvasLocalPath, VIDEO_PROXY_VERSION_V2_1280 } from "./canvasMediaLocalService.js";
import { logDiagnosticEvent } from "./diagnosticsService.js";
import { desktopBridge } from "./desktopBridge.js";
let installed = false;
let pendingUpdateTimer = null;
let lastPendingUpdateFlushAt = 0;
const pendingUpdates = new Map();
const COALESCED_UPDATE_INTERVAL_MS = 250;
const COALESCED_STATUSES = new Set(["waiting", "processing"]);
const TERMINAL_STATUSES = new Set(["complete", "failed", "cancelled"]);
const ACTIVE_TASK_STATUSES = new Set(["waiting", "processing"]);
const SHARED_ASSET_RESULT_TASK_KINDS = new Set(["videoPoster", "videoFirstFrame", "audioWaveform"]);
const PROXY_MIGRATION_TASK_LIST_CACHE_MS = 500;
const VIDEO_PROXY_MIGRATION_PURPOSE = "video-proxy-migration";
const VIDEO_PROXY_MIGRATION_PRIORITY = -100;
const MAX_PENDING_PROXY_MIGRATION_TERMINAL_COUNT = 128;
const videoProxyMigrationUpdateListeners = new Set();
export function createProxyMigrationRequestTracker({
  retryDelayMs = 1000,
  schedule = (_0x42000d, _0x24a20b) => setTimeout(_0x42000d, _0x24a20b),
  maxPendingTerminalCount = MAX_PENDING_PROXY_MIGRATION_TERMINAL_COUNT
} = {}) {
  const set = new Set();
  const map = new Map();
  const map2 = new Map();
  const _0x433106 = Math.max(1, Math.min(MAX_PENDING_PROXY_MIGRATION_TERMINAL_COUNT, Math.trunc(Number(maxPendingTerminalCount) || 0) || MAX_PENDING_PROXY_MIGRATION_TERMINAL_COUNT));
  const _0x789697 = (_0x5e4b4a = {}) => {
    const _0x40eb88 = String(_0x5e4b4a?.taskId || _0x5e4b4a?.id || "").trim();
    const _0x39d423 = map.get(_0x40eb88);
    const _0x21b20c = String(_0x5e4b4a?.status || "").trim().toLowerCase();
    if (!_0x39d423) {
      if (_0x40eb88 && TERMINAL_STATUSES.has(_0x21b20c) && String(_0x5e4b4a?.purpose || "").trim() === VIDEO_PROXY_MIGRATION_PURPOSE) {
        if (map2.has(_0x40eb88)) {
          map2.delete(_0x40eb88);
        }
        while (map2.size >= _0x433106) {
          const value = map2.keys().next().value;
          map2.delete(value);
        }
        map2.set(_0x40eb88, _0x5e4b4a);
      }
      return null;
    }
    map.delete(_0x40eb88);
    if (_0x21b20c === "complete" || _0x21b20c === "cancelled") {
      set.delete(_0x39d423);
      return _0x5e4b4a;
    }
    if (_0x21b20c === "failed") {
      schedule(() => set.delete(_0x39d423), Math.max(0, Number(retryDelayMs) || 0));
    }
    return _0x5e4b4a;
  };
  const _0x159db4 = (_0x2eeb6d = {}, _0x3ec347 = "") => {
    const _0x17d4eb = String(_0x2eeb6d?.taskId || _0x2eeb6d?.id || "").trim();
    const _0x225072 = String(_0x3ec347 || "").trim();
    if (_0x17d4eb && _0x225072) {
      set.add(_0x225072);
      map.set(_0x17d4eb, _0x225072);
    }
    const _0x146ccc = String(_0x2eeb6d?.status || "").trim().toLowerCase();
    const _0x748ffd = map2.get(_0x17d4eb) || null;
    const _0x8ee98b = _0x748ffd || (TERMINAL_STATUSES.has(_0x146ccc) ? _0x2eeb6d : null);
    if (!_0x8ee98b || !_0x17d4eb || !_0x225072) {
      return null;
    }
    map2.delete(_0x17d4eb);
    _0x789697(_0x8ee98b);
    return _0x8ee98b;
  };
  return {
    requestedKeys: set,
    track: _0x159db4,
    release: _0x789697
  };
}
const proxyMigrationRequestTracker = createProxyMigrationRequestTracker();
export function createMediaTaskListCache({
  list: _0x528869,
  ttlMs = PROXY_MIGRATION_TASK_LIST_CACHE_MS,
  now = () => Date.now()
} = {}) {
  let _0x9b2679 = null;
  return {
    async get(_0xffb301 = "") {
      const _0x2721a6 = Number(now()) || 0;
      if (_0x9b2679 && _0x2721a6 - _0x9b2679.createdAt < Math.max(0, Number(ttlMs) || 0) && (_0x9b2679.pending || !_0xffb301 || _0x9b2679.taskIds.has(_0xffb301))) {
        return _0x9b2679.promise;
      }
      const _0x3d83b7 = {
        createdAt: _0x2721a6,
        pending: true,
        taskIds: new Set(_0xffb301 ? [_0xffb301] : []),
        promise: null
      };
      _0x3d83b7.promise = Promise.resolve().then(() => _0x528869?.()).then(_0x2161a1 => {
        const _0xf31ede = Array.isArray(_0x2161a1?.tasks) ? _0x2161a1.tasks : Array.isArray(_0x2161a1) ? _0x2161a1 : [];
        _0xf31ede.forEach(_0x1dde55 => {
          const _0x566bc6 = String(_0x1dde55?.taskId || _0x1dde55?.id || "").trim();
          if (_0x566bc6) {
            _0x3d83b7.taskIds.add(_0x566bc6);
          }
        });
        return _0xf31ede;
      }).catch(_0x25476c => {
        if (_0x9b2679 === _0x3d83b7) {
          _0x9b2679 = null;
        }
        throw _0x25476c;
      }).finally(() => {
        _0x3d83b7.pending = false;
      });
      _0x9b2679 = _0x3d83b7;
      return _0x3d83b7.promise;
    }
  };
}
const mediaTaskListCache = createMediaTaskListCache({
  list: () => desktopBridge.mediaTask.list({
    limit: 500
  })
});
function normalizeStatus(_0x5eb928) {
  return String(_0x5eb928 || "").trim();
}
function buildStatusPatch(response_63b9c1 = {}) {
  const status = normalizeStatus(response_63b9c1.status);
  const _0x1c8164 = {
    mediaTaskId: String(response_63b9c1.taskId || ""),
    mediaTaskKind: String(response_63b9c1.kind || ""),
    mediaTaskStatus: status,
    mediaTaskProgress: Number(response_63b9c1.progress || 0) || 0,
    mediaTaskError: String(response_63b9c1.error || "")
  };
  if (status === "waiting" || status === "processing") {
    _0x1c8164.isGenerating = true;
    _0x1c8164.jobStatus = "running";
    _0x1c8164.jobError = null;
  } else if (status === "complete") {
    _0x1c8164.isGenerating = false;
    _0x1c8164.jobStatus = "success";
    _0x1c8164.jobError = null;
  } else if (status === "failed") {
    _0x1c8164.isGenerating = false;
    _0x1c8164.jobStatus = "error";
    _0x1c8164.jobError = _0x1c8164.mediaTaskError || "Media task failed";
    logDiagnosticEvent({
      type: "generation.media_task_failed",
      level: "error",
      source: "renderer",
      message: _0x1c8164.jobError,
      context: {
        taskId: _0x1c8164.mediaTaskId,
        kind: _0x1c8164.mediaTaskKind,
        nodeId: response_63b9c1.nodeId || "",
        assetId: response_63b9c1.assetId || ""
      }
    });
  } else if (status === "cancelled") {
    _0x1c8164.isGenerating = false;
    _0x1c8164.jobStatus = null;
    _0x1c8164.jobError = null;
  }
  return _0x1c8164;
}
function isVideoProxyMigrationEvent(_0x1c7dbc = {}) {
  return String(_0x1c7dbc?.purpose || "").trim() === VIDEO_PROXY_MIGRATION_PURPOSE;
}
function publishVideoProxyMigrationUpdate(_0x22c14a = {}) {
  if (!isVideoProxyMigrationEvent(_0x22c14a)) {
    return;
  }
  for (const _0x2429ee of videoProxyMigrationUpdateListeners) {
    try {
      _0x2429ee(_0x22c14a);
    } catch (error_34cdca) {
      console.warn("[mediaTaskService] video proxy migration listener failed:", error_34cdca);
    }
  }
}
export function subscribeVideoProxyMigrationUpdates(_0x92dd51) {
  if (typeof _0x92dd51 !== "function") {
    return () => {};
  }
  videoProxyMigrationUpdateListeners.add(_0x92dd51);
  installMediaTaskUpdateListener();
  return () => videoProxyMigrationUpdateListeners.delete(_0x92dd51);
}
export function shouldApplyMediaTaskEventToNode(_0x401d46 = {}, _0x3e642e = {}) {
  const _0x2fb136 = String(_0x3e642e?.taskId || _0x3e642e?.id || "").trim();
  if (!_0x2fb136) {
    return true;
  }
  const _0xf2cdba = String(isVideoProxyMigrationEvent(_0x3e642e) ? _0x401d46?.videoProxyMigrationTaskId : _0x401d46?.mediaTaskId).trim();
  return !_0xf2cdba || _0xf2cdba === _0x2fb136;
}
function buildVideoProxyMigrationStatusPatch(response_492ae4 = {}) {
  const status = normalizeStatus(response_492ae4.status);
  return {
    videoProxyMigrationTaskId: String(response_492ae4.taskId || ""),
    videoProxyMigrationStatus: status,
    videoProxyMigrationError: status === "failed" ? String(response_492ae4.error || "") : ""
  };
}
function shouldClearVideoCapturePreview(_0x57e986 = {}, _0x35acef = {}) {
  const _0x159bef = String(_0x35acef.videoProxyStatus || "").trim().toLowerCase();
  if (_0x159bef !== "generated" && _0x159bef !== "not_required") {
    return false;
  }
  return !!resolveCanvasVideoUrl({
    ..._0x57e986,
    ..._0x35acef
  });
}
function buildResultPatch(_0x22468f = {}, _0x541d74 = {}) {
  const _0x258ec2 = _0x22468f.result && typeof _0x22468f.result === "object" ? _0x22468f.result : {};
  const _0x409643 = String(_0x22468f.kind || "");
  if (!_0x258ec2 || Object.keys(_0x258ec2).length === 0) {
    return {};
  }
  if (_0x409643 === "videoPoster" && isVideoProxyMigrationEvent(_0x22468f)) {
    return buildCanvasLocalVideoFields({
      pendingVideoProxyLocalPath: _0x258ec2.displayLocalPath || "",
      pendingVideoProxyVersion: _0x258ec2.videoProxyVersion || ""
    });
  }
  if (_0x409643 === "videoPoster" || _0x409643 === "videoFirstFrame") {
    const canvasLocalVideoFields = buildCanvasLocalVideoFields({
      ...(_0x409643 === "videoPoster" && _0x258ec2.displayLocalPath ? {
        displayLocalPath: _0x258ec2.displayLocalPath
      } : {}),
      ...(_0x409643 === "videoPoster" ? {
        videoProxyStatus: _0x258ec2.videoProxyStatus || "",
        videoProxyVersion: _0x258ec2.videoProxyVersion || "",
        videoCodec: _0x258ec2.videoCodec || ""
      } : {}),
      posterLocalPath: _0x258ec2.posterLocalPath || _0x258ec2.thumbLocalPath || _0x258ec2.localPath || "",
      thumbUrl: _0x258ec2.posterUrl || _0x258ec2.thumbUrl || _0x258ec2.url || "",
      videoThumbSrc: _0x258ec2.src || ""
    });
    if (_0x409643 === "videoPoster" && shouldClearVideoCapturePreview(_0x541d74, canvasLocalVideoFields)) {
      canvasLocalVideoFields.capturePreviewUrl = "";
    }
    return canvasLocalVideoFields;
  }
  if (_0x409643 === "audioWaveform") {
    return buildCanvasLocalAudioFields({
      waveformLocalPath: _0x258ec2.waveformLocalPath || ""
    });
  }
  return {};
}
function buildMediaTaskUpdatePatch(response_412810 = {}, _0x2c17e3 = {}) {
  return {
    ...(isVideoProxyMigrationEvent(response_412810) ? buildVideoProxyMigrationStatusPatch(response_412810) : buildStatusPatch(response_412810)),
    ...(normalizeStatus(response_412810.status) === "complete" ? buildResultPatch(response_412810, _0x2c17e3) : {})
  };
}
function getUpdateKey(_0x30dbdd = {}) {
  return [String(_0x30dbdd.taskId || ""), String(_0x30dbdd.kind || ""), String(_0x30dbdd.nodeId || ""), String(_0x30dbdd.assetId || "")].join("|");
}
function nowMs() {
  return Number(globalThis.performance?.now?.() || Date.now()) || 0;
}
function flushPendingUpdates() {
  pendingUpdateTimer = null;
  lastPendingUpdateFlushAt = nowMs();
  const _0x4438ea = Array.from(pendingUpdates.values());
  pendingUpdates.clear();
  _0x4438ea.forEach(_0x52fcd2 => {
    try {
      applyMediaTaskUpdate(_0x52fcd2);
    } catch (error_a36daf) {
      console.warn("[mediaTaskService] failed to apply media task update:", error_a36daf);
    }
  });
}
function schedulePendingUpdateFlush() {
  if (pendingUpdateTimer !== null) {
    return;
  }
  const _0x3cf9a9 = nowMs() - lastPendingUpdateFlushAt;
  const _0x1b98ec = Math.max(0, COALESCED_UPDATE_INTERVAL_MS - _0x3cf9a9);
  pendingUpdateTimer = setTimeout(flushPendingUpdates, _0x1b98ec);
}
function handleMediaTaskUpdate(response_1929fd = {}) {
  publishVideoProxyMigrationUpdate(response_1929fd);
  const status = normalizeStatus(response_1929fd.status);
  const updateKey = getUpdateKey(response_1929fd);
  if (TERMINAL_STATUSES.has(status)) {
    const _0x2428b8 = pendingUpdates.get(updateKey);
    if (_0x2428b8) {
      pendingUpdates.delete(updateKey);
    }
    proxyMigrationRequestTracker.release(response_1929fd);
    applyMediaTaskUpdate({
      ...(_0x2428b8 || {}),
      ...response_1929fd
    });
    return;
  }
  if (COALESCED_STATUSES.has(status)) {
    pendingUpdates.set(updateKey, response_1929fd);
    schedulePendingUpdateFlush();
    return;
  }
  applyMediaTaskUpdate(response_1929fd);
}
function resolveMatchingNodeIds(_0x424a36 = {}, _0x9efc6a = {}) {
  const _0x204ab0 = String(_0x9efc6a.nodeId || "").trim();
  const _0x1a1437 = String(_0x9efc6a.assetId || "").trim();
  const _0x2ddd23 = [];
  if (_0x204ab0 && _0x424a36[_0x204ab0]) {
    _0x2ddd23.push(_0x204ab0);
  }
  const _0x50e10a = !_0x204ab0 || String(_0x9efc6a?.status || "").trim().toLowerCase() === "complete" && SHARED_ASSET_RESULT_TASK_KINDS.has(String(_0x9efc6a?.kind || "").trim());
  if (_0x1a1437 && _0x50e10a) {
    Object.values(_0x424a36).forEach(_0x2ca1c1 => {
      if (String(_0x2ca1c1?.assetId || "").trim() !== _0x1a1437) {
        return;
      }
      if (_0x2ca1c1?.id && !_0x2ddd23.includes(_0x2ca1c1.id)) {
        _0x2ddd23.push(_0x2ca1c1.id);
      }
    });
  }
  return _0x2ddd23;
}
function getMatchingNodeIds(_0x275c17 = {}) {
  const _0x276936 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
  return resolveMatchingNodeIds(_0x276936?.nodes || {}, _0x275c17);
}
function applyMediaTaskUpdate(_0x135a40 = {}) {
  const matchingNodeIds = getMatchingNodeIds(_0x135a40);
  if (!matchingNodeIds.length) {
    return;
  }
  const _0x14d4e8 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
  const _0x1fa0a5 = {};
  matchingNodeIds.forEach(_0x559915 => {
    const _0xc1c670 = _0x14d4e8?.nodes?.[_0x559915];
    if (!shouldApplyMediaTaskEventToNode(_0xc1c670, _0x135a40)) {
      return;
    }
    const mediaTaskUpdatePatch = buildMediaTaskUpdatePatch(_0x135a40, _0xc1c670);
    const _0x34659d = Object.entries(mediaTaskUpdatePatch).some(([_0x52288e, _0xb69579]) => _0xc1c670?.[_0x52288e] !== _0xb69579);
    if (_0x34659d) {
      _0x1fa0a5[_0x559915] = mediaTaskUpdatePatch;
    }
  });
  const _0x440abe = Object.keys(_0x1fa0a5);
  if (!_0x440abe.length) {
    return;
  }
  if (typeof AppStoreDefault.updateNodesData === "function" && _0x440abe.length > 1) {
    AppStoreDefault.updateNodesData(_0x1fa0a5);
    return;
  }
  _0x440abe.forEach(_0xe83b52 => AppStoreDefault.updateNodeData(_0xe83b52, _0x1fa0a5[_0xe83b52]));
}
function normalizeProxyPath(_0x578733) {
  return normalizeCanvasLocalPath(_0x578733).replace(/\\/g, "/");
}
function isLegacyProjectImportProxyPath(_0x510212) {
  const proxyPath = normalizeProxyPath(_0x510212);
  return /(?:^|\/)ProjectImports\/[^/]+(?:\/.*)?\.proxy\.mp4$/i.test(proxyPath);
}
export function getLegacyVideoProxyAssetId(_0x2f9925) {
  const proxyPath = normalizeProxyPath(_0x2f9925);
  if (!proxyPath) {
    return "";
  }
  let _0x2f88ec = 0xcbf29ce484222325n;
  for (let _0x427ea2 = 0; _0x427ea2 < proxyPath.length; _0x427ea2 += 1) {
    _0x2f88ec ^= BigInt(proxyPath.charCodeAt(_0x427ea2));
    _0x2f88ec = BigInt.asUintN(64, _0x2f88ec * 0x100000001b3n);
  }
  return "legacy-" + _0x2f88ec.toString(16).padStart(16, "0");
}
export function getLegacyProjectImportVideoProxyMigration(asset = {}) {
  if (String(asset?.type || "").trim().toLowerCase() !== "source-video") {
    return null;
  }
  if (String(asset?.videoProxyVersion || "").trim() === VIDEO_PROXY_VERSION_V2_1280) {
    return null;
  }
  if (String(asset?.pendingVideoProxyVersion || "").trim() === VIDEO_PROXY_VERSION_V2_1280 && normalizeProxyPath(asset?.pendingVideoProxyLocalPath)) {
    return null;
  }
  const _0x350177 = [asset?.originalLocalPath, asset?.localPath, asset?.displayLocalPath, asset?.videoUrl, asset?.src, asset?.url, asset?.resultUrl].map(normalizeProxyPath).find(isLegacyProjectImportProxyPath);
  const _0x317a5f = String(asset?.assetId || "").trim();
  const legacyVideoProxyAssetId = (/^[a-z0-9_-]+$/i.test(_0x317a5f) ? _0x317a5f : "") || getLegacyVideoProxyAssetId(_0x350177);
  const _0x1577c7 = String(asset?.id || "").trim();
  if (!_0x350177 || !legacyVideoProxyAssetId || !_0x1577c7) {
    return null;
  }
  return {
    nodeId: _0x1577c7,
    assetId: legacyVideoProxyAssetId,
    sourceLocalPath: _0x350177,
    hasDisplayLocalPath: !!normalizeProxyPath(asset?.displayLocalPath),
    targetVersion: VIDEO_PROXY_VERSION_V2_1280,
    key: legacyVideoProxyAssetId + "|" + _0x350177 + "|" + VIDEO_PROXY_VERSION_V2_1280
  };
}
export function getVisibleVideoProxyMigration(asset = {}) {
  const legacyProjectImportVideoProxyMigration = getLegacyProjectImportVideoProxyMigration(asset);
  if (legacyProjectImportVideoProxyMigration) {
    return legacyProjectImportVideoProxyMigration;
  }
  if (String(asset?.type || "").trim().toLowerCase() !== "source-video") {
    return null;
  }
  if (String(asset?.videoProxyVersion || "").trim() === VIDEO_PROXY_VERSION_V2_1280) {
    return null;
  }
  const _0x34499e = String(asset?.videoProxyStatus || "").trim().toLowerCase();
  if (_0x34499e !== "processing" && _0x34499e !== "waiting") {
    return null;
  }
  if (normalizeProxyPath(asset?.displayLocalPath)) {
    return null;
  }
  const _0x5ba1d5 = String(asset?.id || "").trim();
  const _0x528d6f = String(asset?.assetId || "").trim();
  const proxyPath = normalizeProxyPath(asset?.originalLocalPath || asset?.localPath || asset?.videoUrl || asset?.src);
  if (!_0x5ba1d5 || !/^[a-z0-9_-]+$/i.test(_0x528d6f) || !proxyPath) {
    return null;
  }
  return {
    nodeId: _0x5ba1d5,
    assetId: _0x528d6f,
    sourceLocalPath: proxyPath,
    hasDisplayLocalPath: false,
    targetVersion: VIDEO_PROXY_VERSION_V2_1280,
    key: _0x528d6f + "|" + proxyPath + "|" + VIDEO_PROXY_VERSION_V2_1280
  };
}
export function isMediaTaskActiveInList(_0x78819f = {}, _0x579ab6 = []) {
  const _0x395208 = String(_0x78819f?.mediaTaskId || "").trim();
  const _0x38dfca = String(_0x78819f?.mediaTaskStatus || "").trim().toLowerCase();
  if (!_0x395208 || !ACTIVE_TASK_STATUSES.has(_0x38dfca)) {
    return false;
  }
  return (Array.isArray(_0x579ab6) ? _0x579ab6 : []).some(_0x487dde => {
    const _0x46148b = String(_0x487dde?.taskId || _0x487dde?.id || "").trim();
    const _0x45e75f = String(_0x487dde?.status || "").trim().toLowerCase();
    return _0x46148b === _0x395208 && ACTIVE_TASK_STATUSES.has(_0x45e75f);
  });
}
async function listMediaTasksCached(_0x1a08b1 = "") {
  return mediaTaskListCache.get(_0x1a08b1);
}
async function enqueueVideoProxyMigration(_0x203178, {
  enqueue = _0x507823 => desktopBridge.mediaTask.enqueue(_0x507823),
  updateNode = (_0x26df40, _0x4c0a06) => AppStoreDefault.updateNodeData(_0x26df40, _0x4c0a06),
  requestTracker = proxyMigrationRequestTracker,
  requestedKeys = requestTracker?.requestedKeys || proxyMigrationRequestTracker.requestedKeys
} = {}) {
  if (!_0x203178 || requestedKeys.has(_0x203178.key)) {
    return null;
  }
  requestedKeys.add(_0x203178.key);
  try {
    const _0x1cd947 = await enqueue({
      kind: "videoPoster",
      purpose: VIDEO_PROXY_MIGRATION_PURPOSE,
      priority: VIDEO_PROXY_MIGRATION_PRIORITY,
      migrationKey: _0x203178.key,
      nodeId: _0x203178.nodeId,
      assetId: _0x203178.assetId,
      src: _0x203178.sourceLocalPath,
      originalLocalPath: _0x203178.sourceLocalPath,
      videoProxyTargetVersion: _0x203178.targetVersion
    });
    if (!_0x1cd947 || typeof _0x1cd947 !== "object") {
      requestedKeys.delete(_0x203178.key);
      return null;
    }
    const _0x41e6a9 = requestTracker?.requestedKeys === requestedKeys && typeof requestTracker?.track === "function" ? requestTracker.track(_0x1cd947, _0x203178.key) : null;
    const _0x1893d8 = _0x41e6a9 ? {
      ..._0x1cd947,
      ..._0x41e6a9
    } : _0x1cd947;
    const response_1d5c4e = {
      ..._0x1893d8,
      purpose: VIDEO_PROXY_MIGRATION_PURPOSE
    };
    const _0x5369a1 = normalizeStatus(response_1d5c4e.status).toLowerCase();
    updateNode(_0x203178.nodeId, {
      ...buildVideoProxyMigrationStatusPatch(response_1d5c4e),
      ...(_0x5369a1 === "complete" ? buildResultPatch(response_1d5c4e) : {}),
      assetId: _0x203178.assetId,
      ...(ACTIVE_TASK_STATUSES.has(_0x5369a1) ? {
        videoProxyStatus: "processing"
      } : {}),
      ...(!_0x203178.hasDisplayLocalPath ? {
        displayLocalPath: _0x203178.sourceLocalPath
      } : {})
    });
    return _0x1893d8 || null;
  } catch (error_4f246b) {
    requestedKeys.delete(_0x203178.key);
    throw error_4f246b;
  }
}
export async function requestVisibleVideoProxyMigration(_0x2deee7) {
  const _0x898d7b = String(_0x2deee7 || "").trim();
  if (!_0x898d7b) {
    return null;
  }
  const _0x30f1d3 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
  const _0x38acc6 = _0x30f1d3?.nodes?.[_0x898d7b];
  const visibleVideoProxyMigration = getVisibleVideoProxyMigration(_0x38acc6);
  if (!visibleVideoProxyMigration) {
    return null;
  }
  if (!getLegacyProjectImportVideoProxyMigration(_0x38acc6)) {
    try {
      if (isMediaTaskActiveInList(_0x38acc6, await listMediaTasksCached(String(_0x38acc6?.mediaTaskId || "").trim()))) {
        return null;
      }
    } catch {
      return null;
    }
  }
  return enqueueVideoProxyMigration(visibleVideoProxyMigration);
}
async function cancelVideoProxyMigrationTaskWithDeps(_0x142b06, {
  cancel = _0x13dd04 => desktopBridge.mediaTask.cancel(_0x13dd04)
} = {}) {
  const _0x5c1f4c = String(_0x142b06 || "").trim();
  if (!_0x5c1f4c) {
    return {
      ok: false,
      error: "Missing media task id"
    };
  }
  return cancel({
    taskId: _0x5c1f4c,
    onlyIfWaiting: true
  });
}
export function cancelVideoProxyMigrationTask(_0x22804c) {
  return cancelVideoProxyMigrationTaskWithDeps(_0x22804c);
}
export function __enqueueVideoProxyMigrationForTest(_0x119924, _0x1db9aa) {
  return enqueueVideoProxyMigration(_0x119924, _0x1db9aa);
}
export function __cancelVideoProxyMigrationTaskForTest(_0x128536, _0x4429ff) {
  return cancelVideoProxyMigrationTaskWithDeps(_0x128536, _0x4429ff);
}
export function __resolveMatchingMediaTaskNodeIdsForTest(_0x168d20, _0x5a2005) {
  return resolveMatchingNodeIds(_0x168d20, _0x5a2005);
}
export function installMediaTaskUpdateListener() {
  if (installed) {
    return;
  }
  installed = true;
  const onUpdate = desktopBridge.mediaTask.onUpdate;
  if (typeof onUpdate === "function") {
    onUpdate(_0x3eb6b5 => {
      try {
        handleMediaTaskUpdate(_0x3eb6b5 || {});
      } catch (error_3c518b) {
        console.warn("[mediaTaskService] failed to apply media task update:", error_3c518b);
      }
    });
  }
}
export function __buildMediaTaskStatusPatchForTest(_0x1d9d8e = {}) {
  return buildStatusPatch(_0x1d9d8e);
}
export function __buildMediaTaskResultPatchForTest(_0x523915 = {}, _0x3c5fd9 = {}) {
  return buildResultPatch(_0x523915, _0x3c5fd9);
}
export function __buildMediaTaskUpdatePatchForTest(_0x31afcc = {}, _0x1933c4 = {}) {
  return buildMediaTaskUpdatePatch(_0x31afcc, _0x1933c4);
}
export function __applyMediaTaskUpdateForTest(_0x2d43dd = {}) {
  return applyMediaTaskUpdate(_0x2d43dd);
}
export function __handleMediaTaskUpdateForTest(_0x2a5d81 = {}) {
  return handleMediaTaskUpdate(_0x2a5d81);
}
