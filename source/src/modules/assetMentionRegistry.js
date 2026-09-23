import { resolveGenerationInputImageUrl } from "../services/imageReferenceUrlService.js";
import { resolveCanvasAudioUrl, resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
import { resolveEffectiveInputKind } from "./modelInputPolicy.js";
const TYPE_LABELS = Object.freeze({
  text: "文本",
  image: "图片",
  video: "视频",
  audio: "音频"
});
let _assetMentionRefs = [];
let _assetMentionRefMap = new Map();
let _assetMentionRegistryRevision = 0;
const _assetMentionRegistryListeners = new Set();
let _assetMentionLibrarySettings = {
  categories: [],
  displayNames: {},
  parents: {}
};
function normalizeText(_0x5af8db) {
  return String(_0x5af8db || "").trim();
}
function normalizeAssetType(_0x2116af) {
  const _0x2c6f4f = normalizeText(_0x2116af).toLowerCase();
  if (!_0x2c6f4f) {
    return "";
  }
  if (_0x2c6f4f === "text" || _0x2c6f4f === "source-text" || _0x2c6f4f === "ai-text") {
    return "text";
  }
  if (_0x2c6f4f === "image" || _0x2c6f4f === "source-image" || _0x2c6f4f === "ai-image") {
    return "image";
  }
  if (_0x2c6f4f === "video" || _0x2c6f4f === "source-video" || _0x2c6f4f === "ai-video") {
    return "video";
  }
  if (_0x2c6f4f === "audio" || _0x2c6f4f === "source-audio" || _0x2c6f4f === "ai-audio") {
    return "audio";
  }
  if (_0x2c6f4f.includes("text")) {
    return "text";
  }
  if (_0x2c6f4f.includes("video")) {
    return "video";
  }
  if (_0x2c6f4f.includes("audio")) {
    return "audio";
  }
  if (_0x2c6f4f.includes("image")) {
    return "image";
  }
  return "";
}
function normalizeCategoryList(_0x44b1ed) {
  const _0x2dba39 = [];
  const set = new Set();
  for (const _0x120e53 of Array.isArray(_0x44b1ed) ? _0x44b1ed : []) {
    const text = normalizeText(_0x120e53);
    const _0x4152b4 = text.toLocaleLowerCase();
    if (!text || set.has(_0x4152b4)) {
      continue;
    }
    set.add(_0x4152b4);
    _0x2dba39.push(text);
  }
  return _0x2dba39;
}
function normalizeCategoryRecord(_0x2a49b4) {
  const _0x16aaa1 = {};
  for (const [_0x168b23, _0x26efdb] of Object.entries(_0x2a49b4 && typeof _0x2a49b4 === "object" ? _0x2a49b4 : {})) {
    const text = normalizeText(_0x168b23);
    const text2 = normalizeText(_0x26efdb);
    if (text && text2) {
      _0x16aaa1[text] = text2;
    }
  }
  return _0x16aaa1;
}
function areLibrarySettingsEqual(_0x12a88c, _0x46371f) {
  if (_0x12a88c.categories.length !== _0x46371f.categories.length) {
    return false;
  }
  if (_0x12a88c.categories.some((_0x361720, _0x25b648) => _0x361720 !== _0x46371f.categories[_0x25b648])) {
    return false;
  }
  const _0x279309 = (_0x79e7f1, _0x2b73ef) => {
    const _0x2adc84 = Object.entries(_0x79e7f1).sort(([_0xc1ab95], [_0x146cff]) => _0xc1ab95.localeCompare(_0x146cff));
    const _0x43f417 = Object.entries(_0x2b73ef).sort(([_0x1b754b], [_0x1acd37]) => _0x1b754b.localeCompare(_0x1acd37));
    return _0x2adc84.length === _0x43f417.length && _0x2adc84.every(([_0x33c8ae, _0x392c3c], _0x20c969) => _0x33c8ae === _0x43f417[_0x20c969]?.[0] && _0x392c3c === _0x43f417[_0x20c969]?.[1]);
  };
  return _0x279309(_0x12a88c.displayNames, _0x46371f.displayNames) && _0x279309(_0x12a88c.parents, _0x46371f.parents);
}
function toUsableUrl(_0x5587b0) {
  const text = normalizeText(_0x5587b0);
  if (!text) {
    return "";
  }
  if (/^(?:https?:|blob:|data:|\/)/i.test(text)) {
    return text;
  }
  if (/^[a-z][a-z0-9+.-]*:/i.test(text)) {
    return "";
  }
  return localPathToUrl(text) || "/" + text.replace(/^\/+/, "");
}
function firstUsableUrl(..._0x33f80c) {
  for (const _0x30fe31 of _0x33f80c) {
    const _0x20f4c1 = toUsableUrl(_0x30fe31);
    if (_0x20f4c1) {
      return _0x20f4c1;
    }
  }
  return "";
}
function pickResultItem(_0x41bc5b, _0x2f53a2) {
  if (!Array.isArray(_0x41bc5b) || _0x41bc5b.length === 0) {
    return null;
  }
  const _0x2b14cb = Number(_0x2f53a2);
  const _0x43ace3 = Number.isFinite(_0x2b14cb) ? Math.max(0, Math.trunc(_0x2b14cb)) : 0;
  return _0x41bc5b[Math.min(_0x43ace3, _0x41bc5b.length - 1)] || null;
}
function getTextContent(payload = {}, payload2 = {}) {
  return normalizeText(payload.outputText || payload.text || payload.content || payload.prompt || payload2.text || payload2.content || payload2.prompt || payload.label || payload2.name);
}
function resolveRefUrl(_0x12a90e, asset = {}, _0x4a206d = {}) {
  if (_0x12a90e === "image") {
    return resolveGenerationInputImageUrl(asset) || firstUsableUrl(_0x4a206d.url, _0x4a206d.src, _0x4a206d.thumbSrc, asset.originalLocalPath, asset.localPath, asset.imageUrl, asset.sourceUrl, asset.src, asset.url, asset.thumbUrl);
  }
  if (_0x12a90e === "video") {
    const resultItem = pickResultItem(asset.videos, asset.mainVideoIndex);
    return resolveCanvasVideoUrl(asset) || firstUsableUrl(_0x4a206d.url, _0x4a206d.src, asset.localPath, asset.videoUrl, asset.src, asset.url, resultItem?.localPath, resultItem?.videoUrl);
  }
  if (_0x12a90e === "audio") {
    return resolveCanvasAudioUrl(asset) || firstUsableUrl(_0x4a206d.url, _0x4a206d.src, asset.localPath, asset.audioUrl, asset.src, asset.url);
  }
  return "";
}
function resolveThumbUrl(_0x15ca1f, _0x6c1069 = {}, _0x1650d1 = {}) {
  const _0x37abe6 = firstUsableUrl(_0x1650d1.thumbSrc, _0x1650d1.thumbUrl, _0x1650d1.thumbnailUrl, _0x1650d1.coverUrl, _0x6c1069.thumbLocalPath, _0x6c1069.thumbUrl, _0x6c1069.thumbnailUrl, _0x6c1069.coverUrl, _0x6c1069.displayLocalPath);
  if (_0x37abe6 || _0x15ca1f !== "image" && _0x15ca1f !== "video") {
    return _0x37abe6;
  }
  return firstUsableUrl(_0x15ca1f === "image" ? _0x6c1069.originalLocalPath : "", _0x15ca1f === "image" ? _0x6c1069.localPath : "", _0x15ca1f === "image" ? _0x6c1069.imageUrl : "");
}
function buildAssetMentionRefs(_0x34f267) {
  if (!_0x34f267 || typeof _0x34f267 !== "object") {
    return [];
  }
  const text = normalizeText(_0x34f267.id);
  if (!text) {
    return [];
  }
  const isArray = Array.isArray(_0x34f267.items);
  const isArray2 = Array.isArray(_0x34f267.nodes);
  if (!isArray && !isArray2) {
    return [];
  }
  const _0x5dcca2 = isArray ? _0x34f267.items : _0x34f267.nodes.map(_0x4415ef => ({
    nodeData: _0x4415ef,
    type: _0x4415ef?.type
  }));
  const text2 = normalizeText(_0x34f267.name);
  const text3 = normalizeText(_0x34f267.category);
  const _0x50b02f = [];
  _0x5dcca2.forEach((_0xcf313b, _0x5be5cb) => {
    if (!_0xcf313b || typeof _0xcf313b !== "object") {
      return;
    }
    const _0x1b9619 = _0xcf313b.nodeData && typeof _0xcf313b.nodeData === "object" ? _0xcf313b.nodeData : _0xcf313b;
    const effectiveInputKind = resolveEffectiveInputKind(_0x1b9619) || normalizeAssetType(_0xcf313b.type || _0x1b9619.type);
    if (!effectiveInputKind) {
      return;
    }
    const text4 = normalizeText(_0xcf313b.name || _0x1b9619.name || _0x1b9619.label) || text2 || "" + (TYPE_LABELS[effectiveInputKind] || "素材") + (_0x5be5cb + 1);
    const _0x46a46b = effectiveInputKind === "text" ? getTextContent(_0x1b9619, _0xcf313b) : "";
    const _0x3364b8 = effectiveInputKind === "text" ? "" : resolveRefUrl(effectiveInputKind, _0x1b9619, _0xcf313b);
    const thumbUrl = resolveThumbUrl(effectiveInputKind, _0x1b9619, _0xcf313b);
    if (effectiveInputKind === "text" ? !_0x46a46b : !_0x3364b8) {
      return;
    }
    _0x50b02f.push({
      origin: "asset",
      assetId: text,
      assetName: text2,
      category: text3,
      assetCategory: text3,
      itemIndex: _0x5be5cb,
      type: effectiveInputKind,
      name: text4,
      label: text4,
      insertLabel: text4,
      content: _0x46a46b,
      url: _0x3364b8,
      thumbUrl: thumbUrl,
      nodeData: _0x1b9619
    });
  });
  return _0x50b02f;
}
function notifyRegistryChange() {
  _assetMentionRegistryRevision += 1;
  _assetMentionRegistryListeners.forEach(_0x313f29 => {
    try {
      _0x313f29(_assetMentionRegistryRevision);
    } catch (error_8c8b2e) {
      console.warn("[assetMentionRegistry] listener failed", error_8c8b2e);
    }
  });
  if (typeof window !== "undefined" && typeof window.dispatchEvent === "function") {
    try {
      window.dispatchEvent(new CustomEvent("asset-mention-registry-change", {
        detail: {
          revision: _assetMentionRegistryRevision
        }
      }));
    } catch {}
  }
}
function rebuildIndex(_0xaaaa87) {
  _assetMentionRefs = Array.isArray(_0xaaaa87) ? _0xaaaa87 : [];
  _assetMentionRefMap = new Map();
  _assetMentionRefs.forEach(_0x1e18d0 => {
    _assetMentionRefMap.set(_0x1e18d0.assetId + ":" + _0x1e18d0.itemIndex, _0x1e18d0);
  });
  notifyRegistryChange();
}
export function getAssetMentionRegistryRevision() {
  return _assetMentionRegistryRevision;
}
export function getAssetMentionLibrarySettings() {
  return {
    categories: [..._assetMentionLibrarySettings.categories],
    displayNames: {
      ..._assetMentionLibrarySettings.displayNames
    },
    parents: {
      ..._assetMentionLibrarySettings.parents
    }
  };
}
export function setAssetMentionLibrarySettings({
  categories = [],
  displayNames = {},
  parents = {}
} = {}) {
  const _0x1919f6 = {
    categories: normalizeCategoryList(categories),
    displayNames: normalizeCategoryRecord(displayNames),
    parents: normalizeCategoryRecord(parents)
  };
  if (areLibrarySettingsEqual(_assetMentionLibrarySettings, _0x1919f6)) {
    return false;
  }
  _assetMentionLibrarySettings = _0x1919f6;
  notifyRegistryChange();
  return true;
}
export function subscribeAssetMentionRegistry(_0x1e373c) {
  if (typeof _0x1e373c !== "function") {
    return () => {};
  }
  _assetMentionRegistryListeners.add(_0x1e373c);
  return () => {
    _assetMentionRegistryListeners.delete(_0x1e373c);
  };
}
export function setAssetMentionAssets(_0x4948c0 = []) {
  const _0x188a19 = [];
  (Array.isArray(_0x4948c0) ? _0x4948c0 : []).forEach(_0x4e6fbf => {
    _0x188a19.push(...buildAssetMentionRefs(_0x4e6fbf));
  });
  rebuildIndex(_0x188a19);
}
export function upsertAssetMentionAsset(_0x196e21) {
  if (!_0x196e21 || typeof _0x196e21 !== "object") {
    return;
  }
  const text = normalizeText(_0x196e21.id);
  if (!text) {
    return;
  }
  const _0x222498 = _assetMentionRefs.filter(_0x1b94d2 => _0x1b94d2.assetId !== text);
  _0x222498.push(...buildAssetMentionRefs(_0x196e21));
  rebuildIndex(_0x222498);
}
export function removeAssetMentionAsset(_0x2512b2) {
  const text = normalizeText(_0x2512b2);
  if (!text) {
    return;
  }
  rebuildIndex(_assetMentionRefs.filter(_0x309352 => _0x309352.assetId !== text));
}
export function resolveAssetMentionRef({
  assetId = "",
  itemIndex = 0
} = {}) {
  return _assetMentionRefMap.get(normalizeText(assetId) + ":" + Number(itemIndex)) || null;
}
export function getAssetMentionCandidates({
  query = "",
  allowedTypes = null
} = {}) {
  const _0x211cec = normalizeText(query).replace(/^@+/, "").toLowerCase();
  const _0x761e21 = Array.isArray(allowedTypes) && allowedTypes.length ? new Set(allowedTypes) : null;
  return _assetMentionRefs.filter(_0x1e1b28 => {
    if (_0x761e21 && !_0x761e21.has(_0x1e1b28.type)) {
      return false;
    }
    if (!_0x211cec) {
      return true;
    }
    const _0x44fec6 = [_0x1e1b28.name, _0x1e1b28.assetName, _0x1e1b28.category, TYPE_LABELS[_0x1e1b28.type], _0x1e1b28.label, _0x1e1b28.insertLabel].join(" ").toLowerCase();
    return _0x44fec6.includes(_0x211cec);
  });
}
export function _resetAssetMentionRegistryForTests() {
  _assetMentionLibrarySettings = {
    categories: [],
    displayNames: {},
    parents: {}
  };
  rebuildIndex([]);
}
