import AppStoreDefault from "../core/stores/appStore.js";
import { generateId, screenToWorld } from "../core/math.js";
import { commit } from "../modules/history.js";
import { onLocaleChange, t } from "../i18n/index.js";
import { calcSafeSpawnPosNearNode } from "../modules/nodeSpawn.js";
import { saveOutputBlob } from "../modules/project.js";
import { buildCanvasLocalImageFields } from "../services/canvasMediaLocalService.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../services/fileService.js";
import { buildCollageAspectRatioPatch, buildCollageCollapsePatch, buildCollageDividerDragPatch, buildCollageItemSwapPatch, buildCollageLayoutPatch, COLLAGE_ASPECT_RATIO_OPTIONS, COLLAGE_BACKGROUND_OPTIONS, COLLAGE_EXPORT_RESOLUTIONS, COLLAGE_TEMPLATE_GROUPS, getCollageAspectRatioOption, getCollageBackgroundOption, getCollageExportResolution, getCollageLayoutStyle, getCollageLayoutPreset, isCollageBackgroundTransparent, isCollageItemEmpty, normalizeCollageImageScale, normalizeCollageBackgroundColor, normalizeEmptyCollageItem, normalizeCollageStyleValue, resolveCollageExportSize, resolveCollageEditableDividers, resolveCollageItemFrames, resolveCollageItemPreviewUrl, resolveCollageSizeByShortSide, resolveCollageItemSourceImage } from "../modules/collage/collageFactory.js";
const COLLAGE_IMAGE_DRAG_OUT_THRESHOLD_PX = 8;
const COLLAGE_IMAGE_LOAD_CACHE_LIMIT = 48;
const collageImageLoadCache = new Map();
function collageText(_0x1a6906, _0x3d7c98 = {}) {
  return t("collageNode." + _0x1a6906, _0x3d7c98);
}
function collageTextOrFallback(_0x27d0d4, _0x344dd3, _0xe79970 = {}) {
  const _0x36dc8c = "collageNode." + _0x27d0d4;
  const _0x5cb40a = t(_0x36dc8c, _0xe79970);
  if (_0x5cb40a === _0x36dc8c) {
    return _0x344dd3;
  } else {
    return _0x5cb40a;
  }
}
function getCollagePresetLabel(_0x240ea8) {
  if (!_0x240ea8) {
    return "";
  }
  return collageTextOrFallback("layouts." + _0x240ea8.id, _0x240ea8.label || "");
}
function getCollageBackgroundLabel(_0x27accb) {
  if (!_0x27accb) {
    return "";
  }
  return collageTextOrFallback("backgrounds." + _0x27accb.id, _0x27accb.label || "");
}
function toPositiveNumber(_0x4ddf46, _0x1a9962 = 0) {
  const _0x5be2bc = Number(_0x4ddf46);
  if (Number.isFinite(_0x5be2bc) && _0x5be2bc > 0) {
    return _0x5be2bc;
  } else {
    return _0x1a9962;
  }
}
function clamp01(_0x3f06ee, _0x41a2b8 = 0.5) {
  const _0x4bdbcd = Number(_0x3f06ee);
  if (!Number.isFinite(_0x4bdbcd)) {
    return _0x41a2b8;
  }
  return Math.min(1, Math.max(0, _0x4bdbcd));
}
function createSvgIcon(_0x90a7f2) {
  const _0x34b162 = "http://www.w3.org/2000/svg";
  const elementNS = document.createElementNS(_0x34b162, "svg");
  elementNS.setAttribute("width", "16");
  elementNS.setAttribute("height", "16");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2");
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  for (const _0x510673 of _0x90a7f2) {
    const elementNS2 = document.createElementNS(_0x34b162, "path");
    elementNS2.setAttribute("d", _0x510673);
    elementNS.appendChild(elementNS2);
  }
  return elementNS;
}
function canvasToBlob(_0x4c57e5, _0x4a113a, _0x61519e) {
  return new Promise((_0x5e6739, _0x231c22) => {
    _0x4c57e5.toBlob(_0x2f2f93 => {
      if (_0x2f2f93) {
        _0x5e6739(_0x2f2f93);
      } else {
        _0x231c22(new Error(collageText("errors.exportBlobFailed")));
      }
    }, _0x4a113a, _0x61519e);
  });
}
function loadImage(_0x3aa0b2) {
  const _0x53a1ad = String(_0x3aa0b2 || "").trim();
  if (!_0x53a1ad) {
    return Promise.reject(new Error(collageText("errors.emptyImageUrl")));
  }
  const _0x3b1a3f = collageImageLoadCache.get(_0x53a1ad);
  if (_0x3b1a3f) {
    collageImageLoadCache.delete(_0x53a1ad);
    collageImageLoadCache.set(_0x53a1ad, _0x3b1a3f);
    return _0x3b1a3f;
  }
  const promise = new Promise((_0x271459, _0x5a03c0) => {
    const image = new Image();
    image.crossOrigin = "anonymous";
    image.onload = () => {
      if (typeof image.decode === "function") {
        image.decode().catch(() => {}).finally(() => _0x271459(image));
      } else {
        _0x271459(image);
      }
    };
    image.onerror = () => {
      collageImageLoadCache.delete(_0x53a1ad);
      _0x5a03c0(new Error(collageText("errors.imageLoadFailed")));
    };
    image.src = _0x53a1ad;
  });
  collageImageLoadCache.set(_0x53a1ad, promise);
  while (collageImageLoadCache.size > COLLAGE_IMAGE_LOAD_CACHE_LIMIT) {
    const value = collageImageLoadCache.keys().next().value;
    collageImageLoadCache.delete(value);
  }
  return promise;
}
function drawImageCover(_0x56ed55, node, _0x28a06c, _0x1a2865, _0x4ae9ca, _0x10181f, _0x329b43, _0x2710c8, _0x3a1ff7 = 1) {
  const naturalWidth = node.naturalWidth || node.width;
  const naturalHeight = node.naturalHeight || node.height;
  if (!(naturalWidth > 0) || !(naturalHeight > 0) || !(_0x4ae9ca > 0) || !(_0x10181f > 0)) {
    return false;
  }
  const _0x6dd68 = _0x4ae9ca / _0x10181f;
  const _0x1d8fbe = naturalWidth / naturalHeight;
  const collageImageScale = normalizeCollageImageScale(_0x3a1ff7);
  let _0x48ee88 = 0;
  let _0x4b9388 = 0;
  let _0x1d02e1 = naturalWidth;
  let _0x5debbc = naturalHeight;
  if (_0x1d8fbe > _0x6dd68) {
    _0x1d02e1 = naturalHeight * _0x6dd68 / collageImageScale;
    _0x5debbc = naturalHeight / collageImageScale;
    _0x48ee88 = (naturalWidth - _0x1d02e1) * clamp01(_0x329b43);
    _0x4b9388 = (naturalHeight - _0x5debbc) * clamp01(_0x2710c8);
  } else {
    _0x1d02e1 = naturalWidth / collageImageScale;
    _0x5debbc = naturalWidth / _0x6dd68 / collageImageScale;
    _0x48ee88 = (naturalWidth - _0x1d02e1) * clamp01(_0x329b43);
    _0x4b9388 = (naturalHeight - _0x5debbc) * clamp01(_0x2710c8);
  }
  _0x56ed55.drawImage(node, _0x48ee88, _0x4b9388, _0x1d02e1, _0x5debbc, _0x28a06c, _0x1a2865, _0x4ae9ca, _0x10181f);
  return true;
}
function drawRoundedRectPath(_0xe772f3, _0x5c1c66, _0x273247, _0x135d3, _0x1b6054, _0x350188) {
  const _0x5eb8b9 = Math.max(0, Math.min(_0x350188, _0x135d3 / 2, _0x1b6054 / 2));
  _0xe772f3.beginPath();
  if (typeof _0xe772f3.roundRect === "function") {
    _0xe772f3.roundRect(_0x5c1c66, _0x273247, _0x135d3, _0x1b6054, _0x5eb8b9);
    return;
  }
  _0xe772f3.moveTo(_0x5c1c66 + _0x5eb8b9, _0x273247);
  _0xe772f3.lineTo(_0x5c1c66 + _0x135d3 - _0x5eb8b9, _0x273247);
  _0xe772f3.quadraticCurveTo(_0x5c1c66 + _0x135d3, _0x273247, _0x5c1c66 + _0x135d3, _0x273247 + _0x5eb8b9);
  _0xe772f3.lineTo(_0x5c1c66 + _0x135d3, _0x273247 + _0x1b6054 - _0x5eb8b9);
  _0xe772f3.quadraticCurveTo(_0x5c1c66 + _0x135d3, _0x273247 + _0x1b6054, _0x5c1c66 + _0x135d3 - _0x5eb8b9, _0x273247 + _0x1b6054);
  _0xe772f3.lineTo(_0x5c1c66 + _0x5eb8b9, _0x273247 + _0x1b6054);
  _0xe772f3.quadraticCurveTo(_0x5c1c66, _0x273247 + _0x1b6054, _0x5c1c66, _0x273247 + _0x1b6054 - _0x5eb8b9);
  _0xe772f3.lineTo(_0x5c1c66, _0x273247 + _0x5eb8b9);
  _0xe772f3.quadraticCurveTo(_0x5c1c66, _0x273247, _0x5c1c66 + _0x5eb8b9, _0x273247);
}
function drawRoundedImageCover(_0x4b38d7, _0x193b07, node, _0x211113, _0x338095, _0x3f1429, _0x5750ad) {
  if (_0x211113 > 0) {
    _0x4b38d7.save();
    drawRoundedRectPath(_0x4b38d7, node.x, node.y, node.width, node.height, _0x211113);
    _0x4b38d7.clip();
  }
  const _0x4c5edb = drawImageCover(_0x4b38d7, _0x193b07, node.x, node.y, node.width, node.height, _0x338095, _0x3f1429, _0x5750ad);
  if (_0x211113 > 0) {
    _0x4b38d7.restore();
  }
  return _0x4c5edb;
}
function getDocumentCssVar(_0x7725c0) {
  try {
    return getComputedStyle(document.documentElement).getPropertyValue(_0x7725c0).trim();
  } catch {
    return "";
  }
}
function resolveCssColorValue(_0x2b16b5) {
  const collageBackgroundColor = normalizeCollageBackgroundColor(_0x2b16b5);
  if (isCollageBackgroundTransparent(collageBackgroundColor)) {
    return "transparent";
  }
  const _0x1e7c7d = collageBackgroundColor.match(/^var\(\s*(--[\w-]+)\s*\)$/);
  if (_0x1e7c7d) {
    return getDocumentCssVar(_0x1e7c7d[1]);
  }
  return collageBackgroundColor;
}
function createBlobObjectUrl(_0x4ab9eb) {
  const URL = globalThis.URL || globalThis.window?.URL;
  if (!_0x4ab9eb || typeof URL?.createObjectURL !== "function") {
    return "";
  }
  try {
    return URL.createObjectURL(_0x4ab9eb);
  } catch (error_13ca97) {
    return "";
  }
}
function revokeBlobObjectUrl(_0x3c3c06) {
  if (!_0x3c3c06 || !String(_0x3c3c06).startsWith("blob:")) {
    return;
  }
  const URL = globalThis.URL || globalThis.window?.URL;
  if (typeof URL?.revokeObjectURL !== "function") {
    return;
  }
  try {
    URL.revokeObjectURL(_0x3c3c06);
  } catch (error_6904eb) {}
}
export class CollageNode {
  constructor(_0x4be0a0) {
    this._data = _0x4be0a0 && typeof _0x4be0a0 === "object" ? _0x4be0a0 : {};
    this.id = this._data.id;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component collage-node";
    this._isEditing = !!this._data.isEditing;
    this._isCollapsed = !!this._data.isCollapsed;
    this._isExporting = false;
    this._isCompositing = false;
    this._openMenuKey = "";
    this._menuOutsideListeners = [];
    this._activeImageDrag = null;
    this._activeDividerDrag = null;
    this._itemsCommitTimer = null;
    this._previewSignature = "";
    this._highlightedSlotIndex = -1;
    this._unsubscribeLocale = null;
  }
  mount() {
    this._subscribeLocaleChanges();
    this._removeMenuOutsideListeners();
    this.el.replaceChildren();
    this._isEditing = !!this._data.isEditing;
    this._isCollapsed = !!this._data.isCollapsed;
    this._syncRootState();
    this._toolbarEl = this._createToolbar();
    this.el.appendChild(this._toolbarEl);
    const element = document.createElement("div");
    element.className = "collage-board";
    const collageBackgroundOption = getCollageBackgroundOption(this._data.backgroundColor);
    element.dataset.collageBackground = collageBackgroundOption.id;
    element.addEventListener("dblclick", event_396e1e => {
      event_396e1e.preventDefault();
      event_396e1e.stopPropagation();
      this._toggleEdit(true);
    });
    element.appendChild(this._createPreviewLayer());
    this.el.appendChild(element);
    this._boardEl = element;
    this._previewSignature = this._getPreviewSignature();
    return this.el;
  }
  update(_0x36755b) {
    this._data = _0x36755b && typeof _0x36755b === "object" ? _0x36755b : {};
    this._isEditing = !!this._data.isEditing;
    this._isCollapsed = !!this._data.isCollapsed;
    if (!this._boardEl || !this._toolbarEl) {
      this.mount();
      return;
    }
    this._syncBoardBackground();
    this._syncToolbarState();
    const _0x559619 = this._getPreviewSignature();
    if (_0x559619 !== this._previewSignature) {
      this._syncPreviewLayer();
    } else {
      this._syncEditingState();
    }
  }
  unmount() {
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    this._endImageDrag({
      shouldCommit: false
    });
    this._endDividerDrag({
      shouldCommit: false
    });
    this._removeMenuOutsideListeners();
    if (this._itemsCommitTimer) {
      clearTimeout(this._itemsCommitTimer);
      this._itemsCommitTimer = null;
    }
    this._openMenuKey = "";
  }
  _subscribeLocaleChanges() {
    if (this._unsubscribeLocale) {
      return;
    }
    this._unsubscribeLocale = onLocaleChange(() => {
      this.mount();
    });
  }
  highlightSlot(_0x5258c8) {
    const _0x19bef1 = Number(_0x5258c8);
    const _0x3c2869 = Number.isInteger(_0x19bef1) && _0x19bef1 >= 0 ? _0x19bef1 : -1;
    if (this._highlightedSlotIndex === _0x3c2869) {
      return;
    }
    const _highlightedSlotIndex = this._highlightedSlotIndex;
    this._highlightedSlotIndex = _0x3c2869;
    if (_highlightedSlotIndex >= 0) {
      this._getTileByIndex(_highlightedSlotIndex)?.classList.remove("is-drop-highlight");
    } else {
      this.el.querySelectorAll(".collage-item.is-drop-highlight").forEach(element_bfb0ea => element_bfb0ea.classList.remove("is-drop-highlight"));
    }
    if (_0x3c2869 < 0) {
      return;
    }
    this._getTileByIndex(_0x3c2869)?.classList.add("is-drop-highlight");
  }
  previewItems(_0x27b1ec) {
    if (!Array.isArray(_0x27b1ec)) {
      return;
    }
    this._data = {
      ...this._data,
      items: _0x27b1ec
    };
    this._syncPreviewLayer();
  }
  _getPreviewSignature(node = this._data) {
    const collageLayoutStyle = getCollageLayoutStyle(node);
    const _0x4bcb2f = (Array.isArray(node?.items) ? node.items : []).map(asset => ({
      id: asset?.id || "",
      slotIndex: asset?.slotIndex ?? null,
      x: Number(asset?.x) || 0,
      y: Number(asset?.y) || 0,
      width: Number(asset?.width) || 0,
      height: Number(asset?.height) || 0,
      url: String(asset?.url || ""),
      localPath: String(asset?.localPath || ""),
      thumbLocalPath: String(asset?.thumbLocalPath || ""),
      sourceLocalPath: String(asset?.sourceLocalPath || ""),
      sourceUrl: String(asset?.sourceUrl || ""),
      sourceDisplayWidth: Number(asset?.sourceDisplayWidth) || 0,
      sourceDisplayHeight: Number(asset?.sourceDisplayHeight) || 0,
      label: String(asset?.label || ""),
      fit: String(asset?.fit || ""),
      focusX: clamp01(asset?.focusX),
      focusY: clamp01(asset?.focusY),
      imageScale: normalizeCollageImageScale(asset?.imageScale),
      isEmpty: !!asset?.isEmpty
    }));
    return JSON.stringify({
      width: toPositiveNumber(node?.width, 1),
      height: toPositiveNumber(node?.height, 1),
      outerPadding: collageLayoutStyle.outerPadding,
      gap: collageLayoutStyle.gap,
      cornerRadius: collageLayoutStyle.cornerRadius,
      items: _0x4bcb2f
    });
  }
  _createToolbar() {
    const element = document.createElement("div");
    element.className = "node-floating-toolbar collage-toolbar";
    element.appendChild(this._createAspectRatioPicker());
    element.appendChild(this._createTemplatePicker());
    element.appendChild(this._createToolbarDivider());
    element.appendChild(this._createEditButton());
    element.appendChild(this._createBackgroundColorPicker());
    element.appendChild(this._createRangeControl({
      field: "outerPadding",
      label: collageText("toolbar.outerPadding"),
      icon: ["M4 4h16v16H4z", "M8 8h8v8H8z"]
    }));
    element.appendChild(this._createRangeControl({
      field: "gap",
      label: collageText("toolbar.gap"),
      icon: ["M4 4h6v16H4z", "M14 4h6v16h-6z"]
    }));
    element.appendChild(this._createRangeControl({
      field: "cornerRadius",
      label: collageText("toolbar.cornerRadius"),
      icon: ["M7 4h10a3 3 0 0 1 3 3v10a3 3 0 0 1-3 3H7a3 3 0 0 1-3-3V7a3 3 0 0 1 3-3z"]
    }));
    element.appendChild(this._createCompositeButton());
    element.appendChild(this._createExportButton());
    element.appendChild(this._createCollapseButton());
    return element;
  }
  _createToolbarDivider() {
    const element = document.createElement("span");
    element.className = "collage-toolbar-divider";
    element.textContent = "|";
    element.setAttribute("aria-hidden", "true");
    return element;
  }
  _createEditButton() {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "ftb-btn icon-only act-edit collage-edit-btn";
    element.classList.toggle("active", this._isEditing);
    const _0xfbb3e4 = this._isEditing ? collageText("toolbar.exitEdit") : collageText("toolbar.edit");
    element.dataset.tooltip = _0xfbb3e4;
    element.setAttribute("aria-label", _0xfbb3e4);
    element.appendChild(createSvgIcon(["M12 20h9", "M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5z"]));
    element.addEventListener("pointerdown", event_3d0d13 => event_3d0d13.stopPropagation());
    element.addEventListener("dblclick", event_46af5a => event_46af5a.stopPropagation());
    element.addEventListener("click", event_49a3c9 => {
      event_49a3c9.stopPropagation();
      this._toggleEdit(!this._isEditing);
    });
    return element;
  }
  _createAspectRatioPicker() {
    const collageAspectRatioOption = getCollageAspectRatioOption(this._data.aspectRatio);
    const element = document.createElement("div");
    element.className = "collage-ratio-wrap";
    element.addEventListener("pointerdown", event_38bb0a => event_38bb0a.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn collage-ratio-trigger";
    element2.dataset.tooltip = collageText("ratio.tooltip");
    element2.setAttribute("aria-label", collageText("ratio.tooltip"));
    element2.appendChild(createSvgIcon(["M4 6h16v12H4z"]));
    const element3 = document.createElement("span");
    element3.textContent = collageAspectRatioOption?.label || collageText("ratio.fallback");
    element2.appendChild(element3);
    const element4 = document.createElement("div");
    element4.className = "collage-menu collage-ratio-menu";
    for (const _0x5027d4 of COLLAGE_ASPECT_RATIO_OPTIONS) {
      const element5 = document.createElement("button");
      element5.type = "button";
      element5.className = "collage-ratio-option";
      element5.dataset.collageRatio = _0x5027d4.label;
      element5.classList.toggle("is-active", _0x5027d4.label === collageAspectRatioOption?.label);
      element5.setAttribute("aria-label", collageText("ratio.optionAria", {
        label: _0x5027d4.label
      }));
      const element6 = document.createElement("span");
      element6.className = "collage-ratio-mark";
      element6.dataset.collageRatio = _0x5027d4.label;
      element5.appendChild(element6);
      const element7 = document.createElement("span");
      element7.textContent = _0x5027d4.label;
      element5.appendChild(element7);
      element5.addEventListener("click", event_4b44bf => {
        event_4b44bf.stopPropagation();
        const collageAspectRatioPatch = buildCollageAspectRatioPatch(this._data, _0x5027d4.value);
        AppStoreDefault.updateNodeData(this.id, collageAspectRatioPatch);
        commit();
      });
      element4.appendChild(element5);
    }
    element2.addEventListener("click", event_2ec386 => {
      event_2ec386.stopPropagation();
      this._toggleMenu(element4);
    });
    this._registerMenu(element4, element, "ratio");
    element.appendChild(element2);
    element.appendChild(element4);
    return element;
  }
  _createTemplatePicker() {
    const element = document.createElement("div");
    element.className = "collage-grid-wrap";
    element.addEventListener("pointerdown", event_4abefa => event_4abefa.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn collage-grid-trigger";
    element2.dataset.tooltip = collageText("templates.tooltip");
    element2.setAttribute("aria-label", collageText("templates.tooltip"));
    element2.appendChild(createSvgIcon(["M3 3h18v18H3z", "M3 11h18", "M11 3v18"]));
    const element3 = document.createElement("span");
    element3.textContent = collageText("templates.label");
    element2.appendChild(element3);
    const element4 = document.createElement("div");
    element4.className = "collage-menu collage-grid-menu";
    const element5 = document.createElement("div");
    element5.className = "collage-grid-count-list";
    const element6 = document.createElement("div");
    element6.className = "collage-template-panel";
    element4.appendChild(element5);
    element4.appendChild(element6);
    let slotCount = getCollageLayoutPreset(this._data.layoutPresetId).slotCount || 2;
    if (![2, 3, 4].includes(slotCount)) {
      slotCount = 2;
    }
    const _0x51560d = _0x3be7a4 => {
      slotCount = _0x3be7a4;
      element5.querySelectorAll(".collage-grid-count-btn").forEach(element_1d789f => element_1d789f.classList.toggle("is-active", Number(element_1d789f.dataset.slotCount) === _0x3be7a4));
      element6.replaceChildren();
      const _0x4fa40f = COLLAGE_TEMPLATE_GROUPS.find(_0x12eb99 => _0x12eb99.slotCount === _0x3be7a4);
      for (const _0x1419e3 of _0x4fa40f?.presets || []) {
        const element7 = document.createElement("button");
        element7.type = "button";
        element7.className = "collage-template-option";
        element7.dataset.collagePresetId = _0x1419e3.id;
        element7.classList.toggle("is-active", _0x1419e3.id === this._data.layoutPresetId);
        const collagePresetLabel = getCollagePresetLabel(_0x1419e3);
        element7.title = collagePresetLabel;
        element7.setAttribute("aria-label", collagePresetLabel);
        element7.appendChild(this._createTemplatePreview(_0x1419e3));
        element7.addEventListener("click", event_3a4259 => {
          event_3a4259.stopPropagation();
          const collageLayoutPatch = buildCollageLayoutPatch(this._data, _0x1419e3.id);
          AppStoreDefault.updateNodeData(this.id, collageLayoutPatch);
          commit();
        });
        element6.appendChild(element7);
      }
    };
    for (const _0x3e8417 of COLLAGE_TEMPLATE_GROUPS) {
      const element7 = document.createElement("button");
      element7.type = "button";
      element7.className = "collage-grid-count-btn";
      element7.dataset.slotCount = String(_0x3e8417.slotCount);
      element7.textContent = _0x3e8417.label;
      element7.setAttribute("aria-label", collageText("templates.countAria", {
        count: _0x3e8417.label
      }));
      element7.addEventListener("pointerenter", () => _0x51560d(_0x3e8417.slotCount));
      element7.addEventListener("focus", () => _0x51560d(_0x3e8417.slotCount));
      element7.addEventListener("click", event_436596 => {
        event_436596.stopPropagation();
        _0x51560d(_0x3e8417.slotCount);
      });
      element5.appendChild(element7);
    }
    _0x51560d(slotCount);
    element2.addEventListener("click", event_2ebe27 => {
      event_2ebe27.stopPropagation();
      this._toggleMenu(element4);
    });
    this._registerMenu(element4, element, "grid");
    element.appendChild(element2);
    element.appendChild(element4);
    return element;
  }
  _createTemplatePreview(node) {
    const element = document.createElement("span");
    element.className = "collage-template-preview";
    for (const _0x38ea9f of node.slots || []) {
      const element2 = document.createElement("span");
      element2.className = "collage-template-preview-slot";
      element2.style.left = _0x38ea9f.x / node.width * 100 + "%";
      element2.style.top = _0x38ea9f.y / node.height * 100 + "%";
      element2.style.width = _0x38ea9f.width / node.width * 100 + "%";
      element2.style.height = _0x38ea9f.height / node.height * 100 + "%";
      element.appendChild(element2);
    }
    return element;
  }
  _createBackgroundColorPicker() {
    const collageBackgroundOption = getCollageBackgroundOption(this._data.backgroundColor);
    const element = document.createElement("div");
    element.className = "collage-bg-wrap";
    element.addEventListener("pointerdown", event_5b2669 => event_5b2669.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn icon-only collage-bg-btn";
    element2.dataset.tooltip = collageText("background.tooltip");
    element2.setAttribute("aria-label", collageText("background.tooltip"));
    const element3 = document.createElement("span");
    element3.className = "collage-bg-dot";
    element3.dataset.collageBackground = collageBackgroundOption.id;
    element2.appendChild(element3);
    const element4 = document.createElement("div");
    element4.className = "collage-menu collage-bg-menu";
    element2.addEventListener("click", event_b8e5d3 => {
      event_b8e5d3.stopPropagation();
      this._toggleMenu(element4);
    });
    for (const _0x2531ec of COLLAGE_BACKGROUND_OPTIONS) {
      const element5 = document.createElement("button");
      element5.type = "button";
      element5.className = "collage-bg-option";
      element5.dataset.collageBackground = _0x2531ec.id;
      element5.dataset.collageBackgroundValue = _0x2531ec.value;
      element5.classList.toggle("is-active", _0x2531ec.id === collageBackgroundOption.id);
      const collageBackgroundLabel = getCollageBackgroundLabel(_0x2531ec);
      element5.title = collageBackgroundLabel;
      element5.setAttribute("aria-label", collageText("background.optionAria", {
        label: collageBackgroundLabel
      }));
      element5.addEventListener("click", event_5ef252 => {
        event_5ef252.stopPropagation();
        this._setBackgroundColor(_0x2531ec.value);
      });
      element4.appendChild(element5);
    }
    this._registerMenu(element4, element, "background");
    element.appendChild(element2);
    element.appendChild(element4);
    return element;
  }
  _createRangeControl({
    field: _0xff62f,
    label: _0x30bcb9,
    icon: _0x37d7f3
  }) {
    const collageLayoutStyle = getCollageLayoutStyle(this._data);
    const element = document.createElement("div");
    element.className = "collage-range-wrap";
    element.dataset.collageRangeField = _0xff62f;
    element.addEventListener("pointerdown", event_26ade3 => event_26ade3.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn icon-only collage-range-btn";
    element2.dataset.tooltip = _0x30bcb9;
    element2.setAttribute("aria-label", _0x30bcb9);
    element2.appendChild(createSvgIcon(_0x37d7f3));
    const element3 = document.createElement("div");
    element3.className = "collage-menu collage-range-menu";
    const element4 = document.createElement("span");
    element4.className = "collage-range-value";
    element4.textContent = String(collageLayoutStyle[_0xff62f]);
    const element5 = document.createElement("input");
    element5.type = "range";
    element5.min = "0";
    element5.max = "100";
    element5.step = "1";
    element5.value = String(collageLayoutStyle[_0xff62f]);
    element5.setAttribute("aria-label", _0x30bcb9);
    element5.addEventListener("input", () => {
      const collageStyleValue = normalizeCollageStyleValue(element5.value, collageLayoutStyle[_0xff62f]);
      element4.textContent = String(collageStyleValue);
      this._data = {
        ...this._data,
        [_0xff62f]: collageStyleValue
      };
      this._syncPreviewLayoutStyle({
        updateSignature: false
      });
    });
    element5.addEventListener("change", () => {
      const collageStyleValue = normalizeCollageStyleValue(element5.value, collageLayoutStyle[_0xff62f]);
      this._data = {
        ...this._data,
        [_0xff62f]: collageStyleValue
      };
      this._syncPreviewLayoutStyle();
      AppStoreDefault.updateNodeData(this.id, {
        [_0xff62f]: collageStyleValue
      });
      commit();
    });
    element3.appendChild(element4);
    element3.appendChild(element5);
    element2.addEventListener("click", event_190746 => {
      event_190746.stopPropagation();
      this._toggleMenu(element3);
    });
    this._registerMenu(element3, element, "range:" + _0xff62f);
    element.appendChild(element2);
    element.appendChild(element3);
    return element;
  }
  _createCompositeButton() {
    const element = document.createElement("div");
    element.className = "collage-compose-wrap";
    element.addEventListener("pointerdown", event_27135b => event_27135b.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn icon-only act-compose collage-compose-btn";
    const _isExporting = this._isExporting || this._isCompositing;
    const _0x24b9b9 = this._isCompositing ? collageText("toolbar.composeBusy") : collageText("toolbar.compose");
    element2.dataset.tooltip = _0x24b9b9;
    element2.setAttribute("aria-label", _0x24b9b9);
    element2.disabled = _isExporting;
    element2.appendChild(createSvgIcon(["M12 3v18", "M21 12H3"]));
    const element3 = document.createElement("div");
    element3.className = "collage-menu collage-export-menu";
    for (const _0x23d249 of COLLAGE_EXPORT_RESOLUTIONS) {
      const element4 = document.createElement("button");
      element4.type = "button";
      element4.className = "collage-export-option";
      element4.textContent = _0x23d249.label;
      element4.setAttribute("aria-label", collageText("compose.optionAria", {
        label: _0x23d249.label
      }));
      element4.addEventListener("click", event_e657e6 => {
        event_e657e6.stopPropagation();
        this._composeCollage(_0x23d249.longSide, element2);
      });
      element3.appendChild(element4);
    }
    element2.addEventListener("click", event_289763 => {
      event_289763.stopPropagation();
      this._toggleMenu(element3);
    });
    this._registerMenu(element3, element, "compose");
    element.appendChild(element2);
    element.appendChild(element3);
    return element;
  }
  _createExportButton() {
    const element = document.createElement("div");
    element.className = "collage-export-wrap";
    element.addEventListener("pointerdown", event_528501 => event_528501.stopPropagation());
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "ftb-btn icon-only collage-export-btn";
    const _0xaad6d5 = this._isExporting ? collageText("toolbar.exportBusy") : collageText("toolbar.export");
    element2.dataset.tooltip = _0xaad6d5;
    element2.setAttribute("aria-label", _0xaad6d5);
    element2.disabled = this._isExporting || this._isCompositing;
    element2.appendChild(createSvgIcon(["M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4", "M7 10l5 5 5-5", "M12 15V3"]));
    const element3 = document.createElement("div");
    element3.className = "collage-menu collage-export-menu";
    for (const _0x2892c7 of COLLAGE_EXPORT_RESOLUTIONS) {
      const element4 = document.createElement("button");
      element4.type = "button";
      element4.className = "collage-export-option";
      element4.textContent = _0x2892c7.label;
      element4.setAttribute("aria-label", collageText("export.optionAria", {
        label: _0x2892c7.label
      }));
      element4.addEventListener("click", event_2a5edc => {
        event_2a5edc.stopPropagation();
        this._exportCollage(_0x2892c7.longSide);
      });
      element3.appendChild(element4);
    }
    element2.addEventListener("click", event_a76f04 => {
      event_a76f04.stopPropagation();
      this._toggleMenu(element3);
    });
    this._registerMenu(element3, element, "export");
    element.appendChild(element2);
    element.appendChild(element3);
    return element;
  }
  _getCollapseIconPath() {
    if (this._isCollapsed) {
      return "M6 9l6 6 6-6";
    } else {
      return "M18 15l-6-6-6 6";
    }
  }
  _createCollapseButton() {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "ftb-btn icon-only collage-collapse-btn";
    const _0x23373c = this._isCollapsed ? collageText("toolbar.expand") : collageText("toolbar.collapse");
    element.dataset.tooltip = _0x23373c;
    element.setAttribute("aria-label", _0x23373c);
    element.appendChild(createSvgIcon([this._getCollapseIconPath()]));
    element.addEventListener("pointerdown", event_33059f => event_33059f.stopPropagation());
    element.addEventListener("dblclick", event_2e5a62 => event_2e5a62.stopPropagation());
    element.addEventListener("click", event_36d4b6 => {
      event_36d4b6.stopPropagation();
      event_36d4b6.currentTarget?.blur?.();
      this._toggleCollapse(!this._isCollapsed);
    });
    return element;
  }
  _registerMenu(element_123e6d, _0x144907, _0x4d181c) {
    element_123e6d.dataset.collageMenuKey = _0x4d181c;
    if (this._openMenuKey === _0x4d181c) {
      element_123e6d.classList.add("show");
    }
    this._addOutsideMenuListener(element_123e6d, _0x144907);
  }
  _addOutsideMenuListener(element_4747f4, _0x185b5c) {
    const _0xa51d80 = _0x5bbfeb => {
      if (element_4747f4.contains(_0x5bbfeb.target) || _0x185b5c.contains(_0x5bbfeb.target)) {
        return;
      }
      if (!element_4747f4.classList.contains("show")) {
        return;
      }
      element_4747f4.classList.remove("show");
      if (this._openMenuKey === element_4747f4.dataset.collageMenuKey) {
        this._openMenuKey = "";
      }
    };
    window.addEventListener("pointerdown", _0xa51d80);
    this._menuOutsideListeners.push(_0xa51d80);
  }
  _removeMenuOutsideListeners() {
    for (const _0x43bebd of this._menuOutsideListeners) {
      window.removeEventListener("pointerdown", _0x43bebd);
    }
    this._menuOutsideListeners = [];
  }
  _closeMenus({
    clearKey = true
  } = {}) {
    this.el.querySelectorAll(".collage-menu.show").forEach(element_1a0107 => element_1a0107.classList.remove("show"));
    if (clearKey) {
      this._openMenuKey = "";
    }
  }
  _toggleMenu(element_258da8) {
    const _0x320949 = element_258da8.classList.contains("show");
    this._closeMenus({
      clearKey: false
    });
    if (_0x320949) {
      this._openMenuKey = "";
      return;
    }
    this._openMenuKey = element_258da8.dataset.collageMenuKey || "";
    element_258da8.classList.add("show");
  }
  _syncBoardBackground() {
    const collageBackgroundOption = getCollageBackgroundOption(this._data.backgroundColor);
    if (this._boardEl) {
      this._boardEl.dataset.collageBackground = collageBackgroundOption.id;
    }
  }
  _syncRootState() {
    this.el.classList.toggle("is-editing-mode", this._isEditing);
    this.el.classList.toggle("is-collapsed", this._isCollapsed);
  }
  _syncToolbarState() {
    const _toolbarEl = this._toolbarEl || this.el.querySelector(".collage-toolbar");
    if (!_toolbarEl) {
      return;
    }
    const element_2be5b9 = _toolbarEl.querySelector(".collage-edit-btn");
    if (element_2be5b9) {
      element_2be5b9.classList.toggle("active", this._isEditing);
      const _0x492be1 = this._isEditing ? collageText("toolbar.exitEdit") : collageText("toolbar.edit");
      element_2be5b9.dataset.tooltip = _0x492be1;
      element_2be5b9.setAttribute("aria-label", _0x492be1);
    }
    const collageAspectRatioOption = getCollageAspectRatioOption(this._data.aspectRatio);
    const _0x5b8893 = _toolbarEl.querySelector(".collage-ratio-trigger span");
    if (_0x5b8893) {
      _0x5b8893.textContent = collageAspectRatioOption?.label || collageText("ratio.fallback");
    }
    _toolbarEl.querySelectorAll(".collage-ratio-option").forEach(element_1cc2f9 => {
      element_1cc2f9.classList.toggle("is-active", element_1cc2f9.dataset.collageRatio === collageAspectRatioOption?.label);
    });
    _toolbarEl.querySelectorAll(".collage-template-option").forEach(element_4789c6 => {
      element_4789c6.classList.toggle("is-active", element_4789c6.dataset.collagePresetId === this._data.layoutPresetId);
    });
    const collageBackgroundOption = getCollageBackgroundOption(this._data.backgroundColor);
    const _0x464770 = _toolbarEl.querySelector(".collage-bg-dot");
    if (_0x464770) {
      _0x464770.dataset.collageBackground = collageBackgroundOption.id;
    }
    _toolbarEl.querySelectorAll(".collage-bg-option").forEach(element_32a288 => {
      element_32a288.classList.toggle("is-active", element_32a288.dataset.collageBackground === collageBackgroundOption.id);
    });
    const collageLayoutStyle = getCollageLayoutStyle(this._data);
    _toolbarEl.querySelectorAll(".collage-range-wrap").forEach(element_1adb0f => {
      const collageRangeField = element_1adb0f.dataset.collageRangeField;
      if (!collageRangeField || !(collageRangeField in collageLayoutStyle)) {
        return;
      }
      const _0x63933a = collageLayoutStyle[collageRangeField];
      const _0x5d44e1 = element_1adb0f.querySelector(".collage-range-value");
      const _0x38fdee = element_1adb0f.querySelector("input[type=\"range\"]");
      if (_0x5d44e1) {
        _0x5d44e1.textContent = String(_0x63933a);
      }
      if (_0x38fdee && _0x38fdee.value !== String(_0x63933a)) {
        _0x38fdee.value = String(_0x63933a);
      }
    });
    const element_5e58d7 = _toolbarEl.querySelector(".collage-compose-btn");
    if (element_5e58d7) {
      element_5e58d7.disabled = this._isExporting || this._isCompositing;
      const _0x45461c = this._isCompositing ? collageText("toolbar.composeBusy") : collageText("toolbar.compose");
      element_5e58d7.dataset.tooltip = _0x45461c;
      element_5e58d7.setAttribute("aria-label", _0x45461c);
    }
    const element_4a3609 = _toolbarEl.querySelector(".collage-export-btn");
    if (element_4a3609) {
      element_4a3609.disabled = this._isExporting || this._isCompositing;
      const _0x40b8f5 = this._isExporting ? collageText("toolbar.exportBusy") : collageText("toolbar.export");
      element_4a3609.dataset.tooltip = _0x40b8f5;
      element_4a3609.setAttribute("aria-label", _0x40b8f5);
    }
    const element_4fd091 = _toolbarEl.querySelector(".collage-collapse-btn");
    if (element_4fd091) {
      const _0x507360 = this._isCollapsed ? collageText("toolbar.expand") : collageText("toolbar.collapse");
      element_4fd091.dataset.tooltip = _0x507360;
      element_4fd091.setAttribute("aria-label", _0x507360);
      const _0x212e14 = element_4fd091.querySelector("svg path");
      _0x212e14?.setAttribute("d", this._getCollapseIconPath());
    }
  }
  _syncDividerLayer() {
    const element_420cb0 = this._boardEl?.querySelector?.(".collage-preview-layer");
    if (!element_420cb0) {
      return;
    }
    element_420cb0.querySelectorAll(".collage-divider-layer").forEach(_0x371bf6 => _0x371bf6.remove());
    if (!this._isEditing) {
      return;
    }
    element_420cb0.appendChild(this._createDividerLayer(toPositiveNumber(this._data.width, 1), toPositiveNumber(this._data.height, 1)));
  }
  _syncDividerGeometry() {
    const element_3915c8 = this._boardEl?.querySelector?.(".collage-preview-layer");
    if (!element_3915c8) {
      return;
    }
    if (!this._isEditing) {
      element_3915c8.querySelectorAll(".collage-divider-layer").forEach(_0x38bb56 => _0x38bb56.remove());
      return;
    }
    const element_6974de = element_3915c8.querySelector(".collage-divider-layer");
    if (!element_6974de) {
      this._syncDividerLayer();
      return;
    }
    const collageEditableDividers = resolveCollageEditableDividers(this._data);
    const _0x5ee114 = Array.from(element_6974de.querySelectorAll(".collage-divider-handle"));
    if (collageEditableDividers.length !== _0x5ee114.length) {
      this._syncDividerLayer();
      return;
    }
    const _0x38ba96 = toPositiveNumber(this._data.width, 1);
    const _0x358701 = toPositiveNumber(this._data.height, 1);
    collageEditableDividers.forEach((_0x1da455, _0x41a470) => {
      this._applyDividerHandleGeometry(_0x5ee114[_0x41a470], _0x1da455, _0x38ba96, _0x358701);
    });
  }
  _syncEditingState() {
    this._syncRootState();
    this.el.querySelectorAll(".collage-item").forEach(element_210688 => element_210688.classList.toggle("is-editable", this._isEditing));
    this._syncDividerLayer();
    this._syncToolbarState();
  }
  _setComposeButtonBusy(element_52ef35) {
    if (!element_52ef35) {
      return null;
    }
    const _0x1018bc = Array.from(element_52ef35.childNodes).map(_0x26f51c => _0x26f51c.cloneNode(true));
    const tooltip = element_52ef35.dataset.tooltip;
    const attribute = element_52ef35.getAttribute("aria-label");
    element_52ef35.replaceChildren();
    element_52ef35.dataset.tooltip = collageText("toolbar.composeBusyEllipsis");
    element_52ef35.setAttribute("aria-label", collageText("toolbar.composeBusy"));
    element_52ef35.disabled = true;
    const svgIcon = createSvgIcon(["M21 12a9 9 0 1 1-6.219-8.56"]);
    svgIcon.classList.add("v2-spinning");
    svgIcon.setAttribute("width", "14");
    svgIcon.setAttribute("height", "14");
    element_52ef35.appendChild(svgIcon);
    return () => {
      element_52ef35.replaceChildren(..._0x1018bc.map(_0x119e90 => _0x119e90.cloneNode(true)));
      element_52ef35.dataset.tooltip = tooltip || collageText("toolbar.compose");
      element_52ef35.setAttribute("aria-label", attribute || collageText("toolbar.compose"));
      element_52ef35.disabled = false;
    };
  }
  _toggleEdit(_0x2f4958) {
    const _0x25d7d7 = !!_0x2f4958;
    if (_0x25d7d7 && this._isCollapsed) {
      this._toggleCollapse(false);
      return;
    }
    this._isEditing = _0x25d7d7;
    this._data = {
      ...this._data,
      isEditing: _0x25d7d7
    };
    this._syncEditingState();
    AppStoreDefault.updateNodeData(this.id, {
      isEditing: _0x25d7d7
    });
  }
  _toggleCollapse(_0x57fea8) {
    const collageCollapsePatch = buildCollageCollapsePatch(this._data, _0x57fea8);
    this._data = {
      ...this._data,
      ...collageCollapsePatch
    };
    this._isCollapsed = !!collageCollapsePatch.isCollapsed;
    this._isEditing = !!this._data.isEditing;
    this._syncRootState();
    this._syncToolbarState();
    AppStoreDefault.updateNodeData(this.id, collageCollapsePatch);
  }
  _setBackgroundColor(_0x12725b) {
    const collageBackgroundColor = normalizeCollageBackgroundColor(_0x12725b);
    this._data = {
      ...this._data,
      backgroundColor: collageBackgroundColor
    };
    this._syncBoardBackground();
    this._syncToolbarState();
    AppStoreDefault.updateNodeData(this.id, {
      backgroundColor: collageBackgroundColor
    });
    commit();
  }
  _refreshPreviewLayer() {
    if (!this._boardEl) {
      return;
    }
    this._highlightedSlotIndex = -1;
    this._boardEl.querySelectorAll(".collage-preview-layer").forEach(_0x4ea8c6 => _0x4ea8c6.remove());
    this._boardEl.appendChild(this._createPreviewLayer());
    this._previewSignature = this._getPreviewSignature();
    this._syncEditingState();
  }
  _applyTileFrame(_0x211c1c, node, _0x1f1933, _0x3b89ad, _0x4db61b) {
    if (!_0x211c1c || !node) {
      return;
    }
    _0x211c1c.style.left = node.x / _0x1f1933 * 100 + "%";
    _0x211c1c.style.top = node.y / _0x3b89ad * 100 + "%";
    _0x211c1c.style.width = node.width / _0x1f1933 * 100 + "%";
    _0x211c1c.style.height = node.height / _0x3b89ad * 100 + "%";
    _0x211c1c.style.borderRadius = _0x4db61b + "px";
  }
  _syncTileContent(element_32875c, _0x441528, _0x5a7126, _0x2a1e26, _0x425e9a) {
    if (!element_32875c) {
      return;
    }
    element_32875c.dataset.collageSlotIndex = String(_0x5a7126);
    element_32875c.classList.toggle("is-empty", _0x2a1e26);
    element_32875c.classList.toggle("is-editable", this._isEditing);
    const collageItemPreviewUrl = resolveCollageItemPreviewUrl(_0x441528);
    if (collageItemPreviewUrl && !_0x2a1e26) {
      let _0x2fb291 = element_32875c.querySelector(".collage-item-img");
      if (!_0x2fb291) {
        element_32875c.replaceChildren();
        _0x2fb291 = document.createElement("img");
        _0x2fb291.className = "collage-item-img";
        _0x2fb291.decoding = "async";
        _0x2fb291.loading = "eager";
        element_32875c.appendChild(_0x2fb291);
      } else {
        element_32875c.querySelectorAll(".collage-slot-empty").forEach(_0x1c47c1 => _0x1c47c1.remove());
      }
      _0x2fb291.alt = _0x441528.label || collageText("preview.imageAlt");
      if (_0x2fb291.dataset.collagePreviewUrl !== collageItemPreviewUrl) {
        _0x2fb291.dataset.collagePreviewUrl = collageItemPreviewUrl;
        _0x2fb291.src = collageItemPreviewUrl;
      }
      this._applyImagePlacement(_0x2fb291, _0x441528);
      _0x2fb291.style.borderRadius = _0x425e9a + "px";
      return;
    }
    const _0x417b4f = !!element_32875c.querySelector(".collage-slot-empty");
    if (!_0x417b4f || element_32875c.querySelector(".collage-item-img")) {
      const element = document.createElement("div");
      element.className = "collage-slot-empty";
      element_32875c.replaceChildren(element);
    }
  }
  _createPreviewTile({
    item: _0x58b171,
    index: _0x577cf8,
    frame: _0x2eac85,
    isEmpty: _0x513a83,
    nodeWidth: _0x54398a,
    nodeHeight: _0x1c247f,
    cornerRadius: _0x3a6e21
  }) {
    const element = document.createElement("div");
    element.className = "collage-item";
    this._applyTileFrame(element, _0x2eac85, _0x54398a, _0x1c247f, _0x3a6e21);
    element.addEventListener("pointerdown", _0x193936 => this._beginImageDrag(_0x193936, _0x577cf8));
    element.addEventListener("wheel", _0x26463b => this._handleItemWheel(_0x26463b, _0x577cf8), {
      passive: false
    });
    this._syncTileContent(element, _0x58b171, _0x577cf8, _0x513a83, _0x3a6e21);
    return element;
  }
  _syncPreviewLayer({
    updateSignature = true
  } = {}) {
    const element_4cda9c = this._boardEl?.querySelector?.(".collage-preview-layer");
    if (!element_4cda9c) {
      this._refreshPreviewLayer();
      return;
    }
    const collageItemFrames = resolveCollageItemFrames(this._data);
    if (collageItemFrames.length === 0) {
      this._refreshPreviewLayer();
      return;
    }
    const _0x3ad246 = toPositiveNumber(this._data.width, 1);
    const _0x3fc813 = toPositiveNumber(this._data.height, 1);
    const {
      cornerRadius: cornerRadius
    } = getCollageLayoutStyle(this._data);
    const map = new Map(Array.from(element_4cda9c.querySelectorAll(".collage-item")).map(_0x325e76 => [Number(_0x325e76.dataset.collageSlotIndex), _0x325e76]));
    const set = new Set();
    element_4cda9c.querySelectorAll(".collage-empty, .collage-divider-layer, .collage-collapsed-badge").forEach(_0x1d3b38 => _0x1d3b38.remove());
    for (const {
      item: item,
      index: index,
      frame: frame,
      isEmpty: isEmpty
    } of collageItemFrames) {
      set.add(index);
      let _0x2c726a = map.get(index);
      if (!_0x2c726a) {
        _0x2c726a = this._createPreviewTile({
          item: item,
          index: index,
          frame: frame,
          isEmpty: isEmpty,
          nodeWidth: _0x3ad246,
          nodeHeight: _0x3fc813,
          cornerRadius: cornerRadius
        });
      } else {
        this._applyTileFrame(_0x2c726a, frame, _0x3ad246, _0x3fc813, cornerRadius);
        this._syncTileContent(_0x2c726a, item, index, isEmpty, cornerRadius);
      }
      element_4cda9c.appendChild(_0x2c726a);
    }
    for (const [_0x265b0a, _0x1a317c] of map) {
      if (!set.has(_0x265b0a)) {
        _0x1a317c.remove();
      }
    }
    if (this._isEditing) {
      element_4cda9c.appendChild(this._createDividerLayer(_0x3ad246, _0x3fc813));
    }
    this._appendCollapsedBadge(element_4cda9c);
    if (this._highlightedSlotIndex >= 0) {
      this._getTileByIndex(this._highlightedSlotIndex)?.classList.add("is-drop-highlight");
    }
    if (updateSignature) {
      this._previewSignature = this._getPreviewSignature();
    }
    this._syncRootState();
    this._syncToolbarState();
  }
  _syncPreviewLayoutStyle({
    updateSignature = true
  } = {}) {
    const element_2fca75 = this._boardEl?.querySelector?.(".collage-preview-layer");
    if (!element_2fca75) {
      this._refreshPreviewLayer();
      return;
    }
    const collageItemFrames = resolveCollageItemFrames(this._data);
    const _0x4e539b = Array.from(element_2fca75.querySelectorAll(".collage-item"));
    if (collageItemFrames.length !== _0x4e539b.length) {
      this._refreshPreviewLayer();
      return;
    }
    const _0x5b12db = toPositiveNumber(this._data.width, 1);
    const _0x3531cc = toPositiveNumber(this._data.height, 1);
    const {
      cornerRadius: cornerRadius
    } = getCollageLayoutStyle(this._data);
    const map = new Map(collageItemFrames.map(_0x48b7cc => [Number(_0x48b7cc.index), _0x48b7cc.frame]));
    for (const element_5edd78 of _0x4e539b) {
      const _0x102b8e = Number(element_5edd78.dataset.collageSlotIndex);
      const _0x20ec3d = map.get(_0x102b8e);
      if (!_0x20ec3d) {
        this._refreshPreviewLayer();
        return;
      }
      this._applyTileFrame(element_5edd78, _0x20ec3d, _0x5b12db, _0x3531cc, cornerRadius);
      const _0x480641 = element_5edd78.querySelector(".collage-item-img");
      if (_0x480641) {
        _0x480641.style.borderRadius = cornerRadius + "px";
      }
    }
    this._syncDividerGeometry();
    if (updateSignature) {
      this._previewSignature = this._getPreviewSignature();
    }
  }
  _createPreviewLayer() {
    const element = document.createElement("div");
    element.className = "collage-preview-layer";
    const collageItemFrames = resolveCollageItemFrames(this._data);
    if (collageItemFrames.length === 0) {
      const element2 = document.createElement("div");
      element2.className = "collage-empty";
      element2.textContent = collageText("preview.empty");
      element.appendChild(element2);
      this._appendCollapsedBadge(element);
      return element;
    }
    const _0x3a7aa0 = toPositiveNumber(this._data.width, 1);
    const _0x2c9403 = toPositiveNumber(this._data.height, 1);
    const {
      cornerRadius: cornerRadius
    } = getCollageLayoutStyle(this._data);
    for (const {
      item: item,
      index: index,
      frame: frame,
      isEmpty: isEmpty
    } of collageItemFrames) {
      const _0x37e9b2 = this._createPreviewTile({
        item: item,
        index: index,
        frame: frame,
        isEmpty: isEmpty,
        nodeWidth: _0x3a7aa0,
        nodeHeight: _0x2c9403,
        cornerRadius: cornerRadius
      });
      element.appendChild(_0x37e9b2);
    }
    if (this._isEditing) {
      element.appendChild(this._createDividerLayer(_0x3a7aa0, _0x2c9403));
    }
    this._appendCollapsedBadge(element);
    return element;
  }
  _appendCollapsedBadge(element_4865b2) {
    if (!this._isCollapsed || !element_4865b2) {
      return;
    }
    element_4865b2.appendChild(this._createCollapsedBadge());
  }
  _createCollapsedBadge() {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "collage-collapsed-badge";
    element.dataset.tooltip = collageText("toolbar.expand");
    element.setAttribute("aria-label", collageText("preview.expandAria"));
    element.appendChild(createSvgIcon(["M3 3h7v7H3z", "M14 3h7v7h-7z", "M14 14h7v7h-7z", "M3 14h7v7H3z"]));
    const element2 = document.createElement("span");
    const _0x196d3d = Array.isArray(this._data.items) ? this._data.items.length : 0;
    element2.textContent = String(_0x196d3d);
    element.appendChild(element2);
    element.addEventListener("pointerdown", event_50266c => event_50266c.stopPropagation());
    element.addEventListener("dblclick", event_57c18f => event_57c18f.stopPropagation());
    element.addEventListener("click", event_c343cb => {
      event_c343cb.stopPropagation();
      this._toggleCollapse(false);
    });
    return element;
  }
  _applyImagePlacement(_0x186a03, _0x16ee65) {
    if (!_0x186a03) {
      return;
    }
    const _0x3e1466 = clamp01(_0x16ee65?.focusX);
    const _0x3a92a8 = clamp01(_0x16ee65?.focusY);
    const collageImageScale = normalizeCollageImageScale(_0x16ee65?.imageScale);
    _0x186a03.style.objectPosition = _0x3e1466 * 100 + "% " + _0x3a92a8 * 100 + "%";
    _0x186a03.style.transform = "scale(" + collageImageScale + ")";
    _0x186a03.style.transformOrigin = _0x3e1466 * 100 + "% " + _0x3a92a8 * 100 + "%";
  }
  _createDividerLayer(_0x32a5cc, _0x300aaa) {
    const element = document.createElement("div");
    element.className = "collage-divider-layer";
    for (const _0x1f2322 of resolveCollageEditableDividers(this._data)) {
      const element2 = document.createElement("button");
      element2.type = "button";
      element2.className = "collage-divider-handle " + (_0x1f2322.axis === "x" ? "is-vertical" : "is-horizontal");
      element2.setAttribute("aria-label", collageText("preview.dividerAria"));
      element2.addEventListener("pointerdown", _0x381415 => this._beginDividerDrag(_0x381415, _0x1f2322));
      this._applyDividerHandleGeometry(element2, _0x1f2322, _0x32a5cc, _0x300aaa);
      element.appendChild(element2);
    }
    return element;
  }
  _applyDividerHandleGeometry(_0x3f638f, _0x4d69a9, _0x3ac951 = toPositiveNumber(this._data.width, 1), _0x327bf8 = toPositiveNumber(this._data.height, 1)) {
    if (!_0x3f638f || !_0x4d69a9) {
      return;
    }
    const {
      outerPadding: outerPadding
    } = getCollageLayoutStyle(this._data);
    const _0x2b0a36 = Math.min(outerPadding, Math.max(0, _0x3ac951 * 0.45), Math.max(0, _0x327bf8 * 0.45));
    const _0xb2cd5b = Math.max(1, _0x3ac951 - _0x2b0a36 * 2);
    const _0x336a99 = Math.max(1, _0x327bf8 - _0x2b0a36 * 2);
    const _0x3d6909 = _0xb2cd5b / _0x3ac951;
    const _0x371d39 = _0x336a99 / _0x327bf8;
    if (_0x4d69a9.axis === "x") {
      const _0x36cabc = _0x2b0a36 + (Number(_0x4d69a9.position) || 0) * _0x3d6909;
      const _0x61ca4f = _0x2b0a36 + (Number(_0x4d69a9.spanStart) || 0) * _0x371d39;
      const _0x570bf9 = _0x2b0a36 + (Number(_0x4d69a9.spanEnd) || 0) * _0x371d39;
      _0x3f638f.style.left = "calc(" + _0x36cabc / _0x3ac951 * 100 + "% - var(--collage-divider-hit-offset))";
      _0x3f638f.style.top = _0x61ca4f / _0x327bf8 * 100 + "%";
      _0x3f638f.style.width = "var(--collage-divider-hit-size)";
      _0x3f638f.style.height = Math.max(1, _0x570bf9 - _0x61ca4f) / _0x327bf8 * 100 + "%";
    } else {
      const _0x839543 = _0x2b0a36 + (Number(_0x4d69a9.position) || 0) * _0x371d39;
      const _0x1bca86 = _0x2b0a36 + (Number(_0x4d69a9.spanStart) || 0) * _0x3d6909;
      const _0x5e7be5 = _0x2b0a36 + (Number(_0x4d69a9.spanEnd) || 0) * _0x3d6909;
      _0x3f638f.style.left = _0x1bca86 / _0x3ac951 * 100 + "%";
      _0x3f638f.style.top = "calc(" + _0x839543 / _0x327bf8 * 100 + "% - var(--collage-divider-hit-offset))";
      _0x3f638f.style.width = Math.max(1, _0x5e7be5 - _0x1bca86) / _0x3ac951 * 100 + "%";
      _0x3f638f.style.height = "var(--collage-divider-hit-size)";
    }
  }
  _getItemsCopy() {
    return (Array.isArray(this._data.items) ? this._data.items : []).map(_0x3f1cbd => ({
      ..._0x3f1cbd
    }));
  }
  _setItemAt(_0x1ce81a, _0x1acc77) {
    const _0x18caf2 = this._getItemsCopy();
    if (_0x1ce81a < 0 || _0x1ce81a >= _0x18caf2.length) {
      return null;
    }
    _0x18caf2[_0x1ce81a] = _0x1acc77;
    this._data = {
      ...this._data,
      items: _0x18caf2
    };
    return _0x18caf2;
  }
  _commitItems({
    commitHistory = true
  } = {}) {
    if (this._itemsCommitTimer) {
      clearTimeout(this._itemsCommitTimer);
      this._itemsCommitTimer = null;
    }
    const _0x40e11e = this._getItemsCopy();
    this._previewSignature = this._getPreviewSignature();
    AppStoreDefault.updateNodeData(this.id, {
      items: _0x40e11e
    });
    if (commitHistory) {
      commit();
    }
  }
  _scheduleItemsCommit() {
    if (this._itemsCommitTimer) {
      clearTimeout(this._itemsCommitTimer);
    }
    this._itemsCommitTimer = setTimeout(() => {
      this._itemsCommitTimer = null;
      this._commitItems();
    }, 160);
  }
  _getTileByIndex(_0x5aebeb) {
    return this.el.querySelector(".collage-item[data-collage-slot-index=\"" + _0x5aebeb + "\"]");
  }
  _applyTileGeometry(_0x124794, _0x1f19d7 = null) {
    const _0x15028b = this._getTileByIndex(_0x124794);
    if (!_0x15028b) {
      return;
    }
    const _0x3c62b7 = Array.isArray(_0x1f19d7) ? _0x1f19d7 : resolveCollageItemFrames(this._data);
    const _0x3d6962 = _0x3c62b7.find(_0x3b9b4f => _0x3b9b4f.index === _0x124794);
    if (!_0x3d6962) {
      return;
    }
    const _0x1f4159 = toPositiveNumber(this._data.width, 1);
    const _0x1cc040 = toPositiveNumber(this._data.height, 1);
    const {
      frame: frame
    } = _0x3d6962;
    _0x15028b.style.left = frame.x / _0x1f4159 * 100 + "%";
    _0x15028b.style.top = frame.y / _0x1cc040 * 100 + "%";
    _0x15028b.style.width = frame.width / _0x1f4159 * 100 + "%";
    _0x15028b.style.height = frame.height / _0x1cc040 * 100 + "%";
  }
  _applyTileImagePlacement(_0x31e03e) {
    const _0x5059fd = this._getTileByIndex(_0x31e03e);
    const _0x2fef71 = _0x5059fd?.querySelector?.(".collage-item-img");
    const _0x40fe59 = (this._data.items || [])[_0x31e03e];
    this._applyImagePlacement(_0x2fef71, _0x40fe59);
  }
  _collectSlotHitRects({
    excludeIndex = -1
  } = {}) {
    const _0x4ee68d = Array.from(this.el.querySelectorAll(".collage-item"));
    return _0x4ee68d.map(element_2bbbbb => {
      const _0x261e96 = Number(element_2bbbbb.dataset.collageSlotIndex);
      if (!Number.isInteger(_0x261e96) || _0x261e96 === excludeIndex) {
        return null;
      }
      const _0x1263a7 = element_2bbbbb.getBoundingClientRect?.();
      if (!_0x1263a7) {
        return null;
      }
      return {
        slotIndex: _0x261e96,
        left: _0x1263a7.left,
        top: _0x1263a7.top,
        right: _0x1263a7.right,
        bottom: _0x1263a7.bottom
      };
    }).filter(Boolean);
  }
  _getSlotIndexAtClientPoint(_0x4afe41, _0x3d6b70, {
    excludeIndex = -1,
    slotHitRects = null
  } = {}) {
    if (!Number.isFinite(_0x4afe41) || !Number.isFinite(_0x3d6b70)) {
      return -1;
    }
    const _0x5895b4 = Array.isArray(slotHitRects) ? slotHitRects : this._collectSlotHitRects({
      excludeIndex: excludeIndex
    });
    for (let _0x92bdcc = _0x5895b4.length - 1; _0x92bdcc >= 0; _0x92bdcc -= 1) {
      const _0x2e7d46 = _0x5895b4[_0x92bdcc];
      if (!_0x2e7d46 || _0x2e7d46.slotIndex === excludeIndex) {
        continue;
      }
      if (_0x4afe41 >= _0x2e7d46.left && _0x4afe41 <= _0x2e7d46.right && _0x3d6b70 >= _0x2e7d46.top && _0x3d6b70 <= _0x2e7d46.bottom) {
        return _0x2e7d46.slotIndex;
      }
    }
    return -1;
  }
  _swapImageItemIntoSlot(_0x4144ff, _0x5d9269) {
    const collageItemSwapPatch = buildCollageItemSwapPatch(this._data, _0x4144ff, _0x5d9269);
    if (!collageItemSwapPatch) {
      return false;
    }
    this._data = {
      ...this._data,
      items: collageItemSwapPatch.items
    };
    this._syncPreviewLayer();
    this._commitItems();
    return true;
  }
  _createImageDragGhost(element_28e5eb, asset, _0x1fe81b, _0x50ba6d, {
    hidden = false
  } = {}) {
    if (typeof document === "undefined" || !document.body || !element_28e5eb) {
      return null;
    }
    const _0x4431e4 = element_28e5eb.getBoundingClientRect?.();
    const collageItemSourceImage = resolveCollageItemSourceImage(asset);
    const _0x359834 = element_28e5eb.querySelector(".collage-item-img");
    const _0x484d83 = toPositiveNumber(_0x359834?.naturalWidth, 0);
    const _0xe9170 = toPositiveNumber(_0x359834?.naturalHeight, 0);
    const _0xb24b45 = (collageItemSourceImage.hasIntrinsicSize ? collageItemSourceImage.width : 0) || _0x484d83;
    const _0x54002d = (collageItemSourceImage.hasIntrinsicSize ? collageItemSourceImage.height : 0) || _0xe9170;
    const _0x3a2454 = _0xb24b45 > 0 && _0x54002d > 0 ? _0xb24b45 / _0x54002d : 0;
    const _0xd373be = Math.max(1, Math.round(Number(_0x4431e4?.width) || 1));
    const _0x371cbc = Math.max(1, Math.round(Number(_0x4431e4?.height) || 1));
    const _0x8123a2 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
    const _0x23e445 = toPositiveNumber(_0x8123a2?.viewport?.zoom, 1);
    const _0x27c193 = toPositiveNumber(asset?.sourceDisplayWidth, 0);
    const _0x29e8af = toPositiveNumber(asset?.sourceDisplayHeight, 0);
    let _0x53be07 = _0xd373be;
    let _0x3390ac = _0x371cbc;
    if (_0x27c193 > 0 && _0x29e8af > 0) {
      _0x53be07 = Math.max(1, Math.round(_0x27c193 * _0x23e445));
      _0x3390ac = Math.max(1, Math.round(_0x29e8af * _0x23e445));
    } else if (_0x3a2454 > 0) {
      const collageSizeByShortSide = resolveCollageSizeByShortSide({
        width: _0xb24b45,
        height: _0x54002d,
        shortSide: Math.min(_0xd373be, _0x371cbc)
      });
      _0x53be07 = collageSizeByShortSide.width;
      _0x3390ac = collageSizeByShortSide.height;
    }
    const element = document.createElement("div");
    element.className = "v2-ghost-image collage-drag-ghost";
    Object.assign(element.style, {
      position: "fixed",
      left: "0",
      top: "0",
      width: _0x53be07 + "px",
      height: _0x3390ac + "px",
      transform: "translate(" + _0x1fe81b + "px, " + _0x50ba6d + "px) translate(-50%, -50%)",
      opacity: hidden ? "0" : "0.9",
      visibility: hidden ? "hidden" : "visible",
      pointerEvents: "none",
      zIndex: "10000",
      borderRadius: "8px",
      border: "none",
      boxShadow: "0 0 0 2px var(--white-80), 0 0 30px 0 var(--white-40), 0 12px 40px var(--black-60)",
      overflow: "hidden",
      willChange: "transform, opacity",
      transition: "none",
      background: "var(--bg-node)"
    });
    const element2 = collageItemSourceImage.src || collageItemSourceImage.localPath ? document.createElement("img") : _0x359834?.cloneNode(false) || document.createElement("img");
    const src = collageItemSourceImage.src || (collageItemSourceImage.localPath ? "/" + String(collageItemSourceImage.localPath).replace(/^\/+/, "") : "") || String(asset?.url || "").trim() || (asset?.localPath ? "/" + String(asset.localPath).replace(/^\/+/, "") : "") || String(asset?.sourceUrl || "").trim();
    if (src) {
      element2.setAttribute("src", src);
    }
    Object.assign(element2.style, {
      width: "100%",
      height: "100%",
      objectFit: collageItemSourceImage.isOriginalSource ? "contain" : "cover",
      display: "block",
      pointerEvents: "none",
      transition: "none"
    });
    element.appendChild(element2);
    document.body.appendChild(element);
    return element;
  }
  _ensureImageDragGhost(_0x4d196e, event, _0x3e5202 = {}) {
    if (!_0x4d196e || _0x4d196e.ghostEl) {
      return _0x4d196e?.ghostEl || null;
    }
    const _0x5c0f8c = (this._data.items || [])[_0x4d196e.index];
    _0x4d196e.ghostEl = this._createImageDragGhost(_0x4d196e.tile, _0x5c0f8c, Number(event?.clientX) || _0x4d196e.startClientX, Number(event?.clientY) || _0x4d196e.startClientY, _0x3e5202);
    return _0x4d196e.ghostEl;
  }
  _activateImageDragGhost(_0xe80b05, _0x314307, {
    markSource = false
  } = {}) {
    const _0x66ab22 = this._ensureImageDragGhost(_0xe80b05, _0x314307);
    if (!_0x66ab22) {
      return null;
    }
    _0xe80b05.ghostActive = true;
    _0x66ab22.style.visibility = "visible";
    _0x66ab22.style.opacity = "0.9";
    _0x66ab22.style.transition = "none";
    _0xe80b05.tile?.classList?.toggle("is-drag-source", markSource);
    return _0x66ab22;
  }
  _moveImageDragGhost(_0x53e1ee, _0x1929c2, _0x48c8b3) {
    if (!_0x53e1ee?.ghostEl) {
      return;
    }
    _0x53e1ee.ghostEl.style.transform = "translate(" + _0x1929c2 + "px, " + _0x48c8b3 + "px) translate(-50%, -50%)";
  }
  _removeImageDragGhost(_0x466c3e, {
    fade = false
  } = {}) {
    const ghostEl = _0x466c3e?.ghostEl || null;
    if (!ghostEl) {
      return;
    }
    if (fade) {
      ghostEl.style.transition = "opacity 0.16s cubic-bezier(0.4, 0, 0.2, 1)";
      ghostEl.style.opacity = "0";
      setTimeout(() => ghostEl.remove(), 160);
    } else {
      ghostEl.remove();
    }
    if (_0x466c3e) {
      _0x466c3e.ghostEl = null;
      _0x466c3e.ghostActive = false;
      _0x466c3e.tile?.classList?.remove("is-drag-source");
    }
  }
  _removeImageDragGhostWhenSourceReady(_0x14d95e, _0x328d05) {
    if (!_0x14d95e) {
      return;
    }
    const _0x8a108e = () => this._removeImageDragGhost({
      ghostEl: _0x14d95e
    });
    if (typeof document === "undefined" || !_0x328d05) {
      _0x8a108e();
      return;
    }
    const _0x18c19d = typeof requestAnimationFrame === "function" ? requestAnimationFrame : _0x4a39c4 => setTimeout(_0x4a39c4, 16);
    const _0x51d2c0 = () => typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : Date.now();
    const _0x102e2f = _0x51d2c0();
    let _0x41c0d9 = 0;
    const _0x27efe5 = () => {
      const _0x10f55d = document.getElementById?.(_0x328d05);
      const _0x33c577 = _0x10f55d?.querySelector?.("img.node-img");
      const _0x18cd10 = !!_0x33c577 && _0x33c577.style.display !== "none" && _0x33c577.complete === true && Number(_0x33c577.naturalWidth || 0) > 0;
      if (_0x18cd10) {
        _0x41c0d9 += 1;
        if (_0x41c0d9 >= 2) {
          _0x8a108e();
          return;
        }
      } else {
        _0x41c0d9 = 0;
      }
      if (_0x51d2c0() - _0x102e2f > 1200) {
        _0x8a108e();
        return;
      }
      _0x18c19d(_0x27efe5);
    };
    _0x18c19d(_0x27efe5);
  }
  _beginImageDrag(event, _0x1dd5f5) {
    if (!this._isEditing) {
      return;
    }
    if (event.target?.closest?.(".collage-divider-handle")) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x41073d = (this._data.items || [])[_0x1dd5f5];
    if (!_0x41073d || isCollageItemEmpty(_0x41073d)) {
      return;
    }
    this._endImageDrag({
      shouldCommit: false
    });
    const element_5ede64 = this._getTileByIndex(_0x1dd5f5);
    const _0x20ab93 = this._boardEl?.getBoundingClientRect?.();
    const _0x500aa9 = element_5ede64?.getBoundingClientRect?.();
    if (!element_5ede64 || !_0x20ab93 || !_0x500aa9) {
      return;
    }
    const _0x446909 = _0x1f8ab => this._updateImageDrag(_0x1f8ab);
    const _0x3a3477 = _0x149eb4 => this._endImageDrag({
      event: _0x149eb4
    });
    this._activeImageDrag = {
      index: _0x1dd5f5,
      tile: element_5ede64,
      boardRect: _0x20ab93,
      tileRect: _0x500aa9,
      startClientX: Number(event.clientX) || 0,
      startClientY: Number(event.clientY) || 0,
      startFocusX: clamp01(_0x41073d.focusX),
      startFocusY: clamp01(_0x41073d.focusY),
      imageScale: normalizeCollageImageScale(_0x41073d.imageScale),
      slotHitRects: this._collectSlotHitRects({
        excludeIndex: _0x1dd5f5
      }),
      moved: false,
      ghostEl: this._createImageDragGhost(element_5ede64, _0x41073d, Number(event.clientX) || 0, Number(event.clientY) || 0, {
        hidden: true
      }),
      ghostActive: false,
      onMove: _0x446909,
      onEnd: _0x3a3477
    };
    element_5ede64.classList.add("is-image-editing");
    try {
      element_5ede64.setPointerCapture?.(event.pointerId);
    } catch (error_56af38) {}
    document.addEventListener("pointermove", _0x446909);
    document.addEventListener("pointerup", _0x3a3477, {
      once: true
    });
    document.addEventListener("pointercancel", _0x3a3477, {
      once: true
    });
  }
  _updateImageDrag(event) {
    const _activeImageDrag = this._activeImageDrag;
    if (!_activeImageDrag) {
      return;
    }
    event.preventDefault?.();
    const startClientX = Number(event.clientX) || _activeImageDrag.startClientX;
    const startClientY = Number(event.clientY) || _activeImageDrag.startClientY;
    const _0x43a722 = startClientX - _activeImageDrag.startClientX;
    const _0x45b632 = startClientY - _activeImageDrag.startClientY;
    if (Math.hypot(_0x43a722, _0x45b632) > 3) {
      _activeImageDrag.moved = true;
    }
    const _0x5050a6 = Math.hypot(_0x43a722, _0x45b632);
    const _0x5d2816 = this._isOutsideRect(startClientX, startClientY, _activeImageDrag.tileRect, 2);
    if (_activeImageDrag.ghostActive || _activeImageDrag.moved && _0x5050a6 > COLLAGE_IMAGE_DRAG_OUT_THRESHOLD_PX && _0x5d2816) {
      this._activateImageDragGhost(_activeImageDrag, event, {
        markSource: true
      });
      this._moveImageDragGhost(_activeImageDrag, startClientX, startClientY);
      const _0x13cd6b = this._getSlotIndexAtClientPoint(startClientX, startClientY, {
        excludeIndex: _activeImageDrag.index,
        slotHitRects: _activeImageDrag.slotHitRects
      });
      this.highlightSlot(_0x13cd6b);
      return;
    }
    this.highlightSlot(-1);
    const _0x22a959 = Math.max(0.35, _activeImageDrag.imageScale);
    const _0x456cc8 = clamp01(_activeImageDrag.startFocusX - _0x43a722 / Math.max(1, _activeImageDrag.tileRect.width) / _0x22a959);
    const _0x3ea933 = clamp01(_activeImageDrag.startFocusY - _0x45b632 / Math.max(1, _activeImageDrag.tileRect.height) / _0x22a959);
    const _0x4b9052 = Array.isArray(this._data.items) ? [...this._data.items] : [];
    const _0x53ccd5 = _0x4b9052[_activeImageDrag.index];
    if (!_0x53ccd5) {
      return;
    }
    _0x4b9052[_activeImageDrag.index] = {
      ..._0x53ccd5,
      focusX: _0x456cc8,
      focusY: _0x3ea933
    };
    this._data = {
      ...this._data,
      items: _0x4b9052
    };
    this._applyTileImagePlacement(_activeImageDrag.index);
    this._applyImagePlacement(_activeImageDrag.ghostEl?.querySelector?.(".collage-item-img, img"), _0x4b9052[_activeImageDrag.index]);
  }
  _endImageDrag({
    event = null,
    shouldCommit = true
  } = {}) {
    const _activeImageDrag = this._activeImageDrag;
    if (!_activeImageDrag) {
      return;
    }
    document.removeEventListener("pointermove", _activeImageDrag.onMove);
    document.removeEventListener("pointerup", _activeImageDrag.onEnd);
    document.removeEventListener("pointercancel", _activeImageDrag.onEnd);
    _activeImageDrag.tile?.classList?.remove("is-image-editing");
    _activeImageDrag.tile?.classList?.remove("is-drag-source");
    this.highlightSlot(-1);
    this._activeImageDrag = null;
    if (!shouldCommit) {
      this._removeImageDragGhost(_activeImageDrag);
      return;
    }
    const _0x47a3cf = Number(event?.clientX);
    const _0x5308fb = Number(event?.clientY);
    const _0x31a41d = Math.hypot((Number.isFinite(_0x47a3cf) ? _0x47a3cf : _activeImageDrag.startClientX) - _activeImageDrag.startClientX, (Number.isFinite(_0x5308fb) ? _0x5308fb : _activeImageDrag.startClientY) - _activeImageDrag.startClientY);
    const isFinite = Number.isFinite(_0x47a3cf) && Number.isFinite(_0x5308fb) && this._isOutsideBoard(_0x47a3cf, _0x5308fb);
    const _0x142bff = _activeImageDrag.ghostActive && Number.isFinite(_0x47a3cf) && Number.isFinite(_0x5308fb) ? this._getSlotIndexAtClientPoint(_0x47a3cf, _0x5308fb, {
      excludeIndex: _activeImageDrag.index,
      slotHitRects: _activeImageDrag.slotHitRects
    }) : -1;
    if (_0x142bff >= 0 && _0x142bff !== _activeImageDrag.index) {
      this._removeImageDragGhost(_activeImageDrag);
      if (this._swapImageItemIntoSlot(_activeImageDrag.index, _0x142bff)) {
        return;
      }
    }
    if (_activeImageDrag.moved && _0x31a41d > COLLAGE_IMAGE_DRAG_OUT_THRESHOLD_PX && isFinite) {
      this._activateImageDragGhost(_activeImageDrag, event, {
        markSource: true
      });
      this._moveImageDragGhost(_activeImageDrag, _0x47a3cf, _0x5308fb);
      _activeImageDrag.tile?.classList?.remove("is-drag-source");
      this._extractItemToSourceNode(_activeImageDrag.index, _0x47a3cf, _0x5308fb, _activeImageDrag.ghostEl);
      return;
    }
    this._removeImageDragGhost(_activeImageDrag);
    this._commitItems();
  }
  _isOutsideRect(_0xd98004, _0x2f7844, _0xc50e46, _0x5db99e = 0) {
    if (!_0xc50e46) {
      return false;
    }
    const _0x5f5c1d = Math.max(0, Number(_0x5db99e) || 0);
    return _0xd98004 < _0xc50e46.left - _0x5f5c1d || _0xd98004 > _0xc50e46.right + _0x5f5c1d || _0x2f7844 < _0xc50e46.top - _0x5f5c1d || _0x2f7844 > _0xc50e46.bottom + _0x5f5c1d;
  }
  _isOutsideBoard(_0x1bd991, _0xb8fb36) {
    const _0xbc0d23 = this._boardEl?.getBoundingClientRect?.();
    return this._isOutsideRect(_0x1bd991, _0xb8fb36, _0xbc0d23);
  }
  _handleItemWheel(event_139824, _0x3965d4) {
    if (!this._isEditing) {
      return;
    }
    const _0x1fab65 = (this._data.items || [])[_0x3965d4];
    if (!_0x1fab65 || isCollageItemEmpty(_0x1fab65)) {
      return;
    }
    event_139824.preventDefault();
    event_139824.stopPropagation();
    const collageImageScale = normalizeCollageImageScale(_0x1fab65.imageScale);
    const _0x46764c = Math.exp(-(Number(event_139824.deltaY) || 0) * 0.0015);
    const collageImageScale2 = normalizeCollageImageScale(collageImageScale * _0x46764c);
    if (Math.abs(collageImageScale2 - collageImageScale) < 0.001) {
      return;
    }
    const _0x255151 = Array.isArray(this._data.items) ? [...this._data.items] : [];
    _0x255151[_0x3965d4] = {
      ..._0x255151[_0x3965d4],
      imageScale: collageImageScale2
    };
    this._data = {
      ...this._data,
      items: _0x255151
    };
    this._applyTileImagePlacement(_0x3965d4);
    this._scheduleItemsCommit();
  }
  _beginDividerDrag(event, _0x34d892) {
    if (!this._isEditing) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    if (!_0x34d892) {
      return;
    }
    this._endDividerDrag({
      shouldCommit: false
    });
    const _0x361d30 = this._boardEl?.getBoundingClientRect?.();
    if (!_0x361d30) {
      return;
    }
    const currentTarget = event.currentTarget;
    const _0x5d1c3a = _0x34c656 => this._updateDividerDrag(_0x34c656);
    const _0x189f5c = () => this._endDividerDrag();
    this._activeDividerDrag = {
      divider: _0x34d892,
      handle: currentTarget,
      startClientX: Number(event.clientX) || 0,
      startClientY: Number(event.clientY) || 0,
      startItems: this._getItemsCopy(),
      boardRect: _0x361d30,
      onMove: _0x5d1c3a,
      onEnd: _0x189f5c
    };
    currentTarget?.classList?.add("is-active");
    try {
      event.currentTarget?.setPointerCapture?.(event.pointerId);
    } catch (error_14a047) {}
    document.addEventListener("pointermove", _0x5d1c3a);
    document.addEventListener("pointerup", _0x189f5c, {
      once: true
    });
    document.addEventListener("pointercancel", _0x189f5c, {
      once: true
    });
  }
  _updateDividerDrag(event) {
    const _activeDividerDrag = this._activeDividerDrag;
    if (!_activeDividerDrag) {
      return;
    }
    event.preventDefault?.();
    const _0x29a5bd = toPositiveNumber(this._data.width, 1);
    const _0x5e819a = toPositiveNumber(this._data.height, 1);
    const _0x4ca2f2 = ((Number(event.clientX) || 0) - _activeDividerDrag.startClientX) / Math.max(1, _activeDividerDrag.boardRect.width) * _0x29a5bd;
    const _0x52f100 = ((Number(event.clientY) || 0) - _activeDividerDrag.startClientY) / Math.max(1, _activeDividerDrag.boardRect.height) * _0x5e819a;
    const _0x42e1cf = _activeDividerDrag.divider.axis === "x" ? _0x4ca2f2 : _0x52f100;
    const collageDividerDragPatch = buildCollageDividerDragPatch({
      ...this._data,
      items: _activeDividerDrag.startItems
    }, _activeDividerDrag.divider, _0x42e1cf);
    this._data = {
      ...this._data,
      items: collageDividerDragPatch.items
    };
    const collageItemFrames = resolveCollageItemFrames(this._data);
    const _0x1e795b = Array.isArray(collageDividerDragPatch.moveIndexes) ? collageDividerDragPatch.moveIndexes : collageDividerDragPatch.items.map((_0x5acb54, _0x39ac57) => _0x39ac57);
    for (const _0xda7fd5 of _0x1e795b) {
      this._applyTileGeometry(_0xda7fd5, collageItemFrames);
    }
    this._applyDividerHandleGeometry(_activeDividerDrag.handle, {
      ..._activeDividerDrag.divider,
      position: (Number(_activeDividerDrag.divider.position) || 0) + collageDividerDragPatch.delta
    }, _0x29a5bd, _0x5e819a);
  }
  _endDividerDrag({
    shouldCommit = true
  } = {}) {
    const _activeDividerDrag = this._activeDividerDrag;
    if (!_activeDividerDrag) {
      return;
    }
    document.removeEventListener("pointermove", _activeDividerDrag.onMove);
    document.removeEventListener("pointerup", _activeDividerDrag.onEnd);
    document.removeEventListener("pointercancel", _activeDividerDrag.onEnd);
    _activeDividerDrag.handle?.classList?.remove("is-active");
    this._activeDividerDrag = null;
    if (shouldCommit) {
      this._commitItems();
    }
  }
  _extractItemToSourceNode(_0x445129, _0x346fc8, _0x24073a, _0x54239e = null) {
    const _0x362e1a = (this._data.items || [])[_0x445129];
    if (!_0x362e1a || isCollageItemEmpty(_0x362e1a)) {
      this._commitItems();
      return;
    }
    const _0x4999ed = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
    const viewport = _0x4999ed?.viewport || {
      x: 0,
      y: 0,
      zoom: 1
    };
    const _0x412e86 = screenToWorld(_0x346fc8, _0x24073a, viewport);
    const _0x571a9b = resolveCollageItemFrames(this._data).find(_0x4d6991 => _0x4d6991.index === _0x445129);
    const collageItemSourceImage = resolveCollageItemSourceImage(_0x362e1a);
    const _0x2f0126 = this._getTileByIndex(_0x445129)?.querySelector(".collage-item-img");
    const _0x224cdc = _0x54239e?.querySelector?.("img");
    const _0x54eab1 = toPositiveNumber(_0x2f0126?.naturalWidth, 0);
    const _0x5f1b78 = toPositiveNumber(_0x2f0126?.naturalHeight, 0);
    const _0x868b1b = toPositiveNumber(_0x224cdc?.naturalWidth, 0);
    const _0x5de0cb = toPositiveNumber(_0x224cdc?.naturalHeight, 0);
    const _0x2a2135 = (collageItemSourceImage.hasIntrinsicSize ? toPositiveNumber(collageItemSourceImage.width, 0) : 0) || _0x54eab1 || _0x868b1b || toPositiveNumber(collageItemSourceImage.width, 0) || toPositiveNumber(_0x571a9b?.frame?.width, _0x362e1a.width || 1);
    const _0x546fc0 = (collageItemSourceImage.hasIntrinsicSize ? toPositiveNumber(collageItemSourceImage.height, 0) : 0) || _0x5f1b78 || _0x5de0cb || toPositiveNumber(collageItemSourceImage.height, 0) || toPositiveNumber(_0x571a9b?.frame?.height, _0x362e1a.height || 1);
    const _0x25eee7 = toPositiveNumber(_0x362e1a?.sourceDisplayWidth, 0);
    const _0x5dc2a1 = toPositiveNumber(_0x362e1a?.sourceDisplayHeight, 0);
    const _0x425dd5 = _0x25eee7 > 0 && _0x5dc2a1 > 0 ? {
      width: Math.max(1, Math.round(_0x25eee7)),
      height: Math.max(1, Math.round(_0x5dc2a1))
    } : getAutoMediaSizeByShortSide(_0x2a2135, _0x546fc0);
    const id = generateId("source-image");
    const localPath = collageItemSourceImage.localPath;
    const src = collageItemSourceImage.src || (localPath ? "/" + localPath.replace(/^\/+/, "") : "");
    if (!src && !localPath) {
      return;
    }
    const _0x183546 = this._getItemsCopy();
    _0x183546[_0x445129] = normalizeEmptyCollageItem(_0x362e1a, _0x445129);
    this._data = {
      ...this._data,
      items: _0x183546
    };
    const _0x28736 = () => {
      AppStoreDefault.addNode(buildSourceMediaNodePayload({
        id: id,
        type: "source-image",
        src: src,
        localPath: localPath,
        thumbLocalPath: collageItemSourceImage.isOriginalSource ? "" : _0x362e1a.thumbLocalPath || "",
        sourceLocalPath: "",
        sourceUrl: "",
        sourceWidth: null,
        sourceHeight: null,
        imageWidth: _0x2a2135,
        imageHeight: _0x546fc0,
        x: _0x412e86.x - _0x425dd5.width / 2,
        y: _0x412e86.y - _0x425dd5.height / 2,
        width: _0x425dd5.width,
        height: _0x425dd5.height,
        fileName: _0x362e1a.fileName || "",
        name: _0x362e1a.label || collageText("preview.imageAlt"),
        fixedSize: true,
        needsAutoResize: false
      }));
      AppStoreDefault.updateNodeData(this.id, {
        items: _0x183546
      });
      AppStoreDefault.setSelectedNodes([id]);
    };
    if (typeof AppStoreDefault.batch === "function") {
      AppStoreDefault.batch(_0x28736);
    } else {
      _0x28736();
    }
    commit();
    window._triggerLocalCacheSave?.();
    this._removeImageDragGhostWhenSourceReady(_0x54239e, id);
  }
  _resolveItemLocalPath(_0x387874) {
    const _0x2f84e8 = String(_0x387874?.localPath || "").trim() || String(_0x387874?.sourceLocalPath || "").trim() || String(_0x387874?.thumbLocalPath || "").trim() || (String(_0x387874?.url || "").startsWith("/") ? String(_0x387874.url).trim() : "");
    if (!_0x2f84e8 || /^(?:https?:|blob:|data:)/i.test(_0x2f84e8)) {
      return "";
    }
    return _0x2f84e8.replace(/^\/+/, "");
  }
  async _renderCollageOutput(_0x5d6fc2) {
    const _0x2afb0d = resolveCollageItemFrames(this._data).filter(({
      item: _0x1ae166
    }) => !isCollageItemEmpty(_0x1ae166));
    if (_0x2afb0d.length === 0) {
      throw new Error(collageText("errors.emptyCollage"));
    }
    const collageExportResolution = getCollageExportResolution(_0x5d6fc2);
    const collageExportSize = resolveCollageExportSize(this._data, collageExportResolution.longSide);
    const element = document.createElement("canvas");
    element.width = collageExportSize.width;
    element.height = collageExportSize.height;
    const context = element.getContext("2d");
    if (!context) {
      throw new Error(collageText("errors.canvasCreateFailed"));
    }
    const collageBackgroundColor = normalizeCollageBackgroundColor(this._data.backgroundColor);
    const isCollageBackgroundTransparent2 = isCollageBackgroundTransparent(collageBackgroundColor);
    const _0x5c6b47 = isCollageBackgroundTransparent2 ? "" : resolveCssColorValue(collageBackgroundColor) || getDocumentCssVar("--white");
    if (!isCollageBackgroundTransparent2 && _0x5c6b47) {
      context.fillStyle = _0x5c6b47;
      context.fillRect(0, 0, element.width, element.height);
    }
    const _0x1fadf7 = toPositiveNumber(this._data.width, 1);
    const _0x554f52 = toPositiveNumber(this._data.height, 1);
    const _0x268556 = element.width / _0x1fadf7;
    const _0x5cf789 = element.height / _0x554f52;
    const _0x5c762a = Math.min(_0x268556, _0x5cf789);
    const {
      cornerRadius: cornerRadius
    } = getCollageLayoutStyle(this._data);
    let _0x97e294 = 0;
    const _0x46c18f = await Promise.all(_0x2afb0d.map(async ({
      item: _0x42e2ee,
      frame: _0x39115b,
      index: _0x1d49b8
    }) => {
      try {
        const collageItemPreviewUrl = resolveCollageItemPreviewUrl(_0x42e2ee);
        const _0x31551f = this._getTileByIndex(_0x1d49b8)?.querySelector?.(".collage-item-img");
        if (_0x31551f?.complete === true && Number(_0x31551f.naturalWidth || 0) > 0) {
          return {
            item: _0x42e2ee,
            frame: _0x39115b,
            img: _0x31551f
          };
        }
        if (!collageItemPreviewUrl) {
          return null;
        }
        const image = await loadImage(collageItemPreviewUrl);
        return {
          item: _0x42e2ee,
          frame: _0x39115b,
          img: image
        };
      } catch (error_4f4e68) {
        console.warn("[CollageNode] skip image:", error_4f4e68);
        return null;
      }
    }));
    for (const _0x22e7fd of _0x46c18f) {
      if (!_0x22e7fd) {
        continue;
      }
      const {
        item: item,
        frame: frame,
        img: img
      } = _0x22e7fd;
      const _0x449cca = {
        x: Math.round(frame.x * _0x268556),
        y: Math.round(frame.y * _0x5cf789),
        width: Math.max(1, Math.round(frame.width * _0x268556)),
        height: Math.max(1, Math.round(frame.height * _0x5cf789))
      };
      if (drawRoundedImageCover(context, img, _0x449cca, cornerRadius * _0x5c762a, item.focusX, item.focusY, item.imageScale)) {
        _0x97e294 += 1;
      }
    }
    if (_0x97e294 === 0) {
      throw new Error(collageText("errors.nothingDrawn"));
    }
    const _0x10c2f4 = isCollageBackgroundTransparent2 ? "image/png" : "image/jpeg";
    const _0x419ffa = isCollageBackgroundTransparent2 ? "png" : "jpg";
    const _0x4d8eba = await canvasToBlob(element, _0x10c2f4, isCollageBackgroundTransparent2 ? undefined : 0.92);
    const id = generateId("collage");
    const _0x4f1994 = "collage_" + id + "." + _0x419ffa;
    return {
      blob: _0x4d8eba,
      mimeType: _0x10c2f4,
      extension: _0x419ffa,
      fileName: _0x4f1994,
      resolution: collageExportResolution,
      width: element.width,
      height: element.height
    };
  }
  async _saveCollageOutput(response_407f31) {
    const file = new File([response_407f31.blob], response_407f31.fileName, {
      type: response_407f31.mimeType
    });
    const _0x5b091d = await saveOutputBlob(file, {
      ext: response_407f31.extension
    });
    const canvasLocalImageFields = buildCanvasLocalImageFields(_0x5b091d, {
      includeSrc: true
    });
    return {
      saved: _0x5b091d,
      fields: canvasLocalImageFields,
      localPath: canvasLocalImageFields.localPath,
      srcUrl: canvasLocalImageFields.src
    };
  }
  _resolveCompositeNodePosition(node) {
    const _0x7aaaa7 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
    const nodes = _0x7aaaa7?.nodes || {};
    const _data = nodes[this.id] || this._data;
    return calcSafeSpawnPosNearNode(nodes, _data, node.width, node.height);
  }
  _createCompositeSourceNode(node, _0x257ee5) {
    const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(node.width, node.height);
    const _0x49f465 = this._resolveCompositeNodePosition(autoMediaSizeByShortSide);
    const id = generateId("node");
    return buildSourceMediaNodePayload({
      id: id,
      type: "source-image",
      x: _0x49f465.x,
      y: _0x49f465.y,
      width: autoMediaSizeByShortSide.width,
      height: autoMediaSizeByShortSide.height,
      naturalWidth: node.width,
      naturalHeight: node.height,
      src: _0x257ee5.srcUrl,
      localPath: _0x257ee5.localPath,
      ..._0x257ee5.fields,
      fileName: _0x257ee5.saved?.filename || node.fileName,
      name: collageText("output.name", {
        resolution: node.resolution.label
      }),
      needsAutoResize: false
    });
  }
  _addCompositeSourceNode(_0x14e006, _0xa522f2) {
    const _0x5bf774 = this._createCompositeSourceNode(_0x14e006, _0xa522f2);
    const _0x3f978e = () => {
      AppStoreDefault.addNode(_0x5bf774);
      AppStoreDefault.setSelectedNodes([_0x5bf774.id]);
    };
    if (typeof AppStoreDefault.batch === "function") {
      AppStoreDefault.batch(_0x3f978e);
    } else {
      _0x3f978e();
    }
    commit();
    window._triggerLocalCacheSave?.();
    if (window.v2FocusOnNodes) {
      requestAnimationFrame(() => window.v2FocusOnNodes([this.id, _0x5bf774.id]));
    }
    return _0x5bf774;
  }
  async _composeCollage(_0x1012bf, _0x52d98e = null) {
    if (this._isExporting || this._isCompositing) {
      return;
    }
    this._isCompositing = true;
    this._closeMenus();
    const _0x88af57 = this._setComposeButtonBusy(_0x52d98e || this.el.querySelector(".collage-compose-btn"));
    const _0x3ab697 = _0x202a80 => {
      if (!_0x202a80) {
        return;
      }
      setTimeout(() => revokeBlobObjectUrl(_0x202a80), 4000);
    };
    try {
      const response_491390 = await this._renderCollageOutput(_0x1012bf);
      const blobObjectUrl = createBlobObjectUrl(response_491390.blob);
      if (blobObjectUrl) {
        const _0x48b462 = this._addCompositeSourceNode(response_491390, {
          saved: {
            filename: response_491390.fileName
          },
          localPath: "",
          srcUrl: blobObjectUrl
        });
        try {
          const _0x3d6c92 = await this._saveCollageOutput(response_491390);
          AppStoreDefault.updateNodeData(_0x48b462.id, {
            ..._0x3d6c92.fields,
            fileName: _0x3d6c92.saved?.filename || response_491390.fileName
          });
          window._triggerLocalCacheSave?.();
          _0x3ab697(blobObjectUrl);
          window.showToast?.(collageText("compose.created"), "success");
        } catch (error_dee586) {
          console.error("[CollageNode] compose save failed:", error_dee586);
          window.showToast?.(collageText("compose.saveFailed"), "warning");
        }
        return;
      }
      const _0x53ec3a = await this._saveCollageOutput(response_491390);
      this._addCompositeSourceNode(response_491390, _0x53ec3a);
      window.showToast?.(collageText("compose.created"), "success");
    } catch (error_589162) {
      console.error("[CollageNode] compose failed:", error_589162);
      window.showToast?.(error_589162?.message || collageText("errors.composeFailed"), "error");
    } finally {
      this._isCompositing = false;
      _0x88af57?.();
      this._syncToolbarState();
    }
  }
  async _exportCollage(_0x464f60) {
    if (this._isExporting || this._isCompositing) {
      return;
    }
    this._isExporting = true;
    this._closeMenus();
    this._syncToolbarState();
    try {
      const _0x2e83b6 = await this._renderCollageOutput(_0x464f60);
      await this._saveCollageOutput(_0x2e83b6);
      window.showToast?.(collageText("export.exported"), "success");
    } catch (error_457d7b) {
      console.error("[CollageNode] export failed:", error_457d7b);
      window.showToast?.(error_457d7b?.message || collageText("errors.exportFailed"), "error");
    } finally {
      this._isExporting = false;
      this._syncToolbarState();
    }
  }
}
