import AppStoreDefault from "../core/stores/appStore.js";
import { generateId, getViewportScreenCenter, screenToWorld } from "../core/math.js";
import { t } from "../i18n/index.js";
import { commit } from "./history.js";
import { applyFeatureSelectionsToNodeData } from "./featureSelectionMemory.js";
import { createBatchSpawnLayoutNearNode, calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { createWebImageSourceNode, createWebVideoSourceNode, getAIGenerationDefaultSizeByType, getNodeDefaultSize } from "../services/fileService.js";
import { REVERSE_IMAGE_PROMPT_PRESET_PROMPT } from "./promptPresets.js";
import { buildImageSchemaAspectRatioDisplayPatch } from "../components/shared/generationDisplayPolicy.js";
const MAX_BATCH_CREATE_COUNT = 60;
const MAX_VIDEO_CREATE_COUNT = 12;
const MIN_EXTRACT_IMAGE_WIDTH = 96;
const MIN_EXTRACT_IMAGE_HEIGHT = 96;
const MIN_EXTRACT_IMAGE_AREA = 12000;
const STREAM_MEDIA_URL_EXTENSION_RE = /\.(?:m3u8|mpd|m4s)(?:[?#].*)?$/i;
const WEB_PREVIEW_REVERSE_IMAGE_PROMPT_NODE_NAME = "反推提示词-创建";
function webPreviewCaptureText(_0xd11805, _0x1cc4ce = {}) {
  return t("webPreview.capture." + _0xd11805, _0x1cc4ce);
}
function dispatchWebPreviewPickerSync(_0x38eb26) {
  const window = globalThis.window;
  if (typeof window?.dispatchEvent !== "function") {
    return;
  }
  try {
    const _0x443a14 = typeof globalThis.CustomEvent === "function" ? new CustomEvent("web-preview:force-sync", {
      detail: {
        reason: _0x38eb26
      }
    }) : {
      type: "web-preview:force-sync",
      detail: {
        reason: _0x38eb26
      }
    };
    window.dispatchEvent(_0x443a14);
  } catch {}
}
function normalizeHttpUrl(_0x376d22) {
  const _0x51e410 = String(_0x376d22 || "").trim();
  if (!_0x51e410) {
    return "";
  }
  try {
    const uRL = new URL(_0x51e410, globalThis.location?.href || "https://example.invalid/");
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    uRL.username = "";
    uRL.password = "";
    return uRL.href;
  } catch {
    return "";
  }
}
function getGraphState(_0x4fe741 = AppStoreDefault) {
  return _0x4fe741.getStateRaw?.() || _0x4fe741.getState?.() || {};
}
function getPlainObject(_0x309ab4) {
  if (_0x309ab4 && typeof _0x309ab4 === "object" && !Array.isArray(_0x309ab4)) {
    return _0x309ab4;
  } else {
    return {};
  }
}
function getImagePromptAspectRatioValue(_0x528b36 = {}) {
  const plainObject = getPlainObject(_0x528b36.generationParams);
  return String(plainObject.aspectRatio || _0x528b36.aspectRatio || "").trim();
}
function applyRememberedImagePromptDisplayState(_0x38e244, _0x3570f1 = AppStoreDefault) {
  const graphState = getGraphState(_0x3570f1);
  const featureSelectionsToNodeData = applyFeatureSelectionsToNodeData(_0x38e244, graphState.ui?.featureSelections || {});
  const imagePromptAspectRatioValue = getImagePromptAspectRatioValue(featureSelectionsToNodeData);
  if (!imagePromptAspectRatioValue) {
    return featureSelectionsToNodeData;
  }
  const imageSchemaAspectRatioDisplayPatch = buildImageSchemaAspectRatioDisplayPatch({
    store: _0x3570f1,
    nodeId: featureSelectionsToNodeData.id,
    nodeData: featureSelectionsToNodeData,
    ratioValue: imagePromptAspectRatioValue,
    minSide: Math.min(Math.max(1, Number(featureSelectionsToNodeData.width) || 1), Math.max(1, Number(featureSelectionsToNodeData.height) || 1))
  });
  return {
    ...featureSelectionsToNodeData,
    ...(imageSchemaAspectRatioDisplayPatch.width ? {
      width: imageSchemaAspectRatioDisplayPatch.width
    } : {}),
    ...(imageSchemaAspectRatioDisplayPatch.height ? {
      height: imageSchemaAspectRatioDisplayPatch.height
    } : {})
  };
}
function getAnchorNode(_0x55fd07, _0x1be150 = AppStoreDefault) {
  const graphState = getGraphState(_0x1be150);
  return graphState.nodes?.[_0x55fd07] || null;
}
function isExtractableImageSize(_0x448b66, _0x2c2c1d) {
  const _0x169828 = Math.max(0, Math.round(Number(_0x448b66 || 0) || 0));
  const _0xdc598c = Math.max(0, Math.round(Number(_0x2c2c1d || 0) || 0));
  if (!_0x169828 || !_0xdc598c) {
    return true;
  }
  return _0x169828 >= MIN_EXTRACT_IMAGE_WIDTH && _0xdc598c >= MIN_EXTRACT_IMAGE_HEIGHT && _0x169828 * _0xdc598c >= MIN_EXTRACT_IMAGE_AREA;
}
function normalizeImageCandidate(node = {}) {
  const httpUrl = normalizeHttpUrl(node?.url);
  if (!httpUrl) {
    return null;
  }
  const _0x52e2b6 = {
    url: httpUrl,
    title: String(node?.title || node?.alt || webPreviewCaptureText("fallback.image")).trim().slice(0, 160),
    pageUrl: normalizeHttpUrl(node?.pageUrl || node?.sourceUrl || ""),
    pageTitle: String(node?.pageTitle || "").trim().slice(0, 160),
    nodeId: String(node?.nodeId || "").trim(),
    tabId: String(node?.tabId || "").trim(),
    width: Math.max(0, Math.round(Number(node?.width || 0) || 0)),
    height: Math.max(0, Math.round(Number(node?.height || 0) || 0))
  };
  if (!isExtractableImageSize(_0x52e2b6.width, _0x52e2b6.height)) {
    return null;
  }
  return _0x52e2b6;
}
function normalizeImageCandidates(_0x200f7f = []) {
  const set = new Set();
  const _0x32610e = [];
  for (const _0x5831d5 of Array.isArray(_0x200f7f) ? _0x200f7f : []) {
    const imageCandidate = normalizeImageCandidate(_0x5831d5);
    if (!imageCandidate || set.has(imageCandidate.url)) {
      continue;
    }
    set.add(imageCandidate.url);
    _0x32610e.push(imageCandidate);
  }
  return _0x32610e;
}
function isStreamMediaUrl(_0x4c08b9) {
  const httpUrl = normalizeHttpUrl(_0x4c08b9);
  if (!httpUrl) {
    return false;
  }
  try {
    return STREAM_MEDIA_URL_EXTENSION_RE.test(new URL(httpUrl).pathname);
  } catch {
    return false;
  }
}
function normalizeVideoCandidate(asset = {}) {
  const httpUrl = normalizeHttpUrl(asset?.url);
  if (!httpUrl || isStreamMediaUrl(httpUrl)) {
    return null;
  }
  return {
    kind: "video",
    url: httpUrl,
    title: String(asset?.title || webPreviewCaptureText("fallback.video")).trim().slice(0, 160),
    pageUrl: normalizeHttpUrl(asset?.pageUrl || asset?.sourceUrl || ""),
    pageTitle: String(asset?.pageTitle || "").trim().slice(0, 160),
    nodeId: String(asset?.nodeId || "").trim(),
    tabId: String(asset?.tabId || "").trim(),
    width: Math.max(0, Math.round(Number(asset?.width || 0) || 0)),
    height: Math.max(0, Math.round(Number(asset?.height || 0) || 0)),
    duration: Math.max(0, Number(asset?.duration || 0) || 0),
    mimeType: String(asset?.mimeType || "").trim(),
    sourceType: String(asset?.sourceType || "").trim().toLowerCase()
  };
}
function normalizeVideoCandidates(_0x58d5ad = []) {
  const set = new Set();
  const _0x41b800 = [];
  for (const _0x3260df of Array.isArray(_0x58d5ad) ? _0x58d5ad : []) {
    const videoCandidate = normalizeVideoCandidate(_0x3260df);
    if (!videoCandidate || set.has(videoCandidate.url)) {
      continue;
    }
    set.add(videoCandidate.url);
    _0x41b800.push(videoCandidate);
  }
  return _0x41b800;
}
function getViewportCenterTopLeft(node, _0x5e00d1 = AppStoreDefault) {
  const graphState = getGraphState(_0x5e00d1);
  const {
    x: x,
    y: y
  } = getViewportScreenCenter(graphState.viewport || {}, globalThis.window?.innerWidth || 1280, globalThis.window?.innerHeight || 720);
  const _0x2ae57e = screenToWorld(x, y, graphState.viewport || {});
  return {
    x: _0x2ae57e.x - node.width / 2,
    y: _0x2ae57e.y - node.height / 2
  };
}
function getSingleNodeSpawnPosition({
  nodeId: _0x38051d,
  storeInstance = AppStoreDefault,
  size: _0x284528
} = {}) {
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0x38051d, storeInstance);
  if (anchorNode) {
    return calcSafeSpawnPosNearNode(graphState.nodes || {}, anchorNode, _0x284528.width, _0x284528.height);
  } else {
    return getViewportCenterTopLeft(_0x284528, storeInstance);
  }
}
export function createWebPreviewTextNodeFromSelection({
  nodeId: _0x10c493,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit
} = {}) {
  const _0x578899 = String(payload?.text || "").trim();
  if (!_0x578899) {
    return null;
  }
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType("ai-text");
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0x10c493 || payload?.nodeId, storeInstance);
  const _0x35f612 = anchorNode ? calcSafeSpawnPosNearNode(graphState.nodes || {}, anchorNode, aIGenerationDefaultSizeByType.width, aIGenerationDefaultSizeByType.height) : getViewportCenterTopLeft(aIGenerationDefaultSizeByType, storeInstance);
  const id = generateId("ai-text");
  const _0x2a5b71 = {
    id: id,
    type: "ai-text",
    x: _0x35f612.x,
    y: _0x35f612.y,
    width: aIGenerationDefaultSizeByType.width,
    height: aIGenerationDefaultSizeByType.height,
    name: webPreviewCaptureText("nodeNames.generatedText"),
    prompt: _0x578899,
    webPageUrl: normalizeHttpUrl(payload?.pageUrl || ""),
    webSourceTitle: String(payload?.webSourceTitle || "").trim().slice(0, 160)
  };
  storeInstance.addNode?.(_0x2a5b71);
  storeInstance.setSelectedNodes?.([id]);
  commitFn?.();
  return _0x2a5b71;
}
export function createWebPreviewSourceTextNodeFromSelection({
  nodeId: _0x55c103,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit
} = {}) {
  const _0x5414e7 = String(payload?.text || "").trim();
  if (!_0x5414e7) {
    return null;
  }
  const nodeDefaultSize = getNodeDefaultSize("source-text");
  const singleNodeSpawnPosition = getSingleNodeSpawnPosition({
    nodeId: _0x55c103 || payload?.nodeId,
    storeInstance: storeInstance,
    size: nodeDefaultSize
  });
  const id = generateId("source-text");
  const _0x28be8c = {
    id: id,
    type: "source-text",
    x: singleNodeSpawnPosition.x,
    y: singleNodeSpawnPosition.y,
    width: nodeDefaultSize.width,
    height: nodeDefaultSize.height,
    name: webPreviewCaptureText("nodeNames.sourceText"),
    content: _0x5414e7,
    webPageUrl: normalizeHttpUrl(payload?.pageUrl || ""),
    webSourceTitle: String(payload?.webSourceTitle || "").trim().slice(0, 160)
  };
  storeInstance.addNode?.(_0x28be8c);
  storeInstance.setSelectedNodes?.([id]);
  commitFn?.();
  return _0x28be8c;
}
export function createWebPreviewImagePromptNodeFromSelection({
  nodeId: _0x364458,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit
} = {}) {
  const _0x285d7a = String(payload?.text || "").trim();
  if (!_0x285d7a) {
    return null;
  }
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType("ai-image");
  const rememberedImagePromptDisplayState = applyRememberedImagePromptDisplayState({
    id: generateId("ai-image"),
    type: "ai-image",
    width: aIGenerationDefaultSizeByType.width,
    height: aIGenerationDefaultSizeByType.height,
    name: webPreviewCaptureText("nodeNames.imagePrompt"),
    prompt: _0x285d7a,
    webPageUrl: normalizeHttpUrl(payload?.pageUrl || ""),
    webSourceTitle: String(payload?.webSourceTitle || "").trim().slice(0, 160)
  }, storeInstance);
  const _0x1e0562 = {
    width: Math.max(1, Number(rememberedImagePromptDisplayState.width) || aIGenerationDefaultSizeByType.width),
    height: Math.max(1, Number(rememberedImagePromptDisplayState.height) || aIGenerationDefaultSizeByType.height)
  };
  const singleNodeSpawnPosition = getSingleNodeSpawnPosition({
    nodeId: _0x364458 || payload?.nodeId,
    storeInstance: storeInstance,
    size: _0x1e0562
  });
  const _0x22e380 = {
    ...rememberedImagePromptDisplayState,
    x: singleNodeSpawnPosition.x,
    y: singleNodeSpawnPosition.y,
    width: _0x1e0562.width,
    height: _0x1e0562.height
  };
  storeInstance.addNode?.(_0x22e380);
  storeInstance.setSelectedNodes?.([_0x22e380.id]);
  commitFn?.();
  return _0x22e380;
}
export function createWebPreviewVideoPromptNodeFromSelection({
  nodeId: _0x2d3bf2,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit
} = {}) {
  const _0x552b25 = String(payload?.text || "").trim();
  if (!_0x552b25) {
    return null;
  }
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType("ai-video");
  const singleNodeSpawnPosition = getSingleNodeSpawnPosition({
    nodeId: _0x2d3bf2 || payload?.nodeId,
    storeInstance: storeInstance,
    size: aIGenerationDefaultSizeByType
  });
  const id = generateId("ai-video");
  const _0x109131 = {
    id: id,
    type: "ai-video",
    x: singleNodeSpawnPosition.x,
    y: singleNodeSpawnPosition.y,
    width: aIGenerationDefaultSizeByType.width,
    height: aIGenerationDefaultSizeByType.height,
    name: webPreviewCaptureText("nodeNames.videoPrompt"),
    prompt: _0x552b25,
    webPageUrl: normalizeHttpUrl(payload?.pageUrl || ""),
    webSourceTitle: String(payload?.webSourceTitle || "").trim().slice(0, 160)
  };
  storeInstance.addNode?.(_0x109131);
  storeInstance.setSelectedNodes?.([id]);
  commitFn?.();
  return _0x109131;
}
export function createWebPreviewImageNodeFromContext({
  nodeId: _0x414218,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit,
  projectId = globalThis.window?.currentProjectId,
  importRemote = true,
  importRemoteAsset: _0x2f97cd
} = {}) {
  const imageCandidate = normalizeImageCandidate(payload);
  if (!imageCandidate) {
    return null;
  }
  const nodeDefaultSize = getNodeDefaultSize("source-image");
  const singleNodeSpawnPosition = getSingleNodeSpawnPosition({
    nodeId: _0x414218 || imageCandidate.nodeId,
    storeInstance: storeInstance,
    size: nodeDefaultSize
  });
  const webImageSourceNode = createWebImageSourceNode({
    payload: {
      ...imageCandidate,
      title: imageCandidate.title || imageCandidate.pageTitle || webPreviewCaptureText("fallback.image"),
      pageUrl: imageCandidate.pageUrl
    },
    worldX: singleNodeSpawnPosition.x,
    worldY: singleNodeSpawnPosition.y,
    storeInstance: storeInstance,
    projectId: projectId,
    select: true,
    importRemote: importRemote,
    importRemoteAsset: _0x2f97cd
  });
  if (webImageSourceNode) {
    commitFn?.();
  }
  return webImageSourceNode;
}
export function createWebPreviewReverseImagePromptNodes({
  nodeId: _0x3e6f68,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit,
  projectId = globalThis.window?.currentProjectId,
  importRemote = true,
  importRemoteAsset: _0x44eabe
} = {}) {
  const imageCandidate = normalizeImageCandidate(payload);
  if (!imageCandidate) {
    return null;
  }
  const nodeDefaultSize = getNodeDefaultSize("source-image");
  const singleNodeSpawnPosition = getSingleNodeSpawnPosition({
    nodeId: _0x3e6f68 || imageCandidate.nodeId,
    storeInstance: storeInstance,
    size: nodeDefaultSize
  });
  const webImageSourceNode = createWebImageSourceNode({
    payload: {
      ...imageCandidate,
      title: imageCandidate.title || imageCandidate.pageTitle || webPreviewCaptureText("fallback.image"),
      pageUrl: imageCandidate.pageUrl
    },
    worldX: singleNodeSpawnPosition.x,
    worldY: singleNodeSpawnPosition.y,
    storeInstance: storeInstance,
    projectId: projectId,
    select: false,
    importRemote: importRemote,
    importRemoteAsset: _0x44eabe
  });
  if (!webImageSourceNode) {
    return null;
  }
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType("ai-text");
  const graphState = getGraphState(storeInstance);
  const _0x45e002 = calcSafeSpawnPosNearNode({
    ...(graphState.nodes || {}),
    [webImageSourceNode.id]: webImageSourceNode
  }, webImageSourceNode, aIGenerationDefaultSizeByType.width, aIGenerationDefaultSizeByType.height);
  const id = generateId("ai-text");
  const _0xd0a8b3 = {
    id: id,
    type: "ai-text",
    x: _0x45e002.x,
    y: _0x45e002.y,
    width: aIGenerationDefaultSizeByType.width,
    height: aIGenerationDefaultSizeByType.height,
    name: WEB_PREVIEW_REVERSE_IMAGE_PROMPT_NODE_NAME,
    prompt: REVERSE_IMAGE_PROMPT_PRESET_PROMPT,
    webPageUrl: imageCandidate.pageUrl,
    webSourceTitle: (imageCandidate.pageTitle || imageCandidate.title || "").slice(0, 160)
  };
  const _0x4520b4 = {
    id: generateId("edge"),
    sourceId: webImageSourceNode.id,
    targetId: _0xd0a8b3.id
  };
  storeInstance.addNode?.(_0xd0a8b3);
  storeInstance.addEdge?.(_0x4520b4);
  storeInstance.setSelectedNodes?.([_0xd0a8b3.id]);
  commitFn?.();
  return {
    imageNode: webImageSourceNode,
    textNode: _0xd0a8b3,
    edge: _0x4520b4
  };
}
export function createBatchWebImageNodes({
  nodeId: _0x50c4bd,
  candidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  projectId = globalThis.window?.currentProjectId
} = {}) {
  const _0x153b08 = normalizeImageCandidates(candidates).slice(0, MAX_BATCH_CREATE_COUNT);
  if (!_0x153b08.length) {
    return [];
  }
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0x50c4bd, storeInstance);
  const nodeDefaultSize = getNodeDefaultSize("source-image");
  const _0x343699 = anchorNode ? createBatchSpawnLayoutNearNode({
    nodes: graphState.nodes || {},
    anchorNode: anchorNode,
    itemCount: _0x153b08.length,
    itemWidth: nodeDefaultSize.width,
    itemHeight: nodeDefaultSize.height
  }) : null;
  const _0x490561 = _0x343699 ? null : getViewportCenterTopLeft(nodeDefaultSize, storeInstance);
  const _0x4ecef5 = [];
  _0x153b08.forEach((_0x80cc31, _0x21a190) => {
    const _0x3a6c5e = _0x343699 ? _0x343699.getItemPosition(_0x21a190) : {
      x: _0x490561.x + _0x21a190 * 30,
      y: _0x490561.y + _0x21a190 * 30
    };
    const webImageSourceNode = createWebImageSourceNode({
      payload: {
        ..._0x80cc31,
        title: _0x80cc31.title || _0x80cc31.pageTitle || webPreviewCaptureText("fallback.image"),
        pageUrl: _0x80cc31.pageUrl
      },
      worldX: _0x3a6c5e.x,
      worldY: _0x3a6c5e.y,
      storeInstance: storeInstance,
      projectId: projectId,
      select: false
    });
    if (webImageSourceNode) {
      _0x4ecef5.push(webImageSourceNode);
    }
  });
  if (_0x4ecef5.length) {
    storeInstance.setSelectedNodes?.(_0x4ecef5.map(_0x304da1 => _0x304da1.id));
    commitFn?.();
  }
  return _0x4ecef5;
}
export function createBatchWebVideoNodes({
  nodeId: _0x2d0085,
  candidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  projectId = globalThis.window?.currentProjectId,
  rightsConfirmed = false,
  importRemoteAsset: _0x274e9f
} = {}) {
  const _0x552be5 = normalizeVideoCandidates(candidates).slice(0, MAX_VIDEO_CREATE_COUNT);
  if (!_0x552be5.length || rightsConfirmed !== true) {
    return [];
  }
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0x2d0085, storeInstance);
  const nodeDefaultSize = getNodeDefaultSize("source-video");
  const _0x4bf897 = anchorNode ? createBatchSpawnLayoutNearNode({
    nodes: graphState.nodes || {},
    anchorNode: anchorNode,
    itemCount: _0x552be5.length,
    itemWidth: nodeDefaultSize.width,
    itemHeight: nodeDefaultSize.height
  }) : null;
  const _0x52a284 = _0x4bf897 ? null : getViewportCenterTopLeft(nodeDefaultSize, storeInstance);
  const _0x400122 = [];
  _0x552be5.forEach((_0x474a6b, _0x3fe865) => {
    const _0x1e2819 = _0x4bf897 ? _0x4bf897.getItemPosition(_0x3fe865) : {
      x: _0x52a284.x + _0x3fe865 * 30,
      y: _0x52a284.y + _0x3fe865 * 30
    };
    const webVideoSourceNode = createWebVideoSourceNode({
      payload: {
        ..._0x474a6b,
        title: _0x474a6b.title || _0x474a6b.pageTitle || webPreviewCaptureText("fallback.video"),
        pageUrl: _0x474a6b.pageUrl,
        rightsConfirmed: rightsConfirmed
      },
      worldX: _0x1e2819.x,
      worldY: _0x1e2819.y,
      storeInstance: storeInstance,
      projectId: projectId,
      importRemoteAsset: _0x274e9f,
      select: false
    });
    if (webVideoSourceNode) {
      _0x400122.push(webVideoSourceNode);
    }
  });
  if (_0x400122.length) {
    storeInstance.setSelectedNodes?.(_0x400122.map(_0x4d5e3d => _0x4d5e3d.id));
    commitFn?.();
  }
  return _0x400122;
}
export function createBatchWebMediaNodes({
  nodeId: _0x2b09dd,
  imageCandidates = [],
  videoCandidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  projectId = globalThis.window?.currentProjectId,
  rightsConfirmed = false,
  importRemoteAsset: _0x2ac0a6
} = {}) {
  const _0x20d59f = normalizeImageCandidates(imageCandidates).slice(0, MAX_BATCH_CREATE_COUNT);
  const _0x567ab3 = rightsConfirmed === true ? normalizeVideoCandidates(videoCandidates).slice(0, MAX_VIDEO_CREATE_COUNT) : [];
  const _0x486852 = [..._0x20d59f.map(_0x1d7b48 => ({
    kind: "image",
    candidate: _0x1d7b48
  })), ..._0x567ab3.map(_0x391432 => ({
    kind: "video",
    candidate: _0x391432
  }))];
  if (!_0x486852.length) {
    return [];
  }
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0x2b09dd, storeInstance);
  const nodeDefaultSize = getNodeDefaultSize("source-image");
  const _0x375f79 = anchorNode ? createBatchSpawnLayoutNearNode({
    nodes: graphState.nodes || {},
    anchorNode: anchorNode,
    itemCount: _0x486852.length,
    itemWidth: nodeDefaultSize.width,
    itemHeight: nodeDefaultSize.height
  }) : null;
  const _0x393978 = _0x375f79 ? null : getViewportCenterTopLeft(nodeDefaultSize, storeInstance);
  const _0x1672ab = [];
  _0x486852.forEach((_0x6290dc, _0x4ef14e) => {
    const _0x168ecf = _0x375f79 ? _0x375f79.getItemPosition(_0x4ef14e) : {
      x: _0x393978.x + _0x4ef14e * 30,
      y: _0x393978.y + _0x4ef14e * 30
    };
    const _0x11d430 = {
      worldX: _0x168ecf.x,
      worldY: _0x168ecf.y,
      storeInstance: storeInstance,
      projectId: projectId,
      select: false,
      importRemoteAsset: _0x2ac0a6
    };
    const _0x5c698f = _0x6290dc.kind === "video" ? createWebVideoSourceNode({
      ..._0x11d430,
      payload: {
        ..._0x6290dc.candidate,
        title: _0x6290dc.candidate.title || _0x6290dc.candidate.pageTitle || webPreviewCaptureText("fallback.video"),
        pageUrl: _0x6290dc.candidate.pageUrl,
        rightsConfirmed: true
      }
    }) : createWebImageSourceNode({
      ..._0x11d430,
      payload: {
        ..._0x6290dc.candidate,
        title: _0x6290dc.candidate.title || _0x6290dc.candidate.pageTitle || webPreviewCaptureText("fallback.image"),
        pageUrl: _0x6290dc.candidate.pageUrl
      }
    });
    if (_0x5c698f) {
      _0x1672ab.push(_0x5c698f);
    }
  });
  if (_0x1672ab.length) {
    storeInstance.setSelectedNodes?.(_0x1672ab.map(_0x3bdca2 => _0x3bdca2.id));
    commitFn?.();
  }
  return _0x1672ab;
}
export function createWebReferenceCardNode({
  nodeId: _0xd95e66,
  payload = {},
  storeInstance = AppStoreDefault,
  commitFn = commit
} = {}) {
  const httpUrl = normalizeHttpUrl(payload?.pageUrl || payload?.url || "");
  const _0x2987a9 = String(payload?.pageTitle || payload?.title || httpUrl || webPreviewCaptureText("fallback.reference")).trim().slice(0, 160);
  const _0x2dd35c = String(payload?.selectedText || payload?.text || "").trim().slice(0, 5000);
  const _0x40f1e9 = String(payload?.screenshotDataUrl || payload?.screenshot || "");
  const _0x1a36e2 = String(payload?.capturedAt || new Date().toISOString()).trim();
  const nodeDefaultSize = getNodeDefaultSize("web-reference-card");
  const graphState = getGraphState(storeInstance);
  const anchorNode = getAnchorNode(_0xd95e66 || payload?.nodeId, storeInstance);
  const _0x2552ab = anchorNode ? calcSafeSpawnPosNearNode(graphState.nodes || {}, anchorNode, nodeDefaultSize.width, nodeDefaultSize.height) : getViewportCenterTopLeft(nodeDefaultSize, storeInstance);
  const id = generateId("web-reference-card");
  const _0x111310 = {
    id: id,
    type: "web-reference-card",
    x: _0x2552ab.x,
    y: _0x2552ab.y,
    width: nodeDefaultSize.width,
    height: nodeDefaultSize.height,
    name: webPreviewCaptureText("nodeNames.webReference"),
    webSourceTitle: _0x2987a9,
    webPageUrl: httpUrl,
    webScreenshotUrl: _0x40f1e9.startsWith("data:image/") ? _0x40f1e9 : "",
    webSelectedText: _0x2dd35c,
    webCapturedAt: _0x1a36e2
  };
  storeInstance.addNode?.(_0x111310);
  storeInstance.setSelectedNodes?.([id]);
  commitFn?.();
  return _0x111310;
}
function createImagePickerItem(_0x2de09d, node, _0x33d1d5, _0x143925) {
  const element = _0x2de09d.createElement("label");
  element.className = "web-preview-image-picker-item";
  const element2 = _0x2de09d.createElement("input");
  element2.type = "checkbox";
  element2.checked = _0x33d1d5.has(node.url);
  element2.addEventListener("change", () => _0x143925(node.url, element2.checked));
  const element3 = _0x2de09d.createElement("img");
  element3.className = "web-preview-image-picker-thumb";
  element3.src = node.url;
  element3.alt = node.title || "";
  element3.loading = "lazy";
  element3.decoding = "async";
  element3.referrerPolicy = "no-referrer";
  const element4 = _0x2de09d.createElement("span");
  element4.className = "web-preview-image-picker-title";
  element4.textContent = node.title || webPreviewCaptureText("fallback.image");
  const element5 = _0x2de09d.createElement("span");
  element5.className = "web-preview-image-picker-meta";
  element5.textContent = node.width && node.height ? node.width + " x " + node.height : "";
  element.appendChild(element2);
  element.appendChild(element3);
  element.appendChild(element4);
  element.appendChild(element5);
  return element;
}
function formatVideoDuration(_0x1e4d58) {
  const _0x1bf420 = Math.round(Number(_0x1e4d58 || 0) || 0);
  if (!_0x1bf420) {
    return "";
  }
  const _0x144b95 = Math.floor(_0x1bf420 / 60);
  const _0x362e19 = _0x1bf420 % 60;
  return _0x144b95 + ":" + String(_0x362e19).padStart(2, "0");
}
function formatVideoCandidateIndex(_0x40c41f) {
  const _0x146b3d = Math.max(1, Math.round(Number(_0x40c41f || 0) || 0) + 1);
  return "#" + String(_0x146b3d).padStart(2, "0");
}
function getUrlHost(_0x20326d) {
  try {
    return new URL(_0x20326d).hostname;
  } catch {
    return "";
  }
}
function shortenVideoToken(_0x4bba40, _0x19fd85 = 24) {
  const _0x1599e7 = String(_0x4bba40 || "").trim();
  if (_0x1599e7.length <= _0x19fd85) {
    return _0x1599e7;
  }
  return _0x1599e7.slice(0, Math.max(6, _0x19fd85 - 7)) + "..." + _0x1599e7.slice(-4);
}
function getVideoUrlFingerprint(_0x510b21) {
  try {
    const uRL = new URL(_0x510b21);
    const _0x3efe0e = ["video_id", "vid", "item_id", "aweme_id", "note_id", "id", "aid", "file_id"];
    for (const _0x25b25c of _0x3efe0e) {
      const _0x2b5894 = uRL.searchParams.get(_0x25b25c);
      if (_0x2b5894) {
        return _0x25b25c + "=" + shortenVideoToken(_0x2b5894, 22);
      }
    }
    const _0x45d8ab = uRL.pathname.split("/").filter(Boolean);
    const _0x209dc2 = decodeURIComponent(_0x45d8ab.at(-1) || "").trim();
    if (_0x209dc2 && _0x209dc2 !== "play" && _0x209dc2 !== "video") {
      return shortenVideoToken(_0x209dc2, 28);
    }
    const _0x3edf9a = Array.from(uRL.searchParams.entries())[0];
    if (_0x3edf9a) {
      return _0x3edf9a[0] + "=" + shortenVideoToken(_0x3edf9a[1], 22);
    }
    return uRL.hostname;
  } catch {
    return "";
  }
}
function getVideoSourceLabel(_0x3c3bdf) {
  const _0x159800 = String(_0x3c3bdf || "").trim().toLowerCase();
  return {
    video: webPreviewCaptureText("videoSources.player"),
    "video-source": webPreviewCaptureText("videoSources.player"),
    source: webPreviewCaptureText("videoSources.player"),
    link: webPreviewCaptureText("videoSources.pageLink"),
    "data-attribute": webPreviewCaptureText("videoSources.pageAttribute"),
    "video-resource": webPreviewCaptureText("videoSources.loadedResource"),
    "embedded-url": webPreviewCaptureText("videoSources.scriptUrl"),
    "structured-data": webPreviewCaptureText("videoSources.structuredData"),
    "douyin-detail": webPreviewCaptureText("videoSources.douyinDetail")
  }[_0x159800] || webPreviewCaptureText("videoSources.videoSource");
}
function buildVideoCandidateTooltip(_0x2470a3, _0x16e71e) {
  const _0x47d5bb = [_0x16e71e + " " + (_0x2470a3.title || webPreviewCaptureText("fallback.video")), webPreviewCaptureText("videoTooltip.source", {
    source: getVideoSourceLabel(_0x2470a3.sourceType)
  }), _0x2470a3.url ? webPreviewCaptureText("videoTooltip.url", {
    url: _0x2470a3.url
  }) : "", _0x2470a3.pageUrl ? webPreviewCaptureText("videoTooltip.page", {
    url: _0x2470a3.pageUrl
  }) : ""];
  return _0x47d5bb.filter(Boolean).join("\n");
}
function createVideoPickerItem(_0x1af83d, node, _0x3266d9, _0x6c7db9, _0x5ca422 = 0) {
  const element = _0x1af83d.createElement("label");
  element.className = "web-preview-image-picker-item web-preview-video-picker-item";
  const videoCandidateIndex = formatVideoCandidateIndex(_0x5ca422);
  element.title = buildVideoCandidateTooltip(node, videoCandidateIndex);
  const element2 = _0x1af83d.createElement("input");
  element2.type = "checkbox";
  element2.checked = _0x3266d9.has(node.url);
  element2.addEventListener("change", () => _0x6c7db9(node.url, element2.checked));
  const element3 = _0x1af83d.createElement("div");
  element3.className = "web-preview-video-picker-thumb";
  const element4 = _0x1af83d.createElement("span");
  element4.className = "web-preview-video-picker-index";
  element4.textContent = videoCandidateIndex;
  const element5 = _0x1af83d.createElement("span");
  element5.className = "web-preview-video-picker-source";
  element5.textContent = getVideoSourceLabel(node.sourceType);
  const element6 = _0x1af83d.createElement("span");
  element6.className = "web-preview-video-picker-fingerprint";
  element6.textContent = getVideoUrlFingerprint(node.url) || getUrlHost(node.url);
  element3.appendChild(element4);
  element3.appendChild(element5);
  element3.appendChild(element6);
  const element7 = _0x1af83d.createElement("span");
  element7.className = "web-preview-image-picker-title";
  element7.textContent = videoCandidateIndex + " " + (node.title || webPreviewCaptureText("fallback.video"));
  const element8 = _0x1af83d.createElement("span");
  element8.className = "web-preview-image-picker-meta";
  const _0x368da6 = node.width && node.height ? node.width + " x " + node.height : "";
  const videoDuration = formatVideoDuration(node.duration);
  const urlHost = getUrlHost(node.url);
  const videoUrlFingerprint = getVideoUrlFingerprint(node.url);
  element8.textContent = [_0x368da6, videoDuration, urlHost, videoUrlFingerprint && videoUrlFingerprint !== urlHost ? videoUrlFingerprint : ""].filter(Boolean).join(" · ");
  element.appendChild(element2);
  element.appendChild(element3);
  element.appendChild(element7);
  element.appendChild(element8);
  return element;
}
function createPickerSection(_0x3fbaf7, _0x7f0db, _0x5c6e5d) {
  const element = _0x3fbaf7.createElement("section");
  element.className = "web-preview-media-picker-section";
  const element2 = _0x3fbaf7.createElement("h4");
  element2.className = "web-preview-media-picker-section-title";
  element2.textContent = _0x7f0db;
  element.appendChild(element2);
  element.appendChild(_0x5c6e5d);
  return element;
}
function createMediaFilterButton(_0xabdb4e, _0x46f8b2, _0x541abc, _0x2a0fc6, _0x310f42, _0x3409d0) {
  const element = _0xabdb4e.createElement("button");
  element.type = "button";
  element.className = "web-preview-media-picker-filter" + (_0x541abc === _0x2a0fc6 ? " is-active" : "");
  element.textContent = _0x46f8b2;
  element.disabled = !!_0x310f42;
  element.ariaPressed = _0x541abc === _0x2a0fc6 ? "true" : "false";
  element.addEventListener("click", () => {
    if (element.disabled) {
      return;
    }
    _0x3409d0(_0x541abc);
  });
  return element;
}
function selectCandidateUrls(_0x4d3dfb, _0x129176, _0x5bd8b9) {
  _0x4d3dfb.clear();
  for (const _0x100895 of _0x129176.slice(0, _0x5bd8b9)) {
    if (_0x100895?.url) {
      _0x4d3dfb.add(_0x100895.url);
    }
  }
}
export function openWebPreviewMediaPicker({
  nodeId: _0x453570,
  imageCandidates = [],
  videoCandidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  showToast = globalThis.window?.showToast
} = {}) {
  const document = globalThis.document;
  if (!document?.body) {
    return false;
  }
  const imageCandidates2 = normalizeImageCandidates(imageCandidates);
  const videoCandidates2 = normalizeVideoCandidates(videoCandidates);
  if (!imageCandidates2.length && !videoCandidates2.length) {
    showToast?.(webPreviewCaptureText("toasts.noMedia"), "warning");
    return false;
  }
  document.querySelector(".web-preview-image-picker-overlay")?.remove();
  const set = new Set();
  const set2 = new Set();
  const element = document.createElement("div");
  let _0x3333e4 = false;
  element.className = "web-preview-image-picker-overlay";
  element.addEventListener("pointerdown", event_59213a => {
    event_59213a.stopPropagation();
    if (event_59213a.target === element) {
      _0x571950();
    }
  });
  const element2 = document.createElement("section");
  element2.className = "web-preview-image-picker web-preview-media-picker";
  element2.addEventListener("pointerdown", event_58e134 => event_58e134.stopPropagation());
  const element3 = document.createElement("div");
  element3.className = "web-preview-image-picker-header";
  const element4 = document.createElement("h3");
  element4.textContent = webPreviewCaptureText("mediaPicker.title");
  const element5 = document.createElement("span");
  element5.className = "web-preview-image-picker-count";
  element3.appendChild(element4);
  element3.appendChild(element5);
  const element6 = document.createElement("div");
  element6.className = "web-preview-media-picker-content";
  let _0x1b5459 = "all";
  const element7 = document.createElement("div");
  element7.className = "web-preview-image-picker-grid";
  const element8 = document.createElement("div");
  element8.className = "web-preview-image-picker-grid web-preview-video-picker-grid";
  const element9 = document.createElement("p");
  element9.className = "web-preview-video-picker-notice";
  element9.textContent = webPreviewCaptureText("mediaPicker.videoNotice");
  const element10 = document.createElement("label");
  element10.className = "web-preview-video-picker-consent";
  const element11 = document.createElement("input");
  element11.type = "checkbox";
  const element12 = document.createElement("span");
  element12.textContent = webPreviewCaptureText("mediaPicker.consent");
  element10.appendChild(element11);
  element10.appendChild(element12);
  const element13 = document.createElement("div");
  element13.className = "web-preview-media-picker-controls";
  const element14 = document.createElement("div");
  element14.className = "web-preview-media-picker-filter-group";
  element13.appendChild(element14);
  const element15 = document.createElement("div");
  element15.className = "web-preview-image-picker-actions";
  const element16 = document.createElement("button");
  element16.type = "button";
  element16.className = "web-preview-image-picker-btn web-preview-media-picker-select-all";
  element16.textContent = webPreviewCaptureText("buttons.selectAll");
  element13.appendChild(element16);
  const element17 = document.createElement("button");
  element17.type = "button";
  element17.className = "web-preview-image-picker-btn";
  element17.textContent = webPreviewCaptureText("buttons.cancel");
  const element18 = document.createElement("button");
  element18.type = "button";
  element18.className = "web-preview-image-picker-btn web-preview-image-picker-btn--primary";
  element18.textContent = webPreviewCaptureText("buttons.addToCanvas");
  element15.appendChild(element17);
  element15.appendChild(element18);
  const _0xd7f08e = () => _0x1b5459 === "all" || _0x1b5459 === "image";
  const _0x488db1 = () => _0x1b5459 === "all" || _0x1b5459 === "video";
  const _0x424a59 = () => {
    if (_0x1b5459 === "image") {
      return imageCandidates2.length > 0;
    }
    if (_0x1b5459 === "video") {
      return videoCandidates2.length > 0;
    }
    return imageCandidates2.length > 0 || videoCandidates2.length > 0;
  };
  const _0xb53aff = () => {
    const _0x340e7b = Math.min(imageCandidates2.length, MAX_BATCH_CREATE_COUNT);
    const _0x359ce7 = Math.min(videoCandidates2.length, MAX_VIDEO_CREATE_COUNT);
    if (_0x1b5459 === "image") {
      return _0x340e7b > 0 && set.size >= _0x340e7b;
    }
    if (_0x1b5459 === "video") {
      return _0x359ce7 > 0 && set2.size >= _0x359ce7;
    }
    return (_0x340e7b === 0 || set.size >= _0x340e7b) && (_0x359ce7 === 0 || set2.size >= _0x359ce7);
  };
  const _0x560eaa = () => {
    element14.replaceChildren(createMediaFilterButton(document, webPreviewCaptureText("filters.all"), "all", _0x1b5459, false, _0xfaa7d7), createMediaFilterButton(document, webPreviewCaptureText("filters.image"), "image", _0x1b5459, imageCandidates2.length === 0, _0xfaa7d7), createMediaFilterButton(document, webPreviewCaptureText("filters.video"), "video", _0x1b5459, videoCandidates2.length === 0, _0xfaa7d7));
  };
  function _0xfaa7d7(_0x3871ff) {
    _0x1b5459 = _0x3871ff;
    _0x1a3207();
    _0x2db6af();
  }
  function _0x199f29() {
    if (_0x1b5459 === "all" || _0x1b5459 === "image") {
      selectCandidateUrls(set, imageCandidates2, MAX_BATCH_CREATE_COUNT);
    }
    if (_0x1b5459 === "all" || _0x1b5459 === "video") {
      selectCandidateUrls(set2, videoCandidates2, MAX_VIDEO_CREATE_COUNT);
    }
  }
  function _0x3fe917() {
    if (_0x1b5459 === "all" || _0x1b5459 === "image") {
      imageCandidates2.forEach(_0x516fc7 => set.delete(_0x516fc7.url));
    }
    if (_0x1b5459 === "all" || _0x1b5459 === "video") {
      videoCandidates2.forEach(_0x276600 => set2.delete(_0x276600.url));
    }
  }
  const _0x2db6af = () => {
    const _0x3dac46 = Math.min(imageCandidates2.length, MAX_BATCH_CREATE_COUNT);
    const _0x18d7d8 = Math.min(videoCandidates2.length, MAX_VIDEO_CREATE_COUNT);
    element5.textContent = webPreviewCaptureText("mediaPicker.count", {
      imageSelected: set.size,
      imageMax: _0x3dac46,
      videoSelected: set2.size,
      videoMax: _0x18d7d8
    });
    const _0xa47c3b = set.size > 0 || set2.size > 0;
    element18.disabled = !_0xa47c3b || set2.size > 0 && element11.checked !== true;
    const _0x2665bd = _0xb53aff();
    element16.textContent = _0x2665bd ? webPreviewCaptureText("buttons.clearSelection") : webPreviewCaptureText("buttons.selectAll");
    element16.disabled = !_0x424a59();
  };
  const _0x46af45 = (_0x12b342, _0x3dd095) => {
    if (_0x3dd095) {
      if (set.size >= MAX_BATCH_CREATE_COUNT) {
        showToast?.(webPreviewCaptureText("toasts.imageLimit", {
          limit: MAX_BATCH_CREATE_COUNT
        }), "warning");
        _0x1c26f9();
        return;
      }
      set.add(_0x12b342);
    } else {
      set.delete(_0x12b342);
    }
    _0x2db6af();
  };
  const _0x27377a = (_0x4e32c8, _0x4ceed8) => {
    if (_0x4ceed8) {
      if (set2.size >= MAX_VIDEO_CREATE_COUNT) {
        showToast?.(webPreviewCaptureText("toasts.videoLimit", {
          limit: MAX_VIDEO_CREATE_COUNT
        }), "warning");
        _0x4e0451();
        return;
      }
      set2.add(_0x4e32c8);
    } else {
      set2.delete(_0x4e32c8);
    }
    _0x2db6af();
  };
  const _0x1c26f9 = () => {
    element7.replaceChildren(...imageCandidates2.map(_0x497e4d => createImagePickerItem(document, _0x497e4d, set, _0x46af45)));
    _0x2db6af();
  };
  const _0x4e0451 = () => {
    element8.replaceChildren(...videoCandidates2.map((_0x404c8c, _0x3124ed) => createVideoPickerItem(document, _0x404c8c, set2, _0x27377a, _0x3124ed)));
    _0x2db6af();
  };
  function _0x1a3207() {
    _0x560eaa();
    const _0x55dd9f = [element13];
    if (_0xd7f08e() && imageCandidates2.length) {
      _0x55dd9f.push(createPickerSection(document, webPreviewCaptureText("filters.image"), element7));
    }
    if (_0x488db1() && videoCandidates2.length) {
      _0x55dd9f.push(element9, element10, createPickerSection(document, webPreviewCaptureText("filters.video"), element8));
    }
    element6.replaceChildren(..._0x55dd9f);
  }
  function _0x571950() {
    if (_0x3333e4) {
      return;
    }
    _0x3333e4 = true;
    element.remove();
    document.removeEventListener("keydown", _0x12ff1c, true);
    dispatchWebPreviewPickerSync("media-picker-close");
  }
  const _0x12ff1c = _0x18dcc2 => {
    if (_0x18dcc2.key === "Escape") {
      _0x571950();
    }
  };
  element11.addEventListener("change", _0x2db6af);
  element16.addEventListener("click", () => {
    if (_0xb53aff()) {
      _0x3fe917();
    } else {
      _0x199f29();
    }
    _0x1c26f9();
    _0x4e0451();
  });
  element17.addEventListener("click", _0x571950);
  element18.addEventListener("click", () => {
    const _0xf9f1ec = imageCandidates2.filter(_0x41bbd9 => set.has(_0x41bbd9.url));
    const _0x446ded = videoCandidates2.filter(_0x19cb5a => set2.has(_0x19cb5a.url));
    const batchWebMediaNodes = createBatchWebMediaNodes({
      nodeId: _0x453570,
      imageCandidates: _0xf9f1ec,
      videoCandidates: _0x446ded,
      storeInstance: storeInstance,
      commitFn: commitFn,
      rightsConfirmed: set2.size > 0 && element11.checked === true
    });
    if (batchWebMediaNodes.length) {
      showToast?.(webPreviewCaptureText("toasts.mediaAdded", {
        count: batchWebMediaNodes.length
      }), "success");
    }
    _0x571950();
  });
  _0x1c26f9();
  _0x4e0451();
  _0x1a3207();
  element2.appendChild(element3);
  element2.appendChild(element6);
  element2.appendChild(element15);
  element.appendChild(element2);
  document.body.appendChild(element);
  document.addEventListener("keydown", _0x12ff1c, true);
  dispatchWebPreviewPickerSync("media-picker-open");
  return true;
}
export function openWebPreviewVideoPicker({
  nodeId: _0x3ca2e3,
  candidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  showToast = globalThis.window?.showToast
} = {}) {
  const document = globalThis.document;
  if (!document?.body) {
    return false;
  }
  const videoCandidates = normalizeVideoCandidates(candidates);
  if (!videoCandidates.length) {
    showToast?.(webPreviewCaptureText("toasts.noVideos"), "warning");
    return false;
  }
  document.querySelector(".web-preview-image-picker-overlay")?.remove();
  const set = new Set();
  const element = document.createElement("div");
  let _0x569a2f = false;
  element.className = "web-preview-image-picker-overlay";
  element.addEventListener("pointerdown", event_2ea7a2 => {
    event_2ea7a2.stopPropagation();
    if (event_2ea7a2.target === element) {
      _0x118f10();
    }
  });
  const element2 = document.createElement("section");
  element2.className = "web-preview-image-picker web-preview-video-picker";
  element2.addEventListener("pointerdown", event_1a1dca => event_1a1dca.stopPropagation());
  const element3 = document.createElement("div");
  element3.className = "web-preview-image-picker-header";
  const element4 = document.createElement("h3");
  element4.textContent = webPreviewCaptureText("videoPicker.title");
  const element5 = document.createElement("span");
  element5.className = "web-preview-image-picker-count";
  element3.appendChild(element4);
  element3.appendChild(element5);
  const element6 = document.createElement("p");
  element6.className = "web-preview-video-picker-notice";
  element6.textContent = webPreviewCaptureText("videoPicker.notice");
  const element7 = document.createElement("label");
  element7.className = "web-preview-video-picker-consent";
  const element8 = document.createElement("input");
  element8.type = "checkbox";
  const element9 = document.createElement("span");
  element9.textContent = webPreviewCaptureText("mediaPicker.consent");
  element7.appendChild(element8);
  element7.appendChild(element9);
  const element10 = document.createElement("div");
  element10.className = "web-preview-image-picker-grid web-preview-video-picker-grid";
  const element11 = document.createElement("div");
  element11.className = "web-preview-image-picker-actions";
  const element12 = document.createElement("button");
  element12.type = "button";
  element12.className = "web-preview-image-picker-btn";
  element12.textContent = webPreviewCaptureText("buttons.selectAll");
  const element13 = document.createElement("button");
  element13.type = "button";
  element13.className = "web-preview-image-picker-btn";
  element13.textContent = webPreviewCaptureText("buttons.cancel");
  const element14 = document.createElement("button");
  element14.type = "button";
  element14.className = "web-preview-image-picker-btn web-preview-image-picker-btn--primary";
  element14.textContent = webPreviewCaptureText("buttons.saveAsSourceVideo");
  element11.appendChild(element12);
  element11.appendChild(element13);
  element11.appendChild(element14);
  const _0x2dced1 = () => {
    const _0x41dd64 = Math.min(videoCandidates.length, MAX_VIDEO_CREATE_COUNT);
    element5.textContent = set.size + "/" + _0x41dd64;
    element14.disabled = set.size === 0 || element8.checked !== true;
    element12.disabled = set.size >= _0x41dd64;
  };
  const _0x59619e = (_0x445a39, _0x223252) => {
    if (_0x223252) {
      if (set.size >= MAX_VIDEO_CREATE_COUNT) {
        showToast?.(webPreviewCaptureText("toasts.videoLimit", {
          limit: MAX_VIDEO_CREATE_COUNT
        }), "warning");
        _0x54b075();
        return;
      }
      set.add(_0x445a39);
    } else {
      set.delete(_0x445a39);
    }
    _0x2dced1();
  };
  const _0x54b075 = () => {
    element10.replaceChildren(...videoCandidates.map((_0x4c4c74, _0x561381) => createVideoPickerItem(document, _0x4c4c74, set, _0x59619e, _0x561381)));
    _0x2dced1();
  };
  function _0x118f10() {
    if (_0x569a2f) {
      return;
    }
    _0x569a2f = true;
    element.remove();
    document.removeEventListener("keydown", _0x4c6e0c, true);
    dispatchWebPreviewPickerSync("video-picker-close");
  }
  const _0x4c6e0c = _0x1ac8d2 => {
    if (_0x1ac8d2.key === "Escape") {
      _0x118f10();
    }
  };
  element8.addEventListener("change", _0x2dced1);
  element12.addEventListener("click", () => {
    selectCandidateUrls(set, videoCandidates, MAX_VIDEO_CREATE_COUNT);
    _0x54b075();
  });
  element13.addEventListener("click", _0x118f10);
  element14.addEventListener("click", () => {
    const _0x23b986 = videoCandidates.filter(_0x28a900 => set.has(_0x28a900.url));
    const batchWebVideoNodes = createBatchWebVideoNodes({
      nodeId: _0x3ca2e3,
      candidates: _0x23b986,
      storeInstance: storeInstance,
      commitFn: commitFn,
      rightsConfirmed: element8.checked === true
    });
    if (batchWebVideoNodes.length) {
      showToast?.(webPreviewCaptureText("toasts.videosSaved", {
        count: batchWebVideoNodes.length
      }), "success");
    }
    _0x118f10();
  });
  _0x54b075();
  element2.appendChild(element3);
  element2.appendChild(element6);
  element2.appendChild(element7);
  element2.appendChild(element10);
  element2.appendChild(element11);
  element.appendChild(element2);
  document.body.appendChild(element);
  document.addEventListener("keydown", _0x4c6e0c, true);
  dispatchWebPreviewPickerSync("video-picker-open");
  return true;
}
export function openWebPreviewImagePicker({
  nodeId: _0x4bb3e9,
  candidates = [],
  storeInstance = AppStoreDefault,
  commitFn = commit,
  showToast = globalThis.window?.showToast
} = {}) {
  const document = globalThis.document;
  if (!document?.body) {
    return false;
  }
  const imageCandidates = normalizeImageCandidates(candidates);
  if (!imageCandidates.length) {
    showToast?.(webPreviewCaptureText("toasts.noImages"), "warning");
    return false;
  }
  document.querySelector(".web-preview-image-picker-overlay")?.remove();
  const set = new Set();
  const element = document.createElement("div");
  let _0x5bda8a = false;
  element.className = "web-preview-image-picker-overlay";
  element.addEventListener("pointerdown", event_6b8c84 => {
    event_6b8c84.stopPropagation();
    if (event_6b8c84.target === element) {
      _0x8972e3();
    }
  });
  const element2 = document.createElement("section");
  element2.className = "web-preview-image-picker";
  element2.addEventListener("pointerdown", event_31145d => event_31145d.stopPropagation());
  const element3 = document.createElement("div");
  element3.className = "web-preview-image-picker-header";
  const element4 = document.createElement("h3");
  element4.textContent = webPreviewCaptureText("imagePicker.title");
  const element5 = document.createElement("span");
  element5.className = "web-preview-image-picker-count";
  element3.appendChild(element4);
  element3.appendChild(element5);
  const element6 = document.createElement("div");
  element6.className = "web-preview-image-picker-grid";
  const element7 = document.createElement("div");
  element7.className = "web-preview-image-picker-actions";
  const element8 = document.createElement("button");
  element8.type = "button";
  element8.className = "web-preview-image-picker-btn";
  element8.textContent = webPreviewCaptureText("buttons.selectAll");
  const element9 = document.createElement("button");
  element9.type = "button";
  element9.className = "web-preview-image-picker-btn";
  element9.textContent = webPreviewCaptureText("buttons.cancel");
  const element10 = document.createElement("button");
  element10.type = "button";
  element10.className = "web-preview-image-picker-btn web-preview-image-picker-btn--primary";
  element10.textContent = webPreviewCaptureText("buttons.addToCanvas");
  element7.appendChild(element8);
  element7.appendChild(element9);
  element7.appendChild(element10);
  const _0x26f0cb = () => {
    const _0x97a57e = Math.min(imageCandidates.length, MAX_BATCH_CREATE_COUNT);
    element5.textContent = set.size + "/" + _0x97a57e;
    element10.disabled = set.size === 0;
    element8.disabled = set.size >= _0x97a57e;
  };
  const _0x3e9b7b = (_0x431b9e, _0xbf70bf) => {
    if (_0xbf70bf) {
      if (set.size >= MAX_BATCH_CREATE_COUNT) {
        showToast?.(webPreviewCaptureText("toasts.imageLimit", {
          limit: MAX_BATCH_CREATE_COUNT
        }), "warning");
        _0x47d3ac();
        return;
      }
      set.add(_0x431b9e);
    } else {
      set.delete(_0x431b9e);
    }
    _0x26f0cb();
  };
  const _0x47d3ac = () => {
    element6.replaceChildren(...imageCandidates.map(_0x4327b5 => createImagePickerItem(document, _0x4327b5, set, _0x3e9b7b)));
    _0x26f0cb();
  };
  function _0x8972e3() {
    if (_0x5bda8a) {
      return;
    }
    _0x5bda8a = true;
    element.remove();
    document.removeEventListener("keydown", _0x4fe94e, true);
    dispatchWebPreviewPickerSync("image-picker-close");
  }
  const _0x4fe94e = _0x2ef422 => {
    if (_0x2ef422.key === "Escape") {
      _0x8972e3();
    }
  };
  element8.addEventListener("click", () => {
    selectCandidateUrls(set, imageCandidates, MAX_BATCH_CREATE_COUNT);
    _0x47d3ac();
  });
  element9.addEventListener("click", _0x8972e3);
  element10.addEventListener("click", () => {
    const _0x337e7b = imageCandidates.filter(_0x3a9041 => set.has(_0x3a9041.url));
    const batchWebImageNodes = createBatchWebImageNodes({
      nodeId: _0x4bb3e9,
      candidates: _0x337e7b,
      storeInstance: storeInstance,
      commitFn: commitFn
    });
    if (batchWebImageNodes.length) {
      showToast?.(webPreviewCaptureText("toasts.imagesAdded", {
        count: batchWebImageNodes.length
      }), "success");
    }
    _0x8972e3();
  });
  _0x47d3ac();
  element2.appendChild(element3);
  element2.appendChild(element6);
  element2.appendChild(element7);
  element.appendChild(element2);
  document.body.appendChild(element);
  document.addEventListener("keydown", _0x4fe94e, true);
  dispatchWebPreviewPickerSync("image-picker-open");
  return true;
}
