import { getCanvasMediaSchedulerStats } from "../modules/canvasMediaScheduler.js";
import { getPerfProbeSnapshot } from "../modules/perf/perfProbe.js";
import { getDiagnosticOperationsSnapshot } from "./operationDiagnostics.js";
const REPORT_SCHEMA_VERSION = 1;
const MAX_DIAGNOSTIC_NODES = 12;
const MAX_LIST_ITEMS = 6;
const MAX_DOM_MEDIA = 8;
function toText(_0x25c930) {
  return String(_0x25c930 || "").trim();
}
function toNumber(_0x2378e1, _0xd439c5 = 0) {
  const _0x5a9c39 = Number(_0x2378e1);
  if (Number.isFinite(_0x5a9c39)) {
    return _0x5a9c39;
  } else {
    return _0xd439c5;
  }
}
function normalizeIndex(_0x455ab5, _0x30af64 = Infinity) {
  const _0x27e81d = Math.max(0, Math.trunc(toNumber(_0x455ab5, 0)));
  if (!Number.isFinite(_0x30af64)) {
    return _0x27e81d;
  }
  return Math.min(Math.max(0, _0x30af64 - 1), _0x27e81d);
}
function hashText(_0x492a09) {
  const _0x44d886 = toText(_0x492a09);
  let _0x54963e = 2166136261;
  for (let _0x1500a8 = 0; _0x1500a8 < _0x44d886.length; _0x1500a8 += 1) {
    _0x54963e ^= _0x44d886.charCodeAt(_0x1500a8);
    _0x54963e = Math.imul(_0x54963e, 16777619);
  }
  return (_0x54963e >>> 0).toString(36);
}
function normalizeComparableRef(_0x1bdb29) {
  let _0x18c8b1 = toText(_0x1bdb29).replace(/\\/g, "/");
  if (!_0x18c8b1) {
    return "";
  }
  try {
    _0x18c8b1 = decodeURIComponent(_0x18c8b1);
  } catch {}
  _0x18c8b1 = _0x18c8b1.split("#")[0].split("?")[0].replace(/\\/g, "/").toLowerCase();
  _0x18c8b1 = _0x18c8b1.replace(/^https?:\/\/[^/]+\//, "");
  _0x18c8b1 = _0x18c8b1.replace(/^file:\/\/\/?/, "");
  _0x18c8b1 = _0x18c8b1.replace(/^\/+/, "");
  return _0x18c8b1;
}
function getRefKind(_0x1fa5ce) {
  const _0x43a178 = toText(_0x1fa5ce);
  if (!_0x43a178) {
    return "empty";
  }
  if (/^data:/i.test(_0x43a178)) {
    return "data";
  }
  if (/^blob:/i.test(_0x43a178)) {
    return "blob";
  }
  if (/^aic-local-preview:/i.test(_0x43a178)) {
    return "localPreview";
  }
  if (/^https?:/i.test(_0x43a178)) {
    return "remote";
  }
  if (/^file:/i.test(_0x43a178)) {
    return "file";
  }
  return "local";
}
function getRefExtension(_0x5bec5b) {
  const comparableRef = normalizeComparableRef(_0x5bec5b);
  const _0x872dde = comparableRef.match(/\.([a-z0-9]{1,8})$/i);
  if (_0x872dde) {
    return "." + _0x872dde[1].toLowerCase();
  } else {
    return "";
  }
}
function sanitizeMediaRef(_0x4e6a1c) {
  const _0x542711 = toText(_0x4e6a1c);
  if (!_0x542711) {
    return {
      present: false
    };
  }
  const refExtension = getRefExtension(_0x542711);
  return {
    present: true,
    kind: getRefKind(_0x542711),
    ext: refExtension,
    hash: hashText(normalizeComparableRef(_0x542711) || _0x542711),
    isImage: /\.(?:png|jpe?g|webp|gif|avif|bmp)$/i.test(refExtension),
    isVideo: /\.(?:mp4|mov|webm|m4v|avi|mkv)$/i.test(refExtension),
    length: _0x542711.length
  };
}
function getPrimaryListItem(_0x5e5e59, _0x2f8573 = 0) {
  if (!Array.isArray(_0x5e5e59) || _0x5e5e59.length === 0) {
    return null;
  }
  const index = normalizeIndex(_0x2f8573, _0x5e5e59.length);
  return _0x5e5e59[index] || _0x5e5e59[0] || null;
}
function pushCandidate(_0x4639cc, _0x429606, _0x1e1cbf) {
  const _0x4f6cf4 = toText(_0x1e1cbf);
  if (!_0x4f6cf4) {
    return;
  }
  const comparableRef = normalizeComparableRef(_0x4f6cf4);
  _0x4639cc.push({
    label: _0x429606,
    comparable: comparableRef,
    ref: sanitizeMediaRef(_0x4f6cf4)
  });
}
function collectVideoPosterCandidates(_0x228cac = {}) {
  const _0x9142dc = Array.isArray(_0x228cac.videos) ? _0x228cac.videos : [];
  const index = normalizeIndex(_0x228cac.mainVideoIndex, _0x9142dc.length || 1);
  const primaryListItem = getPrimaryListItem(_0x9142dc, index);
  const _0x2dff5a = [];
  const _0x5b6b68 = (_0x4ca471, _0x55d0d4) => {
    if (!_0x4ca471 || typeof _0x4ca471 !== "object") {
      return;
    }
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".posterLocalPath", _0x4ca471.posterLocalPath);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".thumbLocalPath", _0x4ca471.thumbLocalPath);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".previewLocalPath", _0x4ca471.previewLocalPath);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".thumbnailLocalPath", _0x4ca471.thumbnailLocalPath);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".posterUrl", _0x4ca471.posterUrl);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".thumbUrl", _0x4ca471.thumbUrl);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".previewUrl", _0x4ca471.previewUrl);
    pushCandidate(_0x2dff5a, _0x55d0d4 + ".thumbnailUrl", _0x4ca471.thumbnailUrl);
  };
  if (primaryListItem) {
    _0x5b6b68(primaryListItem, "videos[" + index + "]");
  }
  _0x5b6b68(_0x228cac, "node");
  _0x9142dc.slice(0, MAX_LIST_ITEMS).forEach((_0x1e985f, _0x339e2e) => {
    if (_0x339e2e === index) {
      return;
    }
    _0x5b6b68(_0x1e985f, "videos[" + _0x339e2e + "]");
  });
  return _0x2dff5a;
}
function collectVideoSourceCandidates(_0x48d7e1 = {}) {
  const _0xfb96b2 = Array.isArray(_0x48d7e1.videos) ? _0x48d7e1.videos : [];
  const index = normalizeIndex(_0x48d7e1.mainVideoIndex, _0xfb96b2.length || 1);
  const primaryListItem = getPrimaryListItem(_0xfb96b2, index);
  const _0x4150b9 = [];
  const _0x418665 = (_0x179f3d, _0x377d8e) => {
    if (!_0x179f3d || typeof _0x179f3d !== "object") {
      return;
    }
    pushCandidate(_0x4150b9, _0x377d8e + ".displayLocalPath", _0x179f3d.displayLocalPath);
    pushCandidate(_0x4150b9, _0x377d8e + ".localPath", _0x179f3d.localPath);
    pushCandidate(_0x4150b9, _0x377d8e + ".videoLocalPath", _0x179f3d.videoLocalPath);
    pushCandidate(_0x4150b9, _0x377d8e + ".videoUrl", _0x179f3d.videoUrl);
    pushCandidate(_0x4150b9, _0x377d8e + ".src", _0x179f3d.src);
    pushCandidate(_0x4150b9, _0x377d8e + ".url", _0x179f3d.url);
    pushCandidate(_0x4150b9, _0x377d8e + ".resultUrl", _0x179f3d.resultUrl);
  };
  if (primaryListItem) {
    _0x418665(primaryListItem, "videos[" + index + "]");
  }
  _0x418665(_0x48d7e1, "node");
  _0xfb96b2.slice(0, MAX_LIST_ITEMS).forEach((_0x1c4761, _0x1a2afb) => {
    if (_0x1a2afb === index) {
      return;
    }
    _0x418665(_0x1c4761, "videos[" + _0x1a2afb + "]");
  });
  return _0x4150b9;
}
function matchCandidateLabels(_0x4e66e5, _0x1ac2bb = []) {
  const comparableRef = normalizeComparableRef(_0x4e66e5);
  if (!comparableRef) {
    return [];
  }
  const _0x24c22e = [];
  for (const _0x301535 of _0x1ac2bb) {
    if (_0x301535.comparable && _0x301535.comparable === comparableRef) {
      _0x24c22e.push(_0x301535.label);
    }
  }
  return _0x24c22e;
}
function getElementSrc(_0x5512e7) {
  return toText(_0x5512e7?.currentSrc || _0x5512e7?.src || _0x5512e7?.getAttribute?.("src") || _0x5512e7?.getAttribute?.("poster") || "");
}
function getVideoSrc(_0x1611d6) {
  return toText(_0x1611d6?.currentSrc || _0x1611d6?.src || _0x1611d6?.getAttribute?.("src") || _0x1611d6?.querySelector?.("source")?.src || _0x1611d6?.querySelector?.("source")?.getAttribute?.("src") || "");
}
function escapeAttr(_0x36f0ae) {
  return String(_0x36f0ae || "").replace(/\\/g, "\\\\").replace(/"/g, "\\\"");
}
function queryNodeDom(element_1fab1d, _0x3a01c5) {
  if (!element_1fab1d || !_0x3a01c5) {
    return {};
  }
  const _0x331d5b = escapeAttr(_0x3a01c5);
  const _0x58265f = element_1fab1d.getElementById?.(_0x3a01c5) || element_1fab1d.querySelector?.(".v2-node[data-node-id=\"" + _0x331d5b + "\"]") || null;
  const _0x547644 = element_1fab1d.querySelector?.(".v2-fast-preview-node[data-node-id=\"" + _0x331d5b + "\"]") || null;
  return {
    wrapper: _0x58265f,
    fastPreview: _0x547644
  };
}
function summarizeImageElement(_0x59ca40, _0x4fd28a = []) {
  const elementSrc = getElementSrc(_0x59ca40);
  return {
    className: toText(_0x59ca40?.className),
    src: {
      ...sanitizeMediaRef(elementSrc),
      matches: matchCandidateLabels(elementSrc, _0x4fd28a)
    },
    complete: _0x59ca40?.complete !== false,
    naturalWidth: toNumber(_0x59ca40?.naturalWidth ?? _0x59ca40?.width, 0),
    display: toText(_0x59ca40?.style?.display),
    visibility: toText(_0x59ca40?.style?.visibility),
    opacity: toText(_0x59ca40?.style?.opacity)
  };
}
function summarizeVideoElement(_0x5c8586, _0x5c23b2 = [], _0x54ee77 = []) {
  const videoSrc = getVideoSrc(_0x5c8586);
  const _0x224f08 = toText(_0x5c8586?.poster || _0x5c8586?.getAttribute?.("poster"));
  return {
    src: {
      ...sanitizeMediaRef(videoSrc),
      matches: matchCandidateLabels(videoSrc, _0x5c23b2)
    },
    poster: {
      ...sanitizeMediaRef(_0x224f08),
      matches: matchCandidateLabels(_0x224f08, _0x54ee77)
    },
    readyState: toNumber(_0x5c8586?.readyState, 0),
    networkState: toNumber(_0x5c8586?.networkState, 0),
    mediaErrorCode: toNumber(_0x5c8586?.error?.code, 0),
    preload: toText(_0x5c8586?.preload || _0x5c8586?.getAttribute?.("preload")),
    paused: _0x5c8586?.paused !== false,
    display: toText(_0x5c8586?.style?.display),
    visibility: toText(_0x5c8586?.style?.visibility),
    opacity: toText(_0x5c8586?.style?.opacity)
  };
}
function summarizeNodeData(node = {}) {
  const _0x1286da = Array.isArray(node.videos) ? node.videos : [];
  const _0x8a0ae2 = Array.isArray(node.images) ? node.images : [];
  return {
    id: toText(node.id),
    type: toText(node.type),
    selected: false,
    geometry: {
      x: toNumber(node.x, 0),
      y: toNumber(node.y, 0),
      width: toNumber(node.width, 0),
      height: toNumber(node.height, 0)
    },
    mediaIndexes: {
      mainVideoIndex: normalizeIndex(node.mainVideoIndex, _0x1286da.length || 1),
      mainImageIndex: normalizeIndex(node.mainImageIndex, _0x8a0ae2.length || 1),
      videosLength: _0x1286da.length,
      imagesLength: _0x8a0ae2.length
    },
    taskState: {
      isGenerating: node.isGenerating === true,
      jobStatus: toText(node.jobStatus),
      rhTaskStatus: toText(node.rhTaskStatus),
      dreaminaTaskStatus: toText(node.dreaminaTaskStatus),
      asyncTaskStatus: toText(node.asyncTaskStatus),
      mediaUnavailable: node.mediaUnavailable === true
    }
  };
}
function summarizeNodeDom(_0x344b0a, _0x55e845) {
  const _0x2c45dd = toText(_0x344b0a?.id);
  const {
    wrapper: wrapper,
    fastPreview: fastPreview
  } = queryNodeDom(_0x55e845, _0x2c45dd);
  const videoPosterCandidates = collectVideoPosterCandidates(_0x344b0a);
  const videoSourceCandidates = collectVideoSourceCandidates(_0x344b0a);
  const _0x1e0f31 = fastPreview?.querySelector?.(".v2-fast-preview-media") || fastPreview?.querySelector?.("img") || null;
  const elementSrc = getElementSrc(_0x1e0f31);
  const _0x5e9b09 = wrapper?.querySelector?.(".source-video-poster-frame") || wrapper?.querySelector?.(".ai-video-deferred-poster") || null;
  const elementSrc2 = getElementSrc(_0x5e9b09);
  const _0x4e246e = Array.from(wrapper?.querySelectorAll?.("img") || []).slice(0, MAX_DOM_MEDIA).map(_0x3fb129 => summarizeImageElement(_0x3fb129, videoPosterCandidates));
  const _0x4b79d8 = Array.from(wrapper?.querySelectorAll?.("video") || []).slice(0, MAX_DOM_MEDIA).map(_0x4d1346 => summarizeVideoElement(_0x4d1346, videoSourceCandidates, videoPosterCandidates));
  return {
    mounted: !!wrapper,
    hasFastPreview: !!fastPreview,
    detailStage: toText(wrapper?.dataset?.detailStage),
    mediaLod: toText(wrapper?.dataset?.mediaLod),
    className: toText(wrapper?.className).slice(0, 240),
    actual: {
      fastPreviewSrc: {
        ...sanitizeMediaRef(elementSrc),
        matches: matchCandidateLabels(elementSrc, videoPosterCandidates)
      },
      posterFrameSrc: {
        ...sanitizeMediaRef(elementSrc2),
        matches: matchCandidateLabels(elementSrc2, videoPosterCandidates)
      },
      imageElements: _0x4e246e,
      videoElements: _0x4b79d8
    },
    expected: {
      posterCandidates: videoPosterCandidates.slice(0, MAX_LIST_ITEMS).map(_0x460c8e => ({
        label: _0x460c8e.label,
        ref: _0x460c8e.ref
      })),
      videoSourceCandidates: videoSourceCandidates.slice(0, MAX_LIST_ITEMS).map(_0x5963b1 => ({
        label: _0x5963b1.label,
        ref: _0x5963b1.ref
      }))
    }
  };
}
function getProblemLayer(_0x331a38) {
  const type = _0x331a38?.type || "";
  if (!type.includes("video")) {
    return null;
  }
  const mainVideoIndex = _0x331a38.mediaIndexes?.mainVideoIndex ?? 0;
  const _0x2e2877 = "videos[" + mainVideoIndex + "]";
  const matches = _0x331a38.dom?.actual?.fastPreviewSrc?.matches || [];
  const matches2 = _0x331a38.dom?.actual?.posterFrameSrc?.matches || [];
  const _0x4a1553 = _0x1faabd => _0x1faabd.find(_0x4ac251 => /^videos\[\d+\]\./.test(_0x4ac251) && !_0x4ac251.startsWith(_0x2e2877));
  if (matches.length > 0 && !matches.some(_0x48b92f => _0x48b92f.startsWith(_0x2e2877))) {
    return {
      code: "fast_preview_poster_mismatch",
      severity: "warn",
      message: "Fast preview poster does not match videos[mainVideoIndex].",
      likelyLayer: "fastPreviewLayer",
      evidence: {
        mainVideoIndex: mainVideoIndex,
        actualFastPreviewMatches: matches,
        unexpectedMatch: _0x4a1553(matches) || ""
      }
    };
  }
  if (matches2.length > 0 && !matches2.some(_0x5f00c3 => _0x5f00c3.startsWith(_0x2e2877))) {
    return {
      code: "poster_frame_mismatch",
      severity: "warn",
      message: "Poster frame does not match videos[mainVideoIndex].",
      likelyLayer: "nodePosterResolver",
      evidence: {
        mainVideoIndex: mainVideoIndex,
        actualPosterMatches: matches2,
        unexpectedMatch: _0x4a1553(matches2) || ""
      }
    };
  }
  return null;
}
function getDocumentBodyClasses(_0x2afc9b) {
  const _0x590e73 = toText(_0x2afc9b?.body?.className);
  if (_0x590e73) {
    return _0x590e73.split(/\s+/).filter(Boolean).slice(0, 20);
  }
  const classList = _0x2afc9b?.body?.classList;
  if (!classList || typeof classList[Symbol.iterator] !== "function") {
    return [];
  }
  return Array.from(classList).slice(0, 20);
}
function collectCandidateNodeIds(_0x5c6833 = {}, _0x3d7454) {
  const _0x3962dd = Array.isArray(_0x5c6833.selectedNodeIds) ? _0x5c6833.selectedNodeIds : [];
  const _0x24748d = [];
  const _0x59e8f0 = _0x3068da => {
    const _0x14f0e6 = toText(_0x3068da);
    if (_0x14f0e6 && !_0x24748d.includes(_0x14f0e6)) {
      _0x24748d.push(_0x14f0e6);
    }
  };
  _0x3962dd.forEach(_0x59e8f0);
  for (const _0x338a20 of _0x3d7454?.querySelectorAll?.("#v2-canvas .v2-node, #v2-canvas .v2-fast-preview-node") || []) {
    _0x59e8f0(_0x338a20?.id || _0x338a20?.dataset?.nodeId);
    if (_0x24748d.length >= MAX_DIAGNOSTIC_NODES) {
      break;
    }
  }
  for (const _0x517f4b of Object.values(_0x5c6833.nodes || {})) {
    const _0x5e8622 = toText(_0x517f4b?.type).toLowerCase();
    if (_0x5e8622.includes("video") || _0x5e8622.includes("image")) {
      _0x59e8f0(_0x517f4b?.id);
    }
    if (_0x24748d.length >= MAX_DIAGNOSTIC_NODES) {
      break;
    }
  }
  return _0x24748d.slice(0, MAX_DIAGNOSTIC_NODES);
}
function buildAiAnalysis(_0x1006da = []) {
  const _0x4eeca1 = [];
  for (const _0x44e790 of _0x1006da) {
    const problemLayer = getProblemLayer(_0x44e790);
    if (problemLayer) {
      _0x4eeca1.push({
        nodeId: _0x44e790.id,
        nodeType: _0x44e790.type,
        ...problemLayer
      });
    }
    const imageElements = _0x44e790.dom?.actual?.imageElements || [];
    const videoElements = _0x44e790.dom?.actual?.videoElements || [];
    const _0x4ad5b7 = imageElements.filter(_0x4474ce => _0x4474ce.src.present && _0x4474ce.complete && _0x4474ce.naturalWidth === 0).length;
    const _0x422f2c = videoElements.map(_0x3cf7a0 => _0x3cf7a0.mediaErrorCode).filter(Boolean);
    if (_0x4ad5b7 || _0x422f2c.length) {
      _0x4eeca1.push({
        nodeId: _0x44e790.id,
        nodeType: _0x44e790.type,
        code: "media_load_failed",
        severity: "warn",
        message: "Mounted media reports an image load or video playback error.",
        likelyLayer: "mediaLoading",
        evidence: {
          brokenImageCount: _0x4ad5b7,
          mediaErrorCodes: _0x422f2c
        }
      });
    }
  }
  return {
    detection: "rules",
    summary: _0x4eeca1.length > 0 ? "Potential media resolution issues were detected. See findings for the likely layer." : "No supported media issue was detected in the sampled nodes; this does not rule out other failures.",
    findings: _0x4eeca1,
    nextChecks: _0x4eeca1.length > 0 ? ["Compare actualFastPreviewMatches with videos[mainVideoIndex].", "Check whether top-level node poster fields are stale mirrors of another result.", "For media_load_failed, inspect resource_load_failed events and browser media error codes."] : ["If the user still sees a mismatch, ask them to select the problematic node and generate a new diagnostics package."]
  };
}
export function createAiDiagnosticsReport({
  graphStore = null,
  state = null,
  documentRef = typeof document !== "undefined" ? document : null,
  reason = "settings_diagnostics_package"
} = {}) {
  const _0x229c28 = state || graphStore?.getStateRaw?.() || graphStore?.getState?.() || {};
  const nodes = _0x229c28.nodes || {};
  const candidateNodeIds = collectCandidateNodeIds(_0x229c28, documentRef);
  const set = new Set(Array.isArray(_0x229c28.selectedNodeIds) ? _0x229c28.selectedNodeIds.map(String) : []);
  const _0x578167 = candidateNodeIds.map(_0x112eaa => nodes[_0x112eaa]).filter(Boolean).map(_0x17adc2 => {
    const _0x3b5798 = summarizeNodeData(_0x17adc2);
    _0x3b5798.selected = set.has(_0x3b5798.id);
    _0x3b5798.dom = summarizeNodeDom(_0x17adc2, documentRef);
    return _0x3b5798;
  });
  const _0x4f0231 = {
    schemaVersion: REPORT_SCHEMA_VERSION,
    generatedAt: new Date().toISOString(),
    reason: toText(reason) || "settings_diagnostics_package",
    privacy: "No project JSON, asset files, prompts, API keys, or raw media paths are included. Media references are represented by kind/ext/hash only.",
    canvas: {
      nodeCount: Object.keys(nodes).length,
      edgeCount: Object.keys(_0x229c28.edges || {}).length,
      selectedNodeIds: Array.from(set).slice(0, MAX_DIAGNOSTIC_NODES),
      viewport: {
        x: toNumber(_0x229c28.viewport?.x, 0),
        y: toNumber(_0x229c28.viewport?.y, 0),
        zoom: toNumber(_0x229c28.viewport?.zoom, 1)
      },
      bodyClasses: getDocumentBodyClasses(documentRef),
      mountedNodeCount: documentRef?.querySelectorAll?.("#v2-canvas .v2-node")?.length || 0,
      fastPreviewCount: documentRef?.querySelectorAll?.("#v2-canvas .v2-fast-preview-node")?.length || 0,
      videoElementCount: documentRef?.querySelectorAll?.("#v2-canvas video")?.length || 0
    },
    mediaScheduler: getCanvasMediaSchedulerStats(),
    operations: getDiagnosticOperationsSnapshot(),
    coverage: {
      sampledNodes: _0x578167.length,
      totalNodes: Object.keys(nodes).length,
      maxNodes: MAX_DIAGNOSTIC_NODES,
      sampledOnly: _0x578167.length < Object.keys(nodes).length,
      limitations: ["Current canvas only; selected nodes are sampled first.", "A snapshot cannot prove UI responsiveness or that a save reached disk."]
    },
    performance: getPerfProbeSnapshot(),
    nodes: _0x578167
  };
  return {
    ..._0x4f0231,
    aiAnalysis: buildAiAnalysis(_0x578167)
  };
}
