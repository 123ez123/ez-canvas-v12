import { createHash } from "node:crypto";
import { copyFileSync, createReadStream, createWriteStream, existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, statSync } from "node:fs";
import NodeOsDefault from "node:os";
import NodePathDefault from "node:path";
import ExtractZipDefault from "extract-zip";
import YazlDefault from "yazl";
import { buildProjectFilePayload, sanitizeProjectName, writeProjectJson } from "../src/services/desktopProjectFileStore.js";
import { collectReferencedLocalPaths, collectVirtualLocalPathsFromString, isPathInside, normalizeVirtualLocalPath, resolveVirtualPathToAbsolute } from "./localAssetCleanup.js";
import { getVideoPlaybackProxyFilename } from "./videoPlaybackProxy.js";
export const PROJECT_PACKAGE_SCHEMA_VERSION = 1;
export const WORKSPACE_PROJECT_PACKAGE_SCHEMA_VERSION = 2;
export const PROJECT_PACKAGE_KIND = "aiCanvas.projectPackage";
export const PROJECT_PACKAGE_FILE_EXTENSION = ".aicpkg";
export const PROJECT_PACKAGE_MANIFEST_NAME = "manifest.json";
export const PROJECT_PACKAGE_PROJECT_FILE = "project/project.aicanvas";
export const WORKSPACE_PROJECT_PACKAGE_PROJECT_FILE = "project/project.json";
export const PROJECT_PACKAGE_TYPE_CANVAS = "canvas";
export const PROJECT_PACKAGE_TYPE_STORY = "story";
export const PROJECT_PACKAGE_TYPE_PERSON_REPLACEMENT = "person-replacement";
const SUPPORTED_PROJECT_PACKAGE_TYPES = new Set([PROJECT_PACKAGE_TYPE_CANVAS, PROJECT_PACKAGE_TYPE_STORY, PROJECT_PACKAGE_TYPE_PERSON_REPLACEMENT]);
const IMPORT_DIR_ROOT = "ProjectImports";
const DEFAULT_MAX_IMPORT_PACKAGE_BYTES = 10737418240;
const DEFAULT_MAX_IMPORT_ASSET_BYTES = 5368709120;
const ROOT_DEFINITIONS = Object.freeze([{
  rootKey: "workflowThumbsRoot",
  virtualPrefix: "data/workflows/thumbs/"
}, {
  rootKey: "uploadsRoot",
  virtualPrefix: "data/uploads/"
}, {
  rootKey: "assetsRoot",
  virtualPrefix: "data/assets/"
}, {
  rootKey: "outputRoot",
  virtualPrefix: "output/"
}]);
const LOCAL_PATH_KEYS = new Set(["localPath", "originalLocalPath", "displayLocalPath", "thumbLocalPath", "posterLocalPath", "coverLocalPath", "waveformLocalPath", "sourceLocalPath", "localUrl", "path"]);
const URL_KEYS = new Set(["url", "src", "imageUrl", "videoUrl", "audioUrl", "thumbUrl", "posterUrl", "coverUrl", "sourceUrl", "originalUrl", "displayUrl", "resultUrl", "imageRef", "videoRef", "audioRef", "voiceRef", "keyframeRef", "playbackVideoRef", "replacementImageRef", "resultVideoRef", "originalMasterRef", "visualMasterRef", "finalVideoRef", "activeReplacementVideoPosterRef", "appearanceRef", "assetRef", "backgroundAudioRef", "backgroundAudioUrl", "dataUrl", "fallbackImageUrl", "imageIterationOriginalKeyframeRef", "imageIterationReferenceRef", "imageSourceRef", "keyframeUrl", "mediaRef", "mediaUrl", "originalAudioRef", "originalRef", "posterRef", "previewUrl", "referenceImageRef", "referenceImageUrl", "remoteFallbackUrl", "replacementAudioRef", "replacementVideoReferenceImageRef", "resultPosterRef", "resultRef", "runtimePreviewRef", "selectedImageRef", "sourceClipRef", "sourceImageRef", "sourceInputRef", "sourceRef", "sourceVideoRef", "thumbnailRef", "thumbnailUrl", "vocalsAudioRef", "vocalsAudioUrl", "waveformUrl"]);
const VIDEO_EXTENSIONS = new Set([".mp4", ".webm", ".mov", ".m4v", ".avi", ".mkv"]);
const RECOVERABLE_DERIVED_VIDEO_EXTENSIONS = new Set([".mp4", ".webm", ".mov", ".m4v"]);
function isPlainObject(_0xd953dc) {
  return !!_0xd953dc && typeof _0xd953dc === "object" && !Array.isArray(_0xd953dc);
}
function trimText(_0x210212) {
  return String(_0x210212 || "").trim();
}
function normalizeProjectPackageType(_0x5bf3d6) {
  const _0x293d6f = trimText(_0x5bf3d6) || PROJECT_PACKAGE_TYPE_CANVAS;
  if (!SUPPORTED_PROJECT_PACKAGE_TYPES.has(_0x293d6f)) {
    throw new Error("Unsupported project package type: " + _0x293d6f);
  }
  return _0x293d6f;
}
function normalizePackagePath(_0x5d10f4) {
  const _0x159b22 = trimText(_0x5d10f4);
  if (!_0x159b22) {
    throw new Error("Project package path is required");
  }
  if (!NodePathDefault.isAbsolute(_0x159b22)) {
    throw new Error("Project package path must be absolute");
  }
  if (NodePathDefault.extname(_0x159b22).toLowerCase() !== PROJECT_PACKAGE_FILE_EXTENSION) {
    throw new Error("Only .aicpkg project packages are supported");
  }
  return NodePathDefault.resolve(_0x159b22);
}
export function withProjectPackageExtension(_0x30862c) {
  const _0x1b54a8 = trimText(_0x30862c);
  if (!_0x1b54a8) {
    return _0x1b54a8;
  }
  if (NodePathDefault.extname(_0x1b54a8)) {
    return _0x1b54a8;
  } else {
    return "" + _0x1b54a8 + PROJECT_PACKAGE_FILE_EXTENSION;
  }
}
function stripUtf8Bom(_0x1bb80f) {
  return String(_0x1bb80f || "").replace(/^\uFEFF/, "");
}
function readJsonFile(_0x28cf92, _0x218e00) {
  let _0xf98b97 = null;
  try {
    _0xf98b97 = JSON.parse(stripUtf8Bom(readFileSync(_0x28cf92, "utf8")));
  } catch (error_51ce2c) {
    throw new Error("Invalid " + (_0x218e00 || "JSON") + ": " + String(error_51ce2c?.message || error_51ce2c));
  }
  if (!isPlainObject(_0xf98b97)) {
    throw new Error((_0x218e00 || "JSON") + " must be an object");
  }
  return _0xf98b97;
}
function timestampForFilename(_0x14ceed = new Date()) {
  const _0x48b5df = _0x50e35e => String(_0x50e35e).padStart(2, "0");
  return [_0x14ceed.getFullYear(), _0x48b5df(_0x14ceed.getMonth() + 1), _0x48b5df(_0x14ceed.getDate()), "-", _0x48b5df(_0x14ceed.getHours()), _0x48b5df(_0x14ceed.getMinutes()), _0x48b5df(_0x14ceed.getSeconds())].join("");
}
function safePathSegment(_0x136d89, _0x51b18e = "project") {
  const _0x35ddac = sanitizeProjectName(_0x136d89 || _0x51b18e).replace(/[.]+$/g, "").replace(/\s+/g, " ").trim();
  return _0x35ddac || _0x51b18e;
}
function normalizeArchivePath(_0x205e73) {
  const _0x15dda3 = trimText(_0x205e73).replace(/\\/g, "/").replace(/^\/+/, "");
  if (!_0x15dda3 || _0x15dda3.includes("\0")) {
    return "";
  }
  if (/^[a-z][a-z0-9+.-]*:/i.test(_0x15dda3) || /^[a-zA-Z]:\//.test(_0x15dda3) || _0x15dda3.startsWith("//")) {
    return "";
  }
  const _0x45a2a6 = [];
  for (const _0x5dc2aa of _0x15dda3.split("/")) {
    const _0x1148a4 = _0x5dc2aa.trim();
    if (!_0x1148a4 || _0x1148a4 === ".") {
      continue;
    }
    if (_0x1148a4 === "..") {
      return "";
    }
    _0x45a2a6.push(_0x1148a4);
  }
  if (_0x45a2a6.length > 0) {
    return _0x45a2a6.join("/");
  } else {
    return "";
  }
}
function buildAssetArchivePath(_0x3aebf8) {
  const virtualLocalPath = normalizeVirtualLocalPath(_0x3aebf8);
  if (!virtualLocalPath) {
    return "";
  }
  return "assets/" + virtualLocalPath;
}
function findRootDefinition(_0x5bc3d6, _0x2ea218) {
  const virtualLocalPath = normalizeVirtualLocalPath(_0x5bc3d6);
  if (!virtualLocalPath) {
    return null;
  }
  for (const _0x3eaf70 of ROOT_DEFINITIONS) {
    if (!virtualLocalPath.startsWith(_0x3eaf70.virtualPrefix)) {
      continue;
    }
    const _0x3b58ee = trimText(_0x2ea218?.[_0x3eaf70.rootKey]);
    if (!_0x3b58ee) {
      return null;
    }
    return {
      ..._0x3eaf70,
      absRoot: NodePathDefault.resolve(_0x3b58ee),
      localPath: virtualLocalPath,
      relPath: virtualLocalPath.slice(_0x3eaf70.virtualPrefix.length)
    };
  }
  return null;
}
function clampProgress(_0x2bebfa) {
  const _0x94c034 = Number(_0x2bebfa);
  if (!Number.isFinite(_0x94c034)) {
    return null;
  }
  return Math.max(0, Math.min(1, _0x94c034));
}
function emitProgress(_0x54ecff, _0x20bd39 = {}) {
  if (typeof _0x54ecff !== "function") {
    return;
  }
  const _0xd0b24 = clampProgress(_0x20bd39.progress);
  _0x54ecff({
    phase: trimText(_0x20bd39.phase) || "working",
    message: trimText(_0x20bd39.message),
    progress: _0xd0b24,
    current: Number.isFinite(Number(_0x20bd39.current)) ? Number(_0x20bd39.current) : null,
    total: Number.isFinite(Number(_0x20bd39.total)) ? Number(_0x20bd39.total) : null
  });
}
function writeZip(_0x63b93a, _0x2931a9, _0x4df356 = {}) {
  return new Promise((_0x5b831b, _0x51dd24) => {
    const writeStream = createWriteStream(_0x2931a9);
    const _0x34a366 = Math.max(1, Number(_0x4df356.estimatedBytes || 0) || 1);
    let _0x2df2fe = 0;
    writeStream.once("close", _0x5b831b);
    writeStream.once("error", _0x51dd24);
    _0x63b93a.outputStream.once("error", _0x51dd24);
    _0x63b93a.outputStream.on("data", _0x3109b5 => {
      _0x2df2fe += Number(_0x3109b5?.length || 0) || 0;
      const _0x244d81 = Math.min(1, _0x2df2fe / _0x34a366);
      emitProgress(_0x4df356.onProgress, {
        phase: "zipping",
        message: "正在写入项目包...",
        progress: 0.85 + _0x244d81 * 0.13,
        current: _0x2df2fe,
        total: _0x34a366
      });
    });
    _0x63b93a.outputStream.pipe(writeStream);
    _0x63b93a.end();
  });
}
function hashFileSha256(_0x4e7214, _0x76b914 = {}) {
  return new Promise((_0x43b992, _0x10b9d4) => {
    const hash = createHash("sha256");
    const readStream = createReadStream(_0x4e7214);
    readStream.once("error", _0x10b9d4);
    readStream.on("data", _0x506ba6 => {
      hash.update(_0x506ba6);
      if (typeof _0x76b914.onChunk === "function") {
        _0x76b914.onChunk(Number(_0x506ba6?.length || 0) || 0);
      }
    });
    readStream.once("end", () => _0x43b992(hash.digest("hex")));
  });
}
function findExistingAssetPath(_0x39dae7, _0x48bf80) {
  const virtualLocalPath = normalizeVirtualLocalPath(_0x39dae7);
  if (!virtualLocalPath) {
    return null;
  }
  const virtualPathToAbsolute = resolveVirtualPathToAbsolute(virtualLocalPath, _0x48bf80);
  if (!virtualPathToAbsolute || !existsSync(virtualPathToAbsolute)) {
    return null;
  }
  const _0x2b9357 = statSync(virtualPathToAbsolute);
  if (!_0x2b9357.isFile()) {
    return null;
  }
  return {
    localPath: virtualLocalPath,
    absPath: virtualPathToAbsolute,
    size: Number(_0x2b9357.size || 0)
  };
}
function getRecoverableOriginalVideoFallback(_0x3aeb19, _0x1bf5d5) {
  const virtualLocalPath = normalizeVirtualLocalPath(_0x3aeb19);
  const _0x169b61 = "data/assets/original/";
  if (!virtualLocalPath.startsWith(_0x169b61)) {
    return null;
  }
  const _0x1bb249 = NodePathDefault.posix.parse(virtualLocalPath.slice(_0x169b61.length));
  const _0x2fe1ff = _0x1bb249.name;
  if (!_0x2fe1ff || !VIDEO_EXTENSIONS.has(_0x1bb249.ext.toLowerCase())) {
    return null;
  }
  const _0x1d6778 = "data/assets/derived/video";
  const _0x52a0a3 = [_0x1d6778 + "/" + getVideoPlaybackProxyFilename(_0x2fe1ff), _0x1d6778 + "/" + _0x2fe1ff + ".proxy.mp4", _0x1d6778 + "/" + _0x2fe1ff + ".mp4", _0x1d6778 + "/" + _0x2fe1ff + ".webm", _0x1d6778 + "/" + _0x2fe1ff + ".mov", _0x1d6778 + "/" + _0x2fe1ff + ".m4v", _0x1d6778 + "/" + _0x2fe1ff + ".poster.jpg"];
  for (const _0x465796 of _0x52a0a3) {
    const existingAssetPath = findExistingAssetPath(_0x465796, _0x1bf5d5);
    if (!existingAssetPath) {
      continue;
    }
    const _0x2b7f7c = NodePathDefault.extname(existingAssetPath.localPath).toLowerCase();
    return {
      ...existingAssetPath,
      canReplaceOriginal: RECOVERABLE_DERIVED_VIDEO_EXTENSIONS.has(_0x2b7f7c)
    };
  }
  return null;
}
function collectRemoteMediaReferences(_0x5a8b5d, _0x3571bc = [], _0x293267 = new Set()) {
  if (_0x5a8b5d == null || typeof _0x5a8b5d !== "object") {
    return _0x3571bc;
  }
  if (_0x293267.has(_0x5a8b5d)) {
    return _0x3571bc;
  }
  _0x293267.add(_0x5a8b5d);
  if (Array.isArray(_0x5a8b5d)) {
    for (const _0x3cf38b of _0x5a8b5d) {
      collectRemoteMediaReferences(_0x3cf38b, _0x3571bc, _0x293267);
    }
    return _0x3571bc;
  }
  const _0x3820cd = Object.entries(_0x5a8b5d);
  const _0x1035f1 = _0x3820cd.some(([_0x4bb244, _0x25bc89]) => {
    if (!LOCAL_PATH_KEYS.has(_0x4bb244)) {
      return false;
    }
    return collectVirtualLocalPathsFromString(_0x25bc89).length > 0;
  });
  for (const [_0x306002, _0x469a11] of _0x3820cd) {
    if (URL_KEYS.has(_0x306002) && typeof _0x469a11 === "string" && /^https?:\/\//i.test(_0x469a11) && collectVirtualLocalPathsFromString(_0x469a11).length === 0 && !_0x1035f1) {
      _0x3571bc.push({
        key: _0x306002,
        url: _0x469a11
      });
      continue;
    }
    collectRemoteMediaReferences(_0x469a11, _0x3571bc, _0x293267);
  }
  return _0x3571bc;
}
async function buildExportAssets(_0x3f5f46, _0x14f7c4, _0x3c9ea7 = {}) {
  const _0x136f29 = [...collectReferencedLocalPaths(_0x3f5f46)].sort();
  const _0x49dd78 = [];
  const _0xb296dc = [];
  const _0x14606c = [];
  const _0xa39165 = [];
  const set = new Set(_0x136f29);
  let _0x354383 = 0;
  emitProgress(_0x3c9ea7.onProgress, {
    phase: "collecting",
    message: _0x136f29.length ? "正在收集本地素材 0/" + _0x136f29.length : "正在检查项目素材...",
    progress: 0.05,
    current: 0,
    total: _0x136f29.length
  });
  for (let _0x37bd07 = 0; _0x37bd07 < _0x136f29.length; _0x37bd07 += 1) {
    const _0x5e6c53 = _0x136f29[_0x37bd07];
    const assetArchivePath = buildAssetArchivePath(_0x5e6c53);
    const virtualPathToAbsolute = resolveVirtualPathToAbsolute(_0x5e6c53, _0x14f7c4);
    if (!assetArchivePath || !virtualPathToAbsolute || !existsSync(virtualPathToAbsolute)) {
      const recoverableOriginalVideoFallback = getRecoverableOriginalVideoFallback(_0x5e6c53, _0x14f7c4);
      if (recoverableOriginalVideoFallback) {
        _0xa39165.push({
          type: "missing-original-video-fallback",
          localPath: _0x5e6c53,
          fallbackLocalPath: recoverableOriginalVideoFallback.localPath,
          canReplaceOriginal: recoverableOriginalVideoFallback.canReplaceOriginal
        });
        if (!set.has(recoverableOriginalVideoFallback.localPath)) {
          set.add(recoverableOriginalVideoFallback.localPath);
          _0x136f29.push(recoverableOriginalVideoFallback.localPath);
        }
        continue;
      }
      _0x14606c.push(_0x5e6c53);
      continue;
    }
    const _0x2086ce = statSync(virtualPathToAbsolute);
    if (!_0x2086ce.isFile()) {
      _0x14606c.push(_0x5e6c53);
      continue;
    }
    _0x49dd78.push({
      localPath: _0x5e6c53,
      archivePath: assetArchivePath,
      absPath: virtualPathToAbsolute,
      size: Number(_0x2086ce.size || 0)
    });
    emitProgress(_0x3c9ea7.onProgress, {
      phase: "collecting",
      message: "正在收集本地素材 " + (_0x37bd07 + 1) + "/" + _0x136f29.length,
      progress: 0.05 + (_0x37bd07 + 1) / Math.max(1, _0x136f29.length) * 0.2,
      current: _0x37bd07 + 1,
      total: _0x136f29.length
    });
  }
  const _0xd7bd9a = _0x49dd78.reduce((_0x167158, _0x2a237e) => _0x167158 + Number(_0x2a237e.size || 0), 0);
  for (let _0x146ec7 = 0; _0x146ec7 < _0x49dd78.length; _0x146ec7 += 1) {
    const _0x2c1862 = _0x49dd78[_0x146ec7];
    _0xb296dc.push({
      ..._0x2c1862,
      sha256: await hashFileSha256(_0x2c1862.absPath, {
        onChunk: _0x446174 => {
          _0x354383 += _0x446174;
          emitProgress(_0x3c9ea7.onProgress, {
            phase: "hashing",
            message: "正在校验素材 " + (_0x146ec7 + 1) + "/" + _0x49dd78.length,
            progress: 0.25 + _0x354383 / Math.max(1, _0xd7bd9a) * 0.5,
            current: _0x354383,
            total: _0xd7bd9a
          });
        }
      })
    });
  }
  return {
    assets: _0xb296dc,
    missing: _0x14606c,
    warnings: _0xa39165
  };
}
export async function exportProjectPackageToPath({
  outputPath: _0x37c833,
  multiData: _0x49de32,
  projectData: _0x179c87,
  projectType = PROJECT_PACKAGE_TYPE_CANVAS,
  projectId = "",
  projectName = "",
  appVersion = "",
  roots: _0x28e868,
  now = new Date(),
  onProgress: _0x5b0413
} = {}) {
  const _0x2f38d2 = NodePathDefault.resolve(withProjectPackageExtension(_0x37c833));
  if (NodePathDefault.extname(_0x2f38d2).toLowerCase() !== PROJECT_PACKAGE_FILE_EXTENSION) {
    throw new Error("Project package output path must end with .aicpkg");
  }
  emitProgress(_0x5b0413, {
    phase: "preparing",
    message: "正在准备项目包...",
    progress: 0.02
  });
  const projectPackageType = normalizeProjectPackageType(projectType);
  const _0x2421a0 = projectPackageType === PROJECT_PACKAGE_TYPE_CANVAS;
  const _0x5ebc97 = _0x2421a0 ? buildProjectFilePayload(_0x49de32 || {}) : _0x179c87;
  if (!isPlainObject(_0x5ebc97)) {
    throw new Error("Workspace project package data must be an object");
  }
  const remoteMediaReferences = collectRemoteMediaReferences(_0x5ebc97);
  if (remoteMediaReferences.length > 0) {
    const error = new Error("Project package export blocked: remote media must be saved locally first");
    error.code = "REMOTE_MEDIA_NOT_LOCALIZED";
    error.remoteMedia = remoteMediaReferences.slice(0, 20);
    throw error;
  }
  const {
    assets: assets,
    missing: missing,
    warnings: warnings
  } = await buildExportAssets(_0x5ebc97, _0x28e868 || {}, {
    onProgress: _0x5b0413
  });
  if (missing.length > 0) {
    const error = new Error("Project package export blocked: missing local assets");
    error.code = "MISSING_LOCAL_ASSETS";
    error.missing = missing;
    throw error;
  }
  const _0x567f1d = assets.map(({
    absPath: _0x17fe46,
    ..._0x4e8193
  }) => _0x4e8193);
  const _0x5ec97a = _0x2421a0 ? PROJECT_PACKAGE_PROJECT_FILE : WORKSPACE_PROJECT_PACKAGE_PROJECT_FILE;
  const _0x2092dd = {
    schemaVersion: _0x2421a0 ? PROJECT_PACKAGE_SCHEMA_VERSION : WORKSPACE_PROJECT_PACKAGE_SCHEMA_VERSION,
    packageKind: PROJECT_PACKAGE_KIND,
    exportedAt: now.toISOString(),
    appVersion: trimText(appVersion),
    project: {
      ...(_0x2421a0 ? {} : {
        type: projectPackageType
      }),
      projectId: trimText(projectId),
      projectName: safePathSegment(projectName || projectId || (_0x2421a0 ? "未命名画布" : "未命名项目"), _0x2421a0 ? "未命名画布" : "未命名项目")
    },
    projectFile: _0x5ec97a,
    assets: _0x567f1d,
    warnings: warnings
  };
  mkdirSync(NodePathDefault.dirname(_0x2f38d2), {
    recursive: true
  });
  const zipFile = new YazlDefault.ZipFile();
  const _0x3e3809 = Buffer.from(JSON.stringify(_0x2092dd, null, 2) + "\n", "utf8");
  const _0x4f4212 = Buffer.from(JSON.stringify(_0x5ebc97, null, 2) + "\n", "utf8");
  zipFile.addBuffer(_0x3e3809, PROJECT_PACKAGE_MANIFEST_NAME);
  zipFile.addBuffer(_0x4f4212, _0x5ec97a);
  for (const _0x2e1465 of assets) {
    zipFile.addFile(_0x2e1465.absPath, _0x2e1465.archivePath);
  }
  emitProgress(_0x5b0413, {
    phase: "zipping",
    message: "正在写入项目包...",
    progress: 0.85,
    current: 0,
    total: assets.length
  });
  await writeZip(zipFile, _0x2f38d2, {
    onProgress: _0x5b0413,
    estimatedBytes: _0x3e3809.length + _0x4f4212.length + assets.reduce((_0x350ad5, _0x513bf0) => _0x350ad5 + Number(_0x513bf0.size || 0), 0)
  });
  emitProgress(_0x5b0413, {
    phase: "done",
    message: "项目包收集完成",
    progress: 1,
    current: assets.length,
    total: assets.length
  });
  return {
    success: true,
    canceled: false,
    path: _0x2f38d2,
    filename: NodePathDefault.basename(_0x2f38d2),
    assetsCount: assets.length,
    projectType: projectPackageType,
    warnings: _0x2092dd.warnings
  };
}
function assertImportPackageSize(_0x2f6a76, _0x3ee1e4) {
  const _0x18d4c8 = statSync(_0x2f6a76);
  if (!_0x18d4c8.isFile()) {
    throw new Error("Project package path is not a file");
  }
  const _0x4835fa = Number(_0x3ee1e4 || DEFAULT_MAX_IMPORT_PACKAGE_BYTES);
  if (Number(_0x18d4c8.size || 0) > _0x4835fa) {
    throw new Error("Project package is too large");
  }
}
function assertPackageManifest(_0x3a5e26) {
  if (!isPlainObject(_0x3a5e26)) {
    throw new Error("Invalid project package manifest");
  }
  const _0x48f137 = Number(_0x3a5e26.schemaVersion);
  if (_0x48f137 !== PROJECT_PACKAGE_SCHEMA_VERSION && _0x48f137 !== WORKSPACE_PROJECT_PACKAGE_SCHEMA_VERSION) {
    throw new Error("Unsupported project package schemaVersion");
  }
  if (_0x3a5e26.packageKind !== PROJECT_PACKAGE_KIND) {
    throw new Error("Invalid project package kind");
  }
  const _0x1c5ec6 = _0x48f137 === PROJECT_PACKAGE_SCHEMA_VERSION ? PROJECT_PACKAGE_TYPE_CANVAS : normalizeProjectPackageType(_0x3a5e26.project?.type);
  const archivePath = normalizeArchivePath(_0x3a5e26.projectFile);
  const _0x3c2615 = _0x1c5ec6 === PROJECT_PACKAGE_TYPE_CANVAS ? PROJECT_PACKAGE_PROJECT_FILE : WORKSPACE_PROJECT_PACKAGE_PROJECT_FILE;
  if (archivePath !== _0x3c2615) {
    throw new Error("Invalid project package projectFile");
  }
  if (!Array.isArray(_0x3a5e26.assets)) {
    throw new Error("Invalid project package assets");
  }
  return {
    projectFile: archivePath,
    projectType: _0x1c5ec6,
    schemaVersion: _0x48f137
  };
}
function assertArchivePathInsideTemp(_0x5a3fdc, _0x3c7ea1) {
  const archivePath = normalizeArchivePath(_0x3c7ea1);
  if (!archivePath) {
    return "";
  }
  const _0x3674f5 = NodePathDefault.resolve(_0x5a3fdc, ...archivePath.split("/"));
  if (isPathInside(_0x3674f5, _0x5a3fdc)) {
    return _0x3674f5;
  } else {
    return "";
  }
}
function allocateUniqueFilePath(_0x5013b1) {
  if (!existsSync(_0x5013b1)) {
    return _0x5013b1;
  }
  const _0x2c755c = NodePathDefault.dirname(_0x5013b1);
  const _0x4af4bc = NodePathDefault.parse(_0x5013b1);
  for (let _0x5b8153 = 2; _0x5b8153 < 1000; _0x5b8153 += 1) {
    const _0x82d9ab = NodePathDefault.join(_0x2c755c, _0x4af4bc.name + " (" + _0x5b8153 + ")" + _0x4af4bc.ext);
    if (!existsSync(_0x82d9ab)) {
      return _0x82d9ab;
    }
  }
  throw new Error("Unable to allocate unique import file path");
}
function allocateImportedAssetTarget(_0x14fb3d, _0x3e4847, _0x42ab15) {
  const rootDefinition = findRootDefinition(_0x14fb3d, _0x3e4847);
  if (!rootDefinition) {
    throw new Error("Unsupported local asset path: " + _0x14fb3d);
  }
  const _0x51c95a = rootDefinition.relPath.split("/").filter(Boolean);
  const _0x37bbd4 = [IMPORT_DIR_ROOT, _0x42ab15, ..._0x51c95a].join("/");
  const _0x26a472 = allocateUniqueFilePath(NodePathDefault.resolve(rootDefinition.absRoot, ..._0x37bbd4.split("/")));
  if (!isPathInside(_0x26a472, rootDefinition.absRoot)) {
    throw new Error("Invalid imported asset target: " + _0x14fb3d);
  }
  const _0x278226 = NodePathDefault.relative(rootDefinition.absRoot, _0x26a472).replace(/\\/g, "/");
  return {
    absPath: _0x26a472,
    localPath: "" + rootDefinition.virtualPrefix + _0x278226
  };
}
function isUrlLikeKey(_0x225270) {
  return URL_KEYS.has(String(_0x225270 || ""));
}
function rewriteStringLocalReferences(_0x3eb9b9, _0xc89eab, _0x363c8b = "") {
  const _0x134167 = String(_0x3eb9b9 || "").split("|");
  const _0x2b9802 = _0x134167.map(_0x457b5d => {
    const virtualLocalPath = normalizeVirtualLocalPath(_0x457b5d);
    const _0x450208 = virtualLocalPath ? _0xc89eab.get(virtualLocalPath) : "";
    if (!_0x450208) {
      return _0x457b5d;
    }
    const _0x219bf4 = _0x457b5d.trim();
    if (LOCAL_PATH_KEYS.has(_0x363c8b)) {
      return _0x450208;
    }
    if (isUrlLikeKey(_0x363c8b) || /^https?:\/\//i.test(_0x219bf4) || _0x219bf4.startsWith("/")) {
      return "/" + _0x450208;
    }
    return _0x450208;
  });
  return _0x2b9802.join("|");
}
function rewriteProjectLocalReferences(_0xecd0eb, _0x4c4ee3, _0x33b1fe = "") {
  if (typeof _0xecd0eb === "string") {
    const virtualLocalPathsFromString = collectVirtualLocalPathsFromString(_0xecd0eb);
    if (!virtualLocalPathsFromString.some(_0x252066 => _0x4c4ee3.has(_0x252066))) {
      return _0xecd0eb;
    }
    return rewriteStringLocalReferences(_0xecd0eb, _0x4c4ee3, _0x33b1fe);
  }
  if (Array.isArray(_0xecd0eb)) {
    return _0xecd0eb.map(_0x130e1d => rewriteProjectLocalReferences(_0x130e1d, _0x4c4ee3, _0x33b1fe));
  }
  if (!isPlainObject(_0xecd0eb)) {
    return _0xecd0eb;
  }
  const _0x4a9b42 = {};
  for (const [_0xc3a304, _0x440f85] of Object.entries(_0xecd0eb)) {
    _0x4a9b42[_0xc3a304] = rewriteProjectLocalReferences(_0x440f85, _0x4c4ee3, _0xc3a304);
  }
  return _0x4a9b42;
}
function allocateUniqueProjectPath(_0x431519, _0x4c786) {
  const _0x27e0d3 = NodePathDefault.resolve(trimText(_0x431519));
  mkdirSync(_0x27e0d3, {
    recursive: true
  });
  const _0x353996 = safePathSegment((_0x4c786 || "未命名画布") + " - 导入", "imported-project");
  const _0x2bfa59 = NodePathDefault.join(_0x27e0d3, _0x353996 + ".aicanvas");
  if (!existsSync(_0x2bfa59)) {
    return _0x2bfa59;
  }
  for (let _0x4a389f = 2; _0x4a389f < 1000; _0x4a389f += 1) {
    const _0x1045de = NodePathDefault.join(_0x27e0d3, _0x353996 + " (" + _0x4a389f + ").aicanvas");
    if (!existsSync(_0x1045de)) {
      return _0x1045de;
    }
  }
  throw new Error("Unable to allocate imported project file path");
}
function importDirNameForProject(_0x38b288, _0x4adc64 = new Date()) {
  return safePathSegment((_0x38b288 || "Project") + "-" + timestampForFilename(_0x4adc64), "Project");
}
function validateImportAssets(_0x3c62f6, _0xf2948c, _0x3f6952, _0x2c9465 = {}) {
  const _0x298f6f = Number(_0x2c9465.maxAssetBytes || DEFAULT_MAX_IMPORT_ASSET_BYTES);
  const _0x5332d6 = [];
  const set = new Set();
  for (const _0x3c1828 of _0x3c62f6.assets) {
    if (!isPlainObject(_0x3c1828)) {
      throw new Error("Invalid project package asset");
    }
    const virtualLocalPath = normalizeVirtualLocalPath(_0x3c1828.localPath);
    const archivePath = normalizeArchivePath(_0x3c1828.archivePath);
    if (!virtualLocalPath || String(_0x3c1828.localPath || "").replace(/\\/g, "/").replace(/^\/+/, "") !== virtualLocalPath) {
      throw new Error("Invalid project package asset localPath");
    }
    if (!archivePath || !archivePath.startsWith("assets/")) {
      throw new Error("Invalid project package asset path");
    }
    if (set.has(virtualLocalPath)) {
      continue;
    }
    set.add(virtualLocalPath);
    const _0xee3f59 = assertArchivePathInsideTemp(_0xf2948c, archivePath);
    if (!_0xee3f59 || !existsSync(_0xee3f59)) {
      throw new Error("Project package asset is missing: " + virtualLocalPath);
    }
    const _0x51b35c = statSync(_0xee3f59);
    if (!_0x51b35c.isFile()) {
      throw new Error("Project package asset is not a file: " + virtualLocalPath);
    }
    const _0x84de63 = Number(_0x51b35c.size || 0);
    if (_0x84de63 > _0x298f6f) {
      throw new Error("Project package asset is too large");
    }
    const _0x33813b = Number(_0x3c1828.size || 0) || 0;
    if (_0x33813b > 0 && _0x33813b !== _0x84de63) {
      throw new Error("Project package asset size mismatch: " + virtualLocalPath);
    }
    if (!findRootDefinition(virtualLocalPath, _0x3f6952)) {
      throw new Error("Unsupported project package asset localPath: " + virtualLocalPath);
    }
    const _0x3e8b29 = trimText(_0x3c1828.sha256).toLowerCase();
    if (_0x3e8b29 && !/^[a-f0-9]{64}$/.test(_0x3e8b29)) {
      throw new Error("Invalid project package asset sha256: " + virtualLocalPath);
    }
    _0x5332d6.push({
      localPath: virtualLocalPath,
      archivePath: archivePath,
      absPath: _0xee3f59,
      size: _0x84de63,
      sha256: _0x3e8b29
    });
  }
  return _0x5332d6;
}
export async function importProjectPackageFromPath({
  packagePath: _0xd861d1,
  roots: _0x4ba7f8,
  projectRoot: _0x1db46b,
  tempRoot = NodeOsDefault.tmpdir(),
  now = new Date(),
  maxPackageBytes = DEFAULT_MAX_IMPORT_PACKAGE_BYTES,
  maxAssetBytes = DEFAULT_MAX_IMPORT_ASSET_BYTES,
  onProgress: _0x2379a0
} = {}) {
  const packagePath = normalizePackagePath(_0xd861d1);
  assertImportPackageSize(packagePath, maxPackageBytes);
  const _0x321318 = NodePathDefault.resolve(tempRoot || NodeOsDefault.tmpdir());
  mkdirSync(_0x321318, {
    recursive: true
  });
  const _0x26d86d = mkdtempSync(NodePathDefault.join(_0x321318, "aicpkg-"));
  try {
    await ExtractZipDefault(packagePath, {
      dir: _0x26d86d
    });
    const _0x47bfae = NodePathDefault.join(_0x26d86d, PROJECT_PACKAGE_MANIFEST_NAME);
    if (!existsSync(_0x47bfae)) {
      throw new Error("Project package manifest is missing");
    }
    const jsonFile = readJsonFile(_0x47bfae, "project package manifest");
    const _0x499e9a = assertPackageManifest(jsonFile);
    const _0x223b6f = assertArchivePathInsideTemp(_0x26d86d, _0x499e9a.projectFile);
    if (!_0x223b6f || !existsSync(_0x223b6f)) {
      throw new Error("Project package project file is missing");
    }
    const jsonFile2 = readJsonFile(_0x223b6f, "project package project file");
    const _0x37fe81 = safePathSegment(jsonFile.project?.projectName || jsonFile.project?.projectId || NodePathDefault.basename(packagePath, PROJECT_PACKAGE_FILE_EXTENSION), "Imported Project");
    const _0x346816 = importDirNameForProject(_0x37fe81, now);
    const _0x58101e = validateImportAssets(jsonFile, _0x26d86d, _0x4ba7f8 || {}, {
      maxAssetBytes: maxAssetBytes
    });
    for (let _0x3b4095 = 0; _0x3b4095 < _0x58101e.length; _0x3b4095 += 1) {
      const _0x17e0e0 = _0x58101e[_0x3b4095];
      if (_0x17e0e0.sha256) {
        const _0x13764e = await hashFileSha256(_0x17e0e0.absPath);
        if (_0x13764e !== _0x17e0e0.sha256) {
          throw new Error("Project package asset checksum mismatch: " + _0x17e0e0.localPath);
        }
      }
      emitProgress(_0x2379a0, {
        phase: "verifying",
        message: "正在校验素材 " + (_0x3b4095 + 1) + "/" + _0x58101e.length,
        progress: 0.1 + (_0x3b4095 + 1) / Math.max(1, _0x58101e.length) * 0.35,
        current: _0x3b4095 + 1,
        total: _0x58101e.length
      });
    }
    const map = new Map();
    const _0x3879c0 = _0x58101e.map(_0x3fe8f8 => {
      const _0x11f7e3 = allocateImportedAssetTarget(_0x3fe8f8.localPath, _0x4ba7f8 || {}, _0x346816);
      map.set(_0x3fe8f8.localPath, _0x11f7e3.localPath);
      return {
        from: _0x3fe8f8.absPath,
        to: _0x11f7e3.absPath
      };
    });
    for (const _0x37dec7 of _0x3879c0) {
      mkdirSync(NodePathDefault.dirname(_0x37dec7.to), {
        recursive: true
      });
      copyFileSync(_0x37dec7.from, _0x37dec7.to);
    }
    const _0x275e7b = rewriteProjectLocalReferences(jsonFile2, map);
    if (_0x499e9a.projectType !== PROJECT_PACKAGE_TYPE_CANVAS) {
      emitProgress(_0x2379a0, {
        phase: "done",
        message: "项目包导入完成",
        progress: 1,
        current: _0x58101e.length,
        total: _0x58101e.length
      });
      return {
        success: true,
        canceled: false,
        projectType: _0x499e9a.projectType,
        projectId: trimText(jsonFile.project?.projectId),
        projectName: _0x37fe81,
        projectData: _0x275e7b,
        data: _0x275e7b,
        assetsCount: _0x58101e.length,
        sourcePackagePath: packagePath
      };
    }
    const _0x506c86 = allocateUniqueProjectPath(_0x1db46b, _0x37fe81);
    writeProjectJson(_0x506c86, _0x275e7b);
    emitProgress(_0x2379a0, {
      phase: "done",
      message: "项目包导入完成",
      progress: 1,
      current: _0x58101e.length,
      total: _0x58101e.length
    });
    return {
      success: true,
      canceled: false,
      projectPath: _0x506c86,
      projectName: _0x37fe81 + " - 导入",
      filename: NodePathDefault.basename(_0x506c86),
      projectType: PROJECT_PACKAGE_TYPE_CANVAS,
      data: _0x275e7b,
      assetsCount: _0x58101e.length,
      sourcePackagePath: packagePath
    };
  } finally {
    rmSync(_0x26d86d, {
      recursive: true,
      force: true
    });
  }
}
export const projectPackageInternals = {
  collectRemoteMediaReferences: collectRemoteMediaReferences,
  rewriteProjectLocalReferences: rewriteProjectLocalReferences,
  normalizeArchivePath: normalizeArchivePath,
  allocateImportedAssetTarget: allocateImportedAssetTarget,
  normalizeProjectPackageType: normalizeProjectPackageType
};
