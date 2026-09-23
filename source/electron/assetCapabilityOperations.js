import { createHash, randomBytes } from "node:crypto";
import { createReadStream, existsSync, mkdirSync, realpathSync, renameSync, rmSync, statSync, writeFileSync } from "node:fs";
import NodePathDefault from "node:path";
import { createAssetDerivativeScheduler } from "./assetDerivativeScheduler.js";
import { createAssetIndexCoordinator } from "./assetIndexCoordinator.js";
import { readAssetIndexFile, writeAssetIndexFile } from "./assetIndexFileStore.js";
import { getExistingAssetOriginalFilename, materializeAssetOriginal } from "./assetOriginalStore.js";
import { createKeyedOperationQueue } from "./keyedOperationQueue.js";
import { VIDEO_PLAYBACK_PROXY_VERSION, getVideoPlaybackProxyFilename, isCurrentVideoPlaybackProxyLocalPath, needsBrowserVideoProxy } from "./videoPlaybackProxy.js";
const ASSET_MEDIA_TASK_FIELDS = Object.freeze(["mediaTaskId", "mediaTaskKind", "mediaTaskStatus", "mediaTaskProgress", "mediaTaskError"]);
function requireFunction(_0x575d59, _0x16bc0c) {
  if (typeof _0x575d59 !== "function") {
    throw new TypeError(_0x16bc0c + " must be a function");
  }
  return _0x575d59;
}
function sanitizeUploadFilename(_0x401cd1) {
  const _0x232be7 = NodePathDefault.basename(String(_0x401cd1 || "upload"));
  return _0x232be7.replace(/[\\/:*?"<>|]/g, "_").trim() || "upload";
}
function getSafeOriginalExtension(_0x5bf820, _0x11deae = "") {
  const _0x2aa8f3 = NodePathDefault.extname(sanitizeUploadFilename(_0x5bf820)).toLowerCase();
  if (_0x2aa8f3 && _0x2aa8f3.length <= 12) {
    return _0x2aa8f3;
  }
  const _0x155913 = String(_0x11deae || "").split(";")[0].trim().toLowerCase();
  const _0x12b9d0 = {
    "image/png": ".png",
    "image/jpeg": ".jpg",
    "image/webp": ".webp",
    "image/gif": ".gif",
    "image/bmp": ".bmp",
    "image/avif": ".avif",
    "video/mp4": ".mp4",
    "video/webm": ".webm",
    "video/quicktime": ".mov",
    "audio/mpeg": ".mp3",
    "audio/mp3": ".mp3",
    "audio/wav": ".wav",
    "audio/x-wav": ".wav",
    "audio/mp4": ".m4a",
    "audio/x-m4a": ".m4a",
    "audio/aac": ".aac",
    "audio/ogg": ".ogg",
    "audio/flac": ".flac",
    "audio/webm": ".webm"
  };
  return _0x12b9d0[_0x155913] || ".bin";
}
function classifyAssetKind(_0x3df497 = "", _0x933de9 = "") {
  const _0x180118 = String(_0x933de9 || "").split(";")[0].trim().toLowerCase();
  if (_0x180118.startsWith("image/")) {
    return "image";
  }
  if (_0x180118.startsWith("video/")) {
    return "video";
  }
  if (_0x180118.startsWith("audio/")) {
    return "audio";
  }
  const _0xc641e7 = NodePathDefault.extname(String(_0x3df497 || "")).toLowerCase();
  if (/\.(?:png|jpe?g|webp|gif|bmp|avif|svg)$/i.test(_0xc641e7)) {
    return "image";
  }
  if (/\.(?:mp4|webm|mov|m4v|avi|mkv)$/i.test(_0xc641e7)) {
    return "video";
  }
  if (/\.(?:mp3|wav|m4a|aac|ogg|flac|opus|webm)$/i.test(_0xc641e7)) {
    return "audio";
  }
  return "file";
}
function hashBuffer(_0x20c5c3) {
  return createHash("sha256").update(_0x20c5c3).digest("hex");
}
async function hashFileSha256(_0x28eaec) {
  return await new Promise((_0x18ff9e, _0x20349e) => {
    const hash = createHash("sha256");
    const readStream = createReadStream(_0x28eaec);
    readStream.on("data", _0x2223b7 => hash.update(_0x2223b7));
    readStream.once("error", _0x20349e);
    readStream.once("end", () => _0x18ff9e(hash.digest("hex")));
  });
}
function bufferFromImportPayload(_0x5a4001 = {}) {
  const bytes = _0x5a4001?.bytes;
  if (!bytes) {
    return null;
  }
  if (Buffer.isBuffer(bytes)) {
    return bytes;
  }
  if (bytes instanceof ArrayBuffer) {
    return Buffer.from(bytes);
  }
  if (ArrayBuffer.isView(bytes)) {
    return Buffer.from(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  }
  if (Array.isArray(bytes)) {
    return Buffer.from(bytes);
  }
  return null;
}
function resizeImageToMaxEdge(_0xa51cfe, _0x198a4b) {
  const size = _0xa51cfe.getSize();
  const _0x32566b = Number(size.width) || 0;
  const _0x1a668d = Number(size.height) || 0;
  if (_0x32566b <= 0 || _0x1a668d <= 0) {
    return null;
  }
  const _0x182aea = Math.max(_0x32566b, _0x1a668d);
  if (_0x182aea <= _0x198a4b) {
    return _0xa51cfe;
  }
  const _0x37bd74 = _0x198a4b / _0x182aea;
  return _0xa51cfe.resize({
    width: Math.max(1, Math.round(_0x32566b * _0x37bd74)),
    height: Math.max(1, Math.round(_0x1a668d * _0x37bd74)),
    quality: "best"
  });
}
function writeImageDerivativeAtomically(_0x3aca7f, _0x4c7e60) {
  const _0x15e206 = _0x3aca7f + "." + randomBytes(8).toString("hex") + ".tmp";
  try {
    writeFileSync(_0x15e206, _0x4c7e60);
    renameSync(_0x15e206, _0x3aca7f);
  } finally {
    rmSync(_0x15e206, {
      force: true
    });
  }
}
function preserveLatestAssetFields(_0x1a0ff9, _0x2dfb50, _0x21b6da) {
  for (const _0x3c9570 of _0x21b6da) {
    if (Object.prototype.hasOwnProperty.call(_0x2dfb50, _0x3c9570)) {
      _0x1a0ff9[_0x3c9570] = _0x2dfb50[_0x3c9570];
    }
  }
}
export function buildAssetCapabilityResponse(asset, {
  reused = false,
  derivativeStatus = ""
} = {}) {
  const _0x337c1a = asset.kind === "image" || asset.kind === "video" ? asset.displayLocalPath || asset.originalLocalPath : asset.originalLocalPath;
  return {
    success: true,
    assetId: asset.assetId,
    assetRevision: Math.max(0, Math.trunc(Number(asset.assetRevision || 0)) || 0),
    assetUpdatedAt: asset.updatedAt || "",
    reused: !!reused,
    kind: asset.kind,
    url: _0x337c1a ? "/" + _0x337c1a : "",
    localPath: asset.originalLocalPath || "",
    originalLocalPath: asset.originalLocalPath || "",
    displayLocalPath: asset.displayLocalPath || "",
    thumbLocalPath: asset.thumbLocalPath || asset.posterLocalPath || "",
    posterLocalPath: asset.posterLocalPath || "",
    waveformLocalPath: asset.waveformLocalPath || "",
    filename: asset.originalName || asset.filename || "",
    storedFilename: NodePathDefault.basename(asset.originalLocalPath || ""),
    size: Number(asset.size || 0),
    type: asset.mimeType || "",
    derivativeStatus: derivativeStatus || asset.status || "",
    status: asset.status || "",
    mediaTaskId: asset.mediaTaskId || "",
    mediaTaskKind: asset.mediaTaskKind || "",
    mediaTaskStatus: asset.mediaTaskStatus || "",
    mediaTaskProgress: Number(asset.mediaTaskProgress || 0) || 0,
    mediaTaskError: asset.mediaTaskError || "",
    videoProxyStatus: asset.videoProxyStatus || "",
    videoProxyVersion: asset.videoProxyVersion || "",
    videoCodec: asset.videoCodec || "",
    videoWidth: Number(asset.videoWidth || asset.width || 0) || 0,
    videoHeight: Number(asset.videoHeight || asset.height || 0) || 0,
    videoDuration: Number(asset.videoDuration || 0) || 0,
    videoFps: Number(asset.videoFps || 0) || 0,
    width: Number(asset.width || asset.videoWidth || 0) || 0,
    height: Number(asset.height || asset.videoHeight || 0) || 0,
    originalUrl: asset.originalLocalPath ? "/" + asset.originalLocalPath : "",
    displayUrl: asset.displayLocalPath ? "/" + asset.displayLocalPath : "",
    thumbUrl: asset.thumbLocalPath ? "/" + asset.thumbLocalPath : asset.posterLocalPath ? "/" + asset.posterLocalPath : "",
    posterUrl: asset.posterLocalPath ? "/" + asset.posterLocalPath : "",
    waveformUrl: asset.waveformLocalPath ? "/" + asset.waveformLocalPath : ""
  };
}
export function createAssetCapabilityOperations({
  getAssetsDir: _0x114bc6,
  getMediaTaskQueue: _0x1e4d95,
  createImageFromPath: _0x60ab78,
  createImageDerivatives = null,
  probeVideoPlaybackInfo: _0x56091e,
  publishAssetUpdate = () => {},
  shouldBufferAssetUpdates = () => false,
  isImportLoggingEnabled = () => false,
  now = Date.now,
  createRandomHex = _0x1fa0a1 => randomBytes(_0x1fa0a1).toString("hex"),
  logInfo = (..._0x47621c) => console.log(..._0x47621c),
  logWarning = (..._0xfbcaf8) => console.warn(..._0xfbcaf8)
} = {}) {
  const _0x44959a = requireFunction(_0x114bc6, "getAssetsDir");
  const _0x472819 = requireFunction(_0x1e4d95, "getMediaTaskQueue");
  const _0x5f3366 = requireFunction(_0x60ab78, "createImageFromPath");
  const _0x5ce842 = requireFunction(_0x56091e, "probeVideoPlaybackInfo");
  const _0x5d735f = requireFunction(now, "now");
  const keyedOperationQueue = createKeyedOperationQueue();
  const _0x54a665 = [];
  function _0x1a5c6b(..._0xce448a) {
    return ["data", "assets", ..._0xce448a].filter(Boolean).join("/").replace(/\\/g, "/");
  }
  function _0x3937d3() {
    return NodePathDefault.join(_0x44959a(), "original");
  }
  function _0x229077() {
    return NodePathDefault.join(_0x44959a(), "assets.index.json");
  }
  function _0x13ab71() {
    return readAssetIndexFile(_0x229077());
  }
  function _0x32988e(_0x3eab35) {
    writeAssetIndexFile(_0x229077(), _0x3eab35);
  }
  const assetIndexCoordinator = createAssetIndexCoordinator({
    readIndex: _0x13ab71,
    writeIndex: _0x32988e,
    now: () => new Date(_0x5d735f()).toISOString()
  });
  function _0x464516(_0x50e7f5) {
    const _0x148a6c = NodePathDefault.join(_0x44959a(), "derived", "video");
    const videoPlaybackProxyFilename = getVideoPlaybackProxyFilename(_0x50e7f5);
    return {
      proxyAbs: NodePathDefault.join(_0x148a6c, videoPlaybackProxyFilename)
    };
  }
  function _0x28d00f(_0x582b78 = {}) {
    if (_0x582b78.videoProxyVersion !== VIDEO_PLAYBACK_PROXY_VERSION) {
      return false;
    }
    if (!isCurrentVideoPlaybackProxyLocalPath(_0x582b78.displayLocalPath, _0x582b78.assetId)) {
      return false;
    }
    const {
      proxyAbs: proxyAbs
    } = _0x464516(_0x582b78.assetId);
    try {
      return existsSync(proxyAbs) && statSync(proxyAbs).size > 0;
    } catch {
      return false;
    }
  }
  function _0x42d7d9(_0x4b05d0 = {}) {
    if (_0x4b05d0.kind !== "video") {
      return false;
    }
    if (!_0x4b05d0.posterLocalPath) {
      return false;
    }
    if (_0x4b05d0.videoProxyStatus === "not_required") {
      return true;
    }
    return _0x28d00f(_0x4b05d0);
  }
  function _0xa15584(_0x53f171, _0x2b7665) {
    const _0x9d5d8c = _0x53f171 || {};
    const response_4f550f = {
      ..._0x9d5d8c,
      ..._0x2b7665,
      createdAt: _0x9d5d8c.createdAt || _0x2b7665.createdAt
    };
    if (_0x9d5d8c.mediaTaskId) {
      preserveLatestAssetFields(response_4f550f, _0x9d5d8c, ASSET_MEDIA_TASK_FIELDS);
    }
    if (response_4f550f.kind === "video") {
      if (_0x9d5d8c.posterLocalPath) {
        response_4f550f.posterLocalPath = _0x9d5d8c.posterLocalPath;
      }
      if (_0x9d5d8c.thumbLocalPath) {
        response_4f550f.thumbLocalPath = _0x9d5d8c.thumbLocalPath;
      }
      if (_0x28d00f(_0x9d5d8c)) {
        preserveLatestAssetFields(response_4f550f, _0x9d5d8c, ["displayLocalPath", "videoProxyStatus", "videoProxyVersion"]);
      }
      response_4f550f.status = _0x42d7d9(response_4f550f) ? "ready" : "processing";
      if (response_4f550f.status === "ready") {
        response_4f550f.error = "";
      }
    } else if (response_4f550f.kind === "audio") {
      if (_0x9d5d8c.waveformLocalPath) {
        response_4f550f.waveformLocalPath = _0x9d5d8c.waveformLocalPath;
      }
      response_4f550f.status = response_4f550f.waveformLocalPath ? "ready" : "processing";
      if (response_4f550f.status === "ready") {
        response_4f550f.error = "";
      }
    }
    return response_4f550f;
  }
  function _0x4106ee(_0x1f768f, _0x1399ff, _0x200b80 = {}) {
    return assetIndexCoordinator.patch(_0x1f768f, _0x1399ff, _0x200b80);
  }
  function _0x471da6(_0x19ffc3) {
    if (!_0x19ffc3) {
      return;
    }
    const assetCapabilityResponse = buildAssetCapabilityResponse(_0x19ffc3);
    if (shouldBufferAssetUpdates()) {
      _0x54a665.push(assetCapabilityResponse);
      while (_0x54a665.length > 200) {
        _0x54a665.shift();
      }
    }
    publishAssetUpdate(assetCapabilityResponse);
  }
  function _0x34ea75() {
    return _0x54a665.splice(0, _0x54a665.length);
  }
  const assetDerivativeScheduler = createAssetDerivativeScheduler({
    readAssetRecord: _0x305871 => _0x13ab71().assets[_0x305871] || null,
    getQueue: _0x472819,
    updateAssetRecord: _0x4106ee,
    sendAssetUpdated: _0x471da6,
    createTaskId: _0x20f2a6 => "asset-" + _0x20f2a6 + "-" + _0x5d735f() + "-" + createRandomHex(6)
  });
  async function _0x22d2fa(_0x19c1a6, _0x15446b, _0x37c530 = {}) {
    const _0x4aac8d = NodePathDefault.join(_0x44959a(), "derived", "image");
    const _0x967db9 = NodePathDefault.join(_0x4aac8d, _0x19c1a6 + ".display.png");
    const _0x107224 = NodePathDefault.join(_0x4aac8d, _0x19c1a6 + ".thumb.png");
    const _0x565634 = {
      displayLocalPath: _0x1a5c6b("derived", "image", _0x19c1a6 + ".display.png"),
      thumbLocalPath: _0x1a5c6b("derived", "image", _0x19c1a6 + ".thumb.png"),
      imageDerivativeVersion: createImageDerivatives ? 2 : 1
    };
    if (_0x37c530.imageDerivativeVersion === _0x565634.imageDerivativeVersion && _0x37c530.originalWidth > 0 && _0x37c530.originalHeight > 0 && [_0x967db9, _0x107224].every(_0x49df9a => existsSync(_0x49df9a) && statSync(_0x49df9a).size > 0)) {
      return {
        ..._0x565634,
        originalWidth: _0x37c530.originalWidth,
        originalHeight: _0x37c530.originalHeight
      };
    }
    if (createImageDerivatives) {
      const imageDerivatives = await createImageDerivatives(_0x15446b);
      if (!(imageDerivatives.originalWidth > 0) || !(imageDerivatives.originalHeight > 0) || !imageDerivatives.displayPng?.length || !imageDerivatives.thumbPng?.length) {
        throw new Error("Incomplete image derivatives");
      }
      mkdirSync(_0x4aac8d, {
        recursive: true
      });
      writeImageDerivativeAtomically(_0x967db9, imageDerivatives.displayPng);
      writeImageDerivativeAtomically(_0x107224, imageDerivatives.thumbPng);
      return {
        ..._0x565634,
        originalWidth: imageDerivatives.originalWidth,
        originalHeight: imageDerivatives.originalHeight
      };
    }
    const _0x154ce9 = _0x5f3366(_0x15446b);
    const size = _0x154ce9.getSize();
    const _0x315c90 = Number(size.width) || 0;
    const _0x1a3297 = Number(size.height) || 0;
    if (_0x154ce9.isEmpty() || _0x315c90 <= 0 || _0x1a3297 <= 0) {
      return {};
    }
    mkdirSync(_0x4aac8d, {
      recursive: true
    });
    const _0x18465f = resizeImageToMaxEdge(_0x154ce9, 1280);
    const _0x20fe5a = resizeImageToMaxEdge(_0x154ce9, 320);
    if (!_0x18465f || !_0x20fe5a) {
      return {};
    }
    writeImageDerivativeAtomically(_0x967db9, _0x18465f.toPNG());
    writeImageDerivativeAtomically(_0x107224, _0x20fe5a.toPNG());
    return {
      ..._0x565634,
      displayLocalPath: _0x1a5c6b("derived", "image", _0x19c1a6 + ".display.png"),
      thumbLocalPath: _0x1a5c6b("derived", "image", _0x19c1a6 + ".thumb.png"),
      originalWidth: _0x315c90,
      originalHeight: _0x1a3297
    };
  }
  async function _0x51410a(_0x267fda = {}) {
    const _0x5b2346 = _0x5d735f();
    const _0x46364b = String(_0x267fda?.path || "").trim();
    const _0xe3fe75 = bufferFromImportPayload(_0x267fda);
    if (!_0x46364b && !_0xe3fe75) {
      throw new Error("缺少文件路径或文件内容");
    }
    const _0x365968 = _0x46364b ? realpathSync(_0x46364b) : "";
    let _0x826d0c = null;
    if (_0x365968) {
      if (!NodePathDefault.isAbsolute(_0x365968)) {
        throw new Error("文件路径必须是绝对路径");
      }
      _0x826d0c = statSync(_0x365968);
      if (!_0x826d0c.isFile()) {
        throw new Error("只支持导入文件");
      }
    }
    const _0x463dc3 = sanitizeUploadFilename(_0x267fda?.name || (_0x365968 ? NodePathDefault.basename(_0x365968) : "asset"));
    const _0xe68d0a = String(_0x267fda?.type || "").trim();
    const _0x13c461 = _0xe3fe75 ? hashBuffer(_0xe3fe75) : await hashFileSha256(_0x365968);
    return keyedOperationQueue.run(_0x13c461, async () => {
      const _0x11ac13 = classifyAssetKind(_0x463dc3, _0xe68d0a);
      const safeOriginalExtension = getSafeOriginalExtension(_0x463dc3, _0xe68d0a);
      const _0x4ba284 = _0x13ab71();
      const response_4be5ea = _0x4ba284.assets[_0x13c461] || {};
      const _0x178ae1 = _0x3937d3();
      mkdirSync(_0x178ae1, {
        recursive: true
      });
      const existingAssetOriginalFilename = getExistingAssetOriginalFilename(_0x13c461, response_4be5ea) || "" + _0x13c461 + safeOriginalExtension;
      const _0x31f8b9 = NodePathDefault.join(_0x178ae1, existingAssetOriginalFilename);
      const _0x1552e3 = _0x1a5c6b("original", existingAssetOriginalFilename);
      const _0x549840 = _0xe3fe75 ? _0xe3fe75.length : Number(_0x826d0c?.size || 0);
      const _0x8e1767 = await materializeAssetOriginal({
        targetPath: _0x31f8b9,
        expectedSha256: _0x13c461,
        expectedSize: _0x549840,
        ...(_0xe3fe75 ? {
          sourceBuffer: _0xe3fe75
        } : {
          sourcePath: _0x365968
        })
      });
      const reused = _0x8e1767.reused;
      const _0xcc94c9 = new Date(_0x5d735f()).toISOString();
      let response_54ee04 = {
        ...response_4be5ea,
        assetId: _0x13c461,
        kind: _0x11ac13,
        originalName: _0x463dc3,
        filename: _0x463dc3,
        mimeType: _0xe68d0a,
        size: _0x549840,
        sha256: _0x13c461,
        originalLocalPath: _0x1552e3,
        createdAt: response_4be5ea.createdAt || _0xcc94c9,
        updatedAt: _0xcc94c9,
        status: response_4be5ea.status || (_0x11ac13 === "image" || _0x11ac13 === "file" ? "ready" : "processing"),
        error: response_4be5ea.error || ""
      };
      if (_0x11ac13 === "image") {
        try {
          response_54ee04 = {
            ...response_54ee04,
            ...(await _0x22d2fa(_0x13c461, _0x31f8b9, response_54ee04)),
            status: "ready",
            error: ""
          };
        } catch (error_374826) {
          response_54ee04 = {
            ...response_54ee04,
            status: "partial",
            imageDerivativeVersion: 0,
            error: String(error_374826?.message || error_374826)
          };
          logWarning("[electron] image asset derivative failed:", error_374826);
        }
      } else if (_0x11ac13 === "video") {
        try {
          const _0x2041ca = await _0x5ce842(_0x31f8b9);
          const needsBrowserVideoProxy2 = needsBrowserVideoProxy(_0x2041ca);
          const isCurrentVideoPlaybackProxyLocalPath2 = response_54ee04.videoProxyVersion === VIDEO_PLAYBACK_PROXY_VERSION && isCurrentVideoPlaybackProxyLocalPath(response_54ee04.displayLocalPath, _0x13c461);
          response_54ee04 = {
            ...response_54ee04,
            displayLocalPath: needsBrowserVideoProxy2 ? response_54ee04.displayLocalPath || "" : "",
            videoCodec: _0x2041ca.codecName,
            videoWidth: _0x2041ca.width,
            videoHeight: _0x2041ca.height,
            width: _0x2041ca.width,
            height: _0x2041ca.height,
            videoDuration: _0x2041ca.duration,
            videoFps: _0x2041ca.fps,
            videoProxyStatus: needsBrowserVideoProxy2 ? isCurrentVideoPlaybackProxyLocalPath2 ? "generated" : "processing" : "not_required",
            videoProxyVersion: needsBrowserVideoProxy2 && isCurrentVideoPlaybackProxyLocalPath2 ? VIDEO_PLAYBACK_PROXY_VERSION : ""
          };
        } catch (error_3727a2) {
          response_54ee04 = {
            ...response_54ee04,
            videoProxyStatus: response_54ee04.videoProxyVersion === VIDEO_PLAYBACK_PROXY_VERSION && isCurrentVideoPlaybackProxyLocalPath(response_54ee04.displayLocalPath, _0x13c461) ? "generated" : "processing",
            error: response_54ee04.error || String(error_3727a2?.message || error_3727a2)
          };
          logWarning("[electron] video asset metadata probe failed:", error_3727a2);
        }
        response_54ee04.status = _0x42d7d9(response_54ee04) ? "ready" : "processing";
      } else if (_0x11ac13 === "audio") {
        response_54ee04.status = response_54ee04.waveformLocalPath ? "ready" : "processing";
      }
      response_54ee04 = assetIndexCoordinator.commit(_0x13c461, _0x115500 => _0xa15584(_0x115500, response_54ee04));
      const response_1f2aed = assetDerivativeScheduler(response_54ee04);
      if (response_1f2aed) {
        response_54ee04 = _0x13ab71().assets[_0x13c461] || {
          ...response_54ee04,
          status: "processing",
          mediaTaskId: response_1f2aed.taskId,
          mediaTaskKind: response_1f2aed.kind,
          mediaTaskStatus: response_1f2aed.status,
          mediaTaskProgress: response_1f2aed.progress,
          mediaTaskError: ""
        };
      }
      if (isImportLoggingEnabled()) {
        logInfo("[asset-import] done", {
          t: _0x5d735f(),
          elapsedMs: _0x5d735f() - _0x5b2346,
          assetId: _0x13c461,
          kind: _0x11ac13,
          reused: reused,
          originalLocalPath: _0x1552e3,
          status: response_54ee04.status
        });
      }
      return buildAssetCapabilityResponse(response_54ee04, {
        reused: reused,
        derivativeStatus: response_54ee04.status
      });
    });
  }
  return {
    buildAssetResponse: buildAssetCapabilityResponse,
    consumeAssetUpdateEvents: _0x34ea75,
    importAssetToLibrary: _0x51410a,
    isVideoAssetReady: _0x42d7d9,
    readAssetIndex: _0x13ab71,
    sendAssetUpdated: _0x471da6,
    toAssetLocalPath: _0x1a5c6b,
    updateAssetRecord: _0x4106ee
  };
}
