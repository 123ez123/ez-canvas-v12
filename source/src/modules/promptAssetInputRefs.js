import { resolveAssetMentionRef } from "./assetMentionRegistry.js";
import { normalizeInputKind, resolveEffectiveInputKind } from "./modelInputPolicy.js";
import { sanitizePromptHtml } from "../utils/dom.js";
const PROMPT_MENTION_TYPE_MAP = Object.freeze({
  text: "text",
  "source-text": "text",
  "ai-text": "text",
  image: "image",
  "source-image": "image",
  "ai-image": "image",
  video: "video",
  "source-video": "video",
  "ai-video": "video",
  audio: "audio",
  "source-audio": "audio",
  "ai-audio": "audio"
});
export const PROMPT_ASSET_INPUT_REFS_FIELD = "promptAssetInputRefs";
export function normalizePromptMentionType(_0x5127fe) {
  const _0x3cdaaf = String(_0x5127fe || "").trim();
  return normalizeInputKind(PROMPT_MENTION_TYPE_MAP[_0x3cdaaf] || _0x3cdaaf);
}
export function normalizePromptAssetInputRefRecord(_0x36edf5 = {}) {
  if (!_0x36edf5 || typeof _0x36edf5 !== "object") {
    return null;
  }
  const _0x38d69b = String(_0x36edf5.assetId || "").trim();
  const _0x3cfe51 = _0x36edf5.itemIndex !== undefined && _0x36edf5.itemIndex !== null ? _0x36edf5.itemIndex : _0x36edf5.assetIndex;
  const _0x581669 = Number(_0x3cfe51);
  const promptMentionType = normalizePromptMentionType(_0x36edf5.type);
  if (!_0x38d69b || !Number.isFinite(_0x581669) || !promptMentionType || promptMentionType === "text") {
    return null;
  }
  return {
    assetId: _0x38d69b,
    itemIndex: Math.max(0, Math.trunc(_0x581669)),
    type: promptMentionType
  };
}
export function getPromptAssetInputRefRecords(_0x375041 = {}) {
  const _0x3f8182 = _0x375041?.[PROMPT_ASSET_INPUT_REFS_FIELD];
  if (!Array.isArray(_0x3f8182)) {
    return [];
  }
  return _0x3f8182.map(_0x72227e => normalizePromptAssetInputRefRecord(_0x72227e)).filter(Boolean);
}
function getPillDatasetValue(_0xf51da9, _0x35a5e7, _0x23f0e4 = "") {
  const _0x26ab81 = String(_0xf51da9?.dataset?.[_0x35a5e7] || "").trim();
  if (_0x26ab81) {
    return _0x26ab81;
  }
  if (_0x23f0e4 && typeof _0xf51da9?.getAttribute === "function") {
    return String(_0xf51da9.getAttribute(_0x23f0e4) || "").trim();
  }
  return "";
}
function isRefPillNode(element_20fd65) {
  if (!element_20fd65) {
    return false;
  }
  if (typeof element_20fd65.classList?.contains === "function") {
    return element_20fd65.classList.contains("ref-pill");
  }
  return String(element_20fd65.className || "").split(/\s+/).filter(Boolean).includes("ref-pill");
}
function isAssetMentionPill(_0x55141a) {
  return getPillDatasetValue(_0x55141a, "refOrigin", "data-ref-origin") === "asset";
}
export function getAssetMentionRefFromPillNode(_0x20ca08) {
  if (!isRefPillNode(_0x20ca08) || !isAssetMentionPill(_0x20ca08)) {
    return null;
  }
  const pillDatasetValue = getPillDatasetValue(_0x20ca08, "assetId", "data-asset-id");
  const pillDatasetValue2 = getPillDatasetValue(_0x20ca08, "assetIndex", "data-asset-index");
  const _0x719124 = Number(pillDatasetValue2);
  if (!pillDatasetValue || !Number.isFinite(_0x719124)) {
    return null;
  }
  return resolveAssetMentionRef({
    assetId: pillDatasetValue,
    itemIndex: _0x719124
  });
}
function normalizeAllowedMentionTypes(_0x55e327 = null) {
  if (Array.isArray(_0x55e327) && _0x55e327.length) {
    return new Set(_0x55e327.map(_0x329226 => normalizePromptMentionType(_0x329226)).filter(Boolean));
  } else {
    return null;
  }
}
function appendResolvedAssetInputRefFromRecord(_0x3cf095, _0xd50910, _0x3741a6, {
  allowed = null,
  assetRefSource = "prompt",
  promptAssetRefIndex = null
} = {}) {
  const _0x4409e1 = String(_0x3741a6?.assetId || "").trim();
  const _0x2e6cba = _0x3741a6?.itemIndex !== undefined && _0x3741a6?.itemIndex !== null ? _0x3741a6.itemIndex : _0x3741a6?.assetIndex;
  const _0x764723 = Number(_0x2e6cba);
  const effectiveInputKind = resolveEffectiveInputKind(_0x3741a6) || normalizePromptMentionType(_0x3741a6?.type);
  if (!_0x4409e1 || !Number.isFinite(_0x764723) || !effectiveInputKind || allowed && !allowed.has(effectiveInputKind)) {
    return false;
  }
  const _0x121511 = Math.max(0, Math.trunc(_0x764723));
  const assetMentionRef = resolveAssetMentionRef({
    assetId: _0x4409e1,
    itemIndex: _0x121511
  });
  if (!assetMentionRef) {
    return false;
  }
  const effectiveInputKind2 = resolveEffectiveInputKind(assetMentionRef) || normalizePromptMentionType(assetMentionRef.type || effectiveInputKind);
  if (!effectiveInputKind2 || effectiveInputKind2 !== effectiveInputKind) {
    return false;
  }
  if (effectiveInputKind === "text") {
    if (!String(assetMentionRef.content || "").trim()) {
      return false;
    }
  } else if (!String(assetMentionRef.url || "").trim()) {
    return false;
  }
  const _0x5c1860 = _0x4409e1 + ":" + _0x121511 + ":" + effectiveInputKind;
  const _0x4f38ec = _0xd50910.get(_0x5c1860) || 0;
  _0xd50910.set(_0x5c1860, _0x4f38ec + 1);
  const _0x5efd61 = {
    ...assetMentionRef,
    type: effectiveInputKind,
    assetMentionOccurrence: _0x4f38ec,
    assetRefSource: assetRefSource
  };
  if (Number.isFinite(Number(promptAssetRefIndex))) {
    _0x5efd61.promptAssetRefIndex = Math.max(0, Math.trunc(Number(promptAssetRefIndex)));
  }
  _0x3cf095.push(_0x5efd61);
  return true;
}
export function getAssetInputRefsFromPrompt(element_3e5f3b = null, {
  allowedTypes = null
} = {}) {
  if (!element_3e5f3b || typeof element_3e5f3b.querySelectorAll !== "function") {
    return [];
  }
  const allowedMentionTypes = normalizeAllowedMentionTypes(allowedTypes);
  const _0x134f2d = [];
  const map = new Map();
  element_3e5f3b.querySelectorAll(".ref-pill").forEach(_0x3be3a5 => {
    if (!isAssetMentionPill(_0x3be3a5)) {
      return;
    }
    const assetMentionRefFromPillNode = getAssetMentionRefFromPillNode(_0x3be3a5);
    if (!assetMentionRefFromPillNode) {
      return;
    }
    const effectiveInputKind = resolveEffectiveInputKind(assetMentionRefFromPillNode) || normalizePromptMentionType(assetMentionRefFromPillNode.type);
    if (!effectiveInputKind || allowedMentionTypes && !allowedMentionTypes.has(effectiveInputKind)) {
      return;
    }
    if (effectiveInputKind === "text") {
      if (!String(assetMentionRefFromPillNode.content || "").trim()) {
        return;
      }
    } else if (!String(assetMentionRefFromPillNode.url || "").trim()) {
      return;
    }
    const _0x323731 = assetMentionRefFromPillNode.assetId + ":" + assetMentionRefFromPillNode.itemIndex + ":" + effectiveInputKind;
    const _0x3b90e3 = map.get(_0x323731) || 0;
    map.set(_0x323731, _0x3b90e3 + 1);
    _0x134f2d.push({
      ...assetMentionRefFromPillNode,
      type: effectiveInputKind,
      assetMentionOccurrence: _0x3b90e3,
      assetRefSource: "prompt"
    });
  });
  return _0x134f2d;
}
function decodeHtmlAttrValue(_0x295c6d) {
  return String(_0x295c6d || "").replace(/&quot;/g, "\"").replace(/&#39;/g, "'").replace(/&apos;/g, "'").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&amp;/g, "&");
}
function getHtmlAttrValue(_0x5a0139 = "", _0x3aace5 = "") {
  const _0x18ea67 = String(_0x3aace5 || "").trim();
  if (!_0x18ea67) {
    return "";
  }
  const _0xc2d150 = _0x18ea67.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
  const regExp = new RegExp(_0xc2d150 + "\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s>]+))", "i");
  const _0xd2793f = String(_0x5a0139 || "").match(regExp);
  if (!_0xd2793f) {
    return "";
  }
  return decodeHtmlAttrValue(_0xd2793f[1] ?? _0xd2793f[2] ?? _0xd2793f[3] ?? "").trim();
}
function htmlClassAttrContains(_0x3908ab = "", _0x11efd7 = "") {
  return getHtmlAttrValue(_0x3908ab, "class").split(/\s+/).filter(Boolean).includes(_0x11efd7);
}
export function getAssetInputRefsFromPromptHtml(_0xffd8a2 = "", {
  allowedTypes = null
} = {}) {
  const allowedMentionTypes = normalizeAllowedMentionTypes(allowedTypes);
  const _0x22d9cd = sanitizePromptHtml(_0xffd8a2);
  if (!_0x22d9cd) {
    return [];
  }
  const _0x1976a5 = [];
  const map = new Map();
  const _0x531db9 = /<span\b([^>]*)>([\s\S]*?)<\/span>/gi;
  let _0x21901a = null;
  while (_0x21901a = _0x531db9.exec(_0x22d9cd)) {
    const _0x188bb3 = _0x21901a[1] || "";
    if (!htmlClassAttrContains(_0x188bb3, "ref-pill")) {
      continue;
    }
    if (getHtmlAttrValue(_0x188bb3, "data-ref-origin") !== "asset") {
      continue;
    }
    appendResolvedAssetInputRefFromRecord(_0x1976a5, map, {
      assetId: getHtmlAttrValue(_0x188bb3, "data-asset-id"),
      itemIndex: getHtmlAttrValue(_0x188bb3, "data-asset-index"),
      type: getHtmlAttrValue(_0x188bb3, "data-ref-type")
    }, {
      allowed: allowedMentionTypes,
      assetRefSource: "prompt"
    });
  }
  return _0x1976a5;
}
export function getPromptAssetInputRefsFromNode(_0x1dde07 = {}, {
  allowedTypes = null
} = {}) {
  const allowedMentionTypes = normalizeAllowedMentionTypes(allowedTypes);
  const _0x3cb7fc = [];
  const map = new Map();
  getPromptAssetInputRefRecords(_0x1dde07).forEach((_0x1d2e53, _0x1c3d15) => {
    const promptMentionType = normalizePromptMentionType(_0x1d2e53.type);
    if (!promptMentionType || promptMentionType === "text") {
      return;
    }
    appendResolvedAssetInputRefFromRecord(_0x3cb7fc, map, _0x1d2e53, {
      allowed: allowedMentionTypes,
      assetRefSource: "hidden",
      promptAssetRefIndex: _0x1c3d15
    });
  });
  return _0x3cb7fc;
}
export function getAssetInputRefsFromNodeData(payload = {}, {
  allowedTypes = null
} = {}) {
  return [...getAssetInputRefsFromPromptHtml(payload?.prompt || "", {
    allowedTypes: allowedTypes
  }), ...getPromptAssetInputRefsFromNode(payload || {}, {
    allowedTypes: allowedTypes
  })];
}
export function getAssetInputRefsFromPromptAndNode(_0x56c783 = null, {
  nodeData = null,
  allowedTypes = null,
  dedupe = false
} = {}) {
  const _0x407555 = [...getAssetInputRefsFromPrompt(_0x56c783, {
    allowedTypes: allowedTypes
  }), ...getPromptAssetInputRefsFromNode(nodeData || {}, {
    allowedTypes: allowedTypes
  })];
  if (!dedupe) {
    return _0x407555;
  }
  const map = new Map();
  for (const _0x3e63ed of _0x407555) {
    const _0x2f8757 = _0x3e63ed.assetId + ":" + _0x3e63ed.itemIndex + ":" + _0x3e63ed.type + ":" + _0x3e63ed.assetRefSource;
    if (map.has(_0x2f8757)) {
      map.get(_0x2f8757).assetMentionOccurrence = -1;
    } else {
      map.set(_0x2f8757, {
        ..._0x3e63ed
      });
    }
  }
  return [...map.values()];
}
