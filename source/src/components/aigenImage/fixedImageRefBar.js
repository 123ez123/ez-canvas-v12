import { buildFixedInputAssetSlotMap } from "../../modules/fixedInputAssetRefs.js";
import { bindRefThumbFixedSlotDrag } from "../../modules/refThumbDragController.js";
import { createReferenceInputThumbnailHtml } from "../../modules/referenceInputThumbnail.js";
import { t } from "../../i18n/index.js";
import { escapeInputSlotLabelHtml, formatInputSlotLabelHtml } from "../shared/inputSlotLabelFormatter.js";
function escapeRefBarHtml(_0x30176e) {
  return escapeInputSlotLabelHtml(_0x30176e);
}
function getFixedImageSlotLabelHtml(_0x19760d, _0xa87b52) {
  const _0x54bd7d = String(_0xa87b52 || "").trim();
  const _0x1d122b = _0x19760d?.slotById?.[_0x54bd7d] || {};
  const _0x3d7e0e = String(_0x1d122b.label || _0x54bd7d).trim() || _0x54bd7d;
  return formatInputSlotLabelHtml(_0x3d7e0e);
}
function getFixedImageSlotTitle(_0x3cd40e, _0x426286) {
  const _0x34083a = String(_0x426286 || "").trim();
  const _0x3bc811 = _0x3cd40e?.slotById?.[_0x34083a] || {};
  return String(_0x3bc811.description || _0x3bc811.label || _0x34083a).trim() || _0x34083a;
}
function getFixedImageSlotAcceptMap(_0x3ec166) {
  const _0x1ad001 = {};
  (_0x3ec166?.visibleSlots || []).forEach(_0x3abbad => {
    const _0x18e2f0 = String(_0x3ec166?.slotKindById?.[_0x3abbad] || "").trim();
    if (_0x3abbad && _0x18e2f0) {
      _0x1ad001[_0x3abbad] = _0x18e2f0;
    }
  });
  return _0x1ad001;
}
function getItemKey(_0x2e974e) {
  return String(_0x2e974e?.key || _0x2e974e?.edgeId || "");
}
function createAssetSlotItem({
  ref: _0x3d1b90,
  slot: _0x366eb6,
  fixedInputConfig: _0x204df7,
  ensureThumbDecoded: _0x1f69d7
}) {
  if (!_0x3d1b90?.url) {
    return null;
  }
  const _0x13ff25 = String(_0x3d1b90.thumbUrl || _0x3d1b90.url || "").trim();
  if (!_0x13ff25) {
    return null;
  }
  _0x1f69d7(_0x13ff25);
  const _0x1c1796 = String(_0x3d1b90.assetId || "");
  const _0xa0f3ed = String(_0x3d1b90.itemIndex ?? "");
  const _0x2c0e3e = String(_0x3d1b90.assetMentionOccurrence ?? "");
  const _0x3d9ccf = String(_0x3d1b90.assetRefSource || "prompt");
  return {
    key: "asset:" + _0x3d9ccf + ":" + _0x1c1796 + ":" + _0xa0f3ed + ":image:" + _0x366eb6,
    edgeId: "",
    sourceId: "asset:" + _0x1c1796 + ":" + _0xa0f3ed,
    refSlot: _0x366eb6,
    type: "image",
    label: _0x3d1b90.label || _0x3d1b90.name || getFixedImageSlotTitle(_0x204df7, _0x366eb6),
    sig: "asset:" + _0x366eb6 + "|" + String(_0x3d1b90.url || "") + "|" + _0x13ff25,
    thumbHTML: createReferenceInputThumbnailHtml({
      kind: "image",
      thumbnailUrl: _0x13ff25
    }),
    thumbSrc: _0x13ff25,
    previewSrc: String(_0x3d1b90.url || _0x13ff25),
    virtual: true,
    assetId: _0x1c1796,
    assetIndex: _0xa0f3ed,
    assetOccurrence: _0x2c0e3e,
    assetRefSource: _0x3d9ccf,
    refType: "image"
  };
}
function hasAssignedVirtualAsset(_0x23bb53, _0x5c27ab) {
  if (!_0x5c27ab?.virtual) {
    return false;
  }
  return Array.from(_0x23bb53.values()).some(_0x247594 => _0x247594?.virtual && String(_0x247594.assetId || "") === String(_0x5c27ab.assetId || "") && String(_0x247594.assetIndex || "") === String(_0x5c27ab.assetIndex || "") && String(_0x247594.assetOccurrence || "") === String(_0x5c27ab.assetOccurrence || "") && String(_0x247594.assetRefSource || "prompt") === String(_0x5c27ab.assetRefSource || "prompt"));
}
function ensureFixedImageSkeleton({
  refBarEl: element_5d9456,
  attachBtnHTML: _0x1a8952,
  slotOrder: _0x3a3f23,
  fixedInputConfig: _0x579a75,
  owner: _0x5c6578
}) {
  let element_50b506 = element_5d9456.querySelector(".prompt-attachment-btn");
  let _0x55fcf4 = element_5d9456.querySelector(".rh-v5-ref-container") || element_5d9456.querySelector(".ref-thumb-container");
  const _0x478b8c = _0x3a3f23.every(_0x303d8c => _0x55fcf4?.querySelector?.("[data-slot=\"" + _0x303d8c + "\"]"));
  if (!element_50b506 || !_0x55fcf4 || !_0x478b8c) {
    const _0x3e351d = _0x3a3f23.map(_0x484397 => {
      const _0x51461a = escapeRefBarHtml(getFixedImageSlotTitle(_0x579a75, _0x484397));
      return "<button type=\"button\" class=\"ref-thumb-wrap ref-upload-slot rh-v5-ref-box\" data-ref-slot=\"" + escapeRefBarHtml(_0x484397) + "\" data-slot=\"" + escapeRefBarHtml(_0x484397) + "\" data-kind=\"image\" draggable=\"false\" title=\"" + _0x51461a + "\"><span class=\"ref-upload-label\">" + getFixedImageSlotLabelHtml(_0x579a75, _0x484397) + "</span></button>";
    }).join("");
    element_5d9456.innerHTML = _0x1a8952 + " <div class=\"ref-thumb-container rh-v5-ref-container\">" + _0x3e351d + "</div>";
    element_50b506 = element_5d9456.querySelector(".prompt-attachment-btn");
    _0x55fcf4 = element_5d9456.querySelector(".rh-v5-ref-container") || element_5d9456.querySelector(".ref-thumb-container");
    _0x5c6578._attachBtnIcon = element_50b506 ? element_50b506.querySelector(".btn-icon") : null;
  }
  return _0x55fcf4;
}
function collectFixedSlotItems({
  slotOrder: _0xf004,
  items: _0x3d9956,
  fixedInputConfig: _0x4fc18d,
  promptEl: _0x22af8c,
  targetNodeData: _0x210381,
  ensureThumbDecoded: _0x2b402d
}) {
  const map = new Map();
  const set = new Set();
  const set2 = new Set(_0xf004);
  for (const _0x12efeb of _0x3d9956) {
    if (_0x12efeb.type !== "image") {
      continue;
    }
    const itemKey = getItemKey(_0x12efeb);
    const _0x4dd753 = String(_0x12efeb.refSlot || "").trim();
    if (!itemKey || set.has(itemKey) || !set2.has(_0x4dd753)) {
      continue;
    }
    if (map.has(_0x4dd753)) {
      continue;
    }
    map.set(_0x4dd753, _0x12efeb);
    set.add(itemKey);
  }
  const fixedInputAssetSlotMap = buildFixedInputAssetSlotMap(_0x22af8c, {
    slotOrderByType: _0x4fc18d.slotOrderByType || {},
    visibleSlots: _0xf004,
    exclusiveGroups: _0x4fc18d.exclusiveGroups || [],
    occupiedSlots: new Set(map.keys()),
    nodeData: _0x210381
  });
  _0xf004.forEach(_0x3c4864 => {
    if (map.has(_0x3c4864)) {
      return;
    }
    const assetSlotItem = createAssetSlotItem({
      ref: fixedInputAssetSlotMap[_0x3c4864],
      slot: _0x3c4864,
      fixedInputConfig: _0x4fc18d,
      ensureThumbDecoded: _0x2b402d
    });
    if (assetSlotItem) {
      map.set(_0x3c4864, assetSlotItem);
    }
  });
  for (const _0x16dbbe of _0x3d9956) {
    if (_0x16dbbe.type !== "image") {
      continue;
    }
    const itemKey = getItemKey(_0x16dbbe);
    if (!itemKey || set.has(itemKey)) {
      continue;
    }
    if (hasAssignedVirtualAsset(map, _0x16dbbe)) {
      continue;
    }
    const _0x3d76db = _0xf004.find(_0x486791 => !map.has(_0x486791));
    if (!_0x3d76db) {
      break;
    }
    map.set(_0x3d76db, _0x16dbbe);
    set.add(itemKey);
  }
  return map;
}
function syncFixedSlotElement({
  container: _0x33d8f1,
  slot: _0x5eaf7d,
  item: _0x2b8349,
  fixedInputConfig: _0x40177f,
  revealRefThumbMedia: _0x2f7035
}) {
  const fixedImageSlotTitle = getFixedImageSlotTitle(_0x40177f, _0x5eaf7d);
  let element_3072a4 = _0x33d8f1?.querySelector?.("[data-slot=\"" + _0x5eaf7d + "\"]");
  if (_0x2b8349 && element_3072a4?.classList?.contains?.("ref-upload-slot")) {
    const element = document.createElement("div");
    element.className = "ref-thumb-wrap rh-v5-ref-box" + (_0x2b8349.virtual ? " ref-thumb-wrap--asset" : "");
    element_3072a4.replaceWith(element);
    element_3072a4 = element;
  } else if (!_0x2b8349 && element_3072a4 && !element_3072a4.classList?.contains?.("ref-upload-slot")) {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "ref-thumb-wrap ref-upload-slot rh-v5-ref-box";
    element_3072a4.replaceWith(element);
    element_3072a4 = element;
  } else if (!element_3072a4) {
    element_3072a4 = document.createElement(_0x2b8349 ? "div" : "button");
    _0x33d8f1?.appendChild(element_3072a4);
  }
  if (!element_3072a4) {
    return;
  }
  element_3072a4.dataset.refSlot = _0x5eaf7d;
  element_3072a4.dataset.slot = _0x5eaf7d;
  element_3072a4.dataset.kind = "image";
  element_3072a4.title = fixedImageSlotTitle;
  if (_0x2b8349) {
    element_3072a4.className = "ref-thumb-wrap rh-v5-ref-box" + (_0x2b8349.virtual ? " ref-thumb-wrap--asset" : "");
    element_3072a4.classList.remove("ref-upload-slot");
    element_3072a4.setAttribute("draggable", _0x2b8349.virtual ? "false" : "true");
    element_3072a4.dataset.refKey = getItemKey(_0x2b8349);
    element_3072a4.dataset.edgeId = _0x2b8349.edgeId || "";
    element_3072a4.dataset.sourceId = _0x2b8349.sourceId || "";
    element_3072a4.dataset.refOrigin = _0x2b8349.virtual ? "asset" : "node";
    if (_0x2b8349.virtual) {
      element_3072a4.dataset.assetId = _0x2b8349.assetId || "";
      element_3072a4.dataset.assetIndex = _0x2b8349.assetIndex || "";
      element_3072a4.dataset.assetOccurrence = _0x2b8349.assetOccurrence || "";
      element_3072a4.dataset.assetRefSource = _0x2b8349.assetRefSource || "prompt";
      element_3072a4.dataset.refType = _0x2b8349.refType || _0x2b8349.type || "";
    } else {
      delete element_3072a4.dataset.assetId;
      delete element_3072a4.dataset.assetIndex;
      delete element_3072a4.dataset.assetOccurrence;
      delete element_3072a4.dataset.assetRefSource;
      delete element_3072a4.dataset.refType;
    }
    if (element_3072a4.dataset.sig !== _0x2b8349.sig) {
      element_3072a4.innerHTML = _0x2b8349.thumbHTML + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + t("aigenImage.refs.removeReference") + "\">&times;</button>";
      element_3072a4.dataset.sig = _0x2b8349.sig;
      _0x2f7035(element_3072a4, _0x2b8349.sig);
    }
    if (_0x2b8349.thumbSrc) {
      element_3072a4.dataset.thumbSrc = _0x2b8349.thumbSrc;
    } else {
      delete element_3072a4.dataset.thumbSrc;
    }
    if (_0x2b8349.previewSrc) {
      element_3072a4.dataset.previewSrc = _0x2b8349.previewSrc;
    } else {
      delete element_3072a4.dataset.previewSrc;
    }
    return;
  }
  element_3072a4.className = "ref-thumb-wrap ref-upload-slot rh-v5-ref-box";
  element_3072a4.setAttribute("draggable", "false");
  ["refKey", "edgeId", "sourceId", "refOrigin", "assetId", "assetIndex", "assetOccurrence", "assetRefSource", "refType", "sig", "thumbSrc", "previewSrc"].forEach(_0x584c5f => {
    if (element_3072a4.dataset[_0x584c5f]) {
      delete element_3072a4.dataset[_0x584c5f];
    }
  });
  const _0x568500 = "<span class=\"ref-upload-label\">" + getFixedImageSlotLabelHtml(_0x40177f, _0x5eaf7d) + "</span>";
  if (element_3072a4.innerHTML !== _0x568500) {
    element_3072a4.innerHTML = _0x568500;
  }
}
export function renderManifestFixedImageRefBar({
  owner: _0x26814d,
  refBarEl: element_712157,
  promptEl: _0x1e5dd1,
  attachBtnHTML: _0x95279f,
  fixedInputConfig: _0x5553ae,
  items: _0x49825b,
  targetNodeData: _0x597448,
  sourceIdToLabel: _0x574a1d,
  store: _0x44bacb,
  nodeId: _0xa45140,
  ensureThumbDecoded: _0x401f4a,
  revealRefThumbMedia: _0xc3cc7f,
  syncPillLabels: _0x59a4ae
}) {
  const _0x5015f7 = (_0x5553ae?.visibleSlots || []).map(_0x29f1c7 => String(_0x29f1c7 || "").trim()).filter(_0x2a8e54 => _0x2a8e54 && String(_0x5553ae?.slotKindById?.[_0x2a8e54] || "") === "image");
  if (_0x5015f7.length === 0) {
    return false;
  }
  element_712157.classList.add("active", "rh-v5-refbar");
  _0x26814d._lastRefHTML = "__rh-manifest-fixed-image__:" + _0x5015f7.join(",");
  const fixedImageSkeleton = ensureFixedImageSkeleton({
    refBarEl: element_712157,
    attachBtnHTML: _0x95279f,
    slotOrder: _0x5015f7,
    fixedInputConfig: _0x5553ae,
    owner: _0x26814d
  });
  const fixedSlotItems = collectFixedSlotItems({
    slotOrder: _0x5015f7,
    items: _0x49825b,
    fixedInputConfig: _0x5553ae,
    promptEl: _0x1e5dd1,
    targetNodeData: _0x597448,
    ensureThumbDecoded: _0x401f4a
  });
  const set = new Set(_0x5015f7);
  Array.from(fixedImageSkeleton?.querySelectorAll?.("[data-slot]") || []).filter(_0x1ef624 => !set.has(String(_0x1ef624?.dataset?.slot || ""))).forEach(_0x24851f => _0x24851f.remove());
  _0x5015f7.forEach(_0x352e8e => {
    syncFixedSlotElement({
      container: fixedImageSkeleton,
      slot: _0x352e8e,
      item: fixedSlotItems.get(_0x352e8e) || null,
      fixedInputConfig: _0x5553ae,
      revealRefThumbMedia: _0xc3cc7f
    });
  });
  bindRefThumbFixedSlotDrag({
    owner: _0x26814d,
    container: fixedImageSkeleton,
    store: _0x44bacb,
    nodeId: _0xa45140,
    acceptMap: getFixedImageSlotAcceptMap(_0x5553ae)
  });
  _0x26814d._syncBtnIconState();
  _0x59a4ae(_0x26814d, _0x574a1d);
  return true;
}
