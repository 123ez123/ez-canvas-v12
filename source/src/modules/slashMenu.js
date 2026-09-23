import { getPromptPresetCollectionLabel, getPromptPresetThumbSrc, getSlashPromptPresetEntries, isPromptPresetNodeTypeSupported, openCustomPresetsManager, shouldInsertPromptForPreset } from "./promptPresets.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { t } from "../i18n/index.js";
import { createSafeSvg, sanitizePromptHtml } from "../utils/dom.js";
import { deferPromptTriggerUntilCompositionEnd, shouldSkipPromptTriggerForBulkInput } from "./promptTriggerComposition.js";
function slashMenuText(_0x4a713f, _0xa1ca26 = {}) {
  return t("promptPresets.slash." + _0x4a713f, _0xa1ca26);
}
let _slashMenuEl = null;
export function getSlashMenu() {
  if (!_slashMenuEl) {
    _slashMenuEl = document.getElementById("v2-slash-menu");
    if (!_slashMenuEl) {
      _slashMenuEl = document.createElement("div");
      _slashMenuEl.id = "v2-slash-menu";
      _slashMenuEl.className = "preset-slash-menu";
      document.body.appendChild(_slashMenuEl);
    }
  }
  return _slashMenuEl;
}
let _subMenuState = {
  activeSubmenu: null,
  parentItem: null,
  subItems: [],
  subIndex: -1,
  stack: []
};
let _slashViewportUnsubscribe = null;
let _slashOutsideDocClick = null;
let _slashOutsideDocClickTimer = 0;
let _slashPositionState = null;
let _slashCoverPreviewEl = null;
let _slashNestedItemSequence = 0;
const _slashCoverPreloadCache = new Map();
const _slashSubmenuHideTimers = new Map();
function resetSubMenuState() {
  _subMenuState = {
    activeSubmenu: null,
    parentItem: null,
    subItems: [],
    subIndex: -1,
    stack: []
  };
}
function _appendPresetIcon(element_5e4469, _0xfaa495) {
  if (!element_5e4469 || !_0xfaa495) {
    return;
  }
  const _0x188155 = String(_0xfaa495).trim();
  if (_0x188155.startsWith("<svg")) {
    const safeSvg = createSafeSvg(_0x188155);
    if (safeSvg) {
      element_5e4469.appendChild(safeSvg);
      element_5e4469.appendChild(document.createTextNode(" "));
      return;
    }
  }
  element_5e4469.appendChild(document.createTextNode(String(_0xfaa495) + " "));
}
function _getSlashPresetTriggerModeLabel(_0x11264c = {}) {
  if (shouldInsertPromptForPreset(_0x11264c)) {
    return t("promptPresets.triggerModes.insertPrompt");
  } else {
    return t("promptPresets.triggerModes.direct");
  }
}
function _isSelectableSlashPreset(_0x285a91 = {}) {
  return _0x285a91 && Object.prototype.hasOwnProperty.call(_0x285a91, "template");
}
function _appendSlashPresetTriggerBadge(element_f2edaf, _0x393451 = {}) {
  if (!element_f2edaf) {
    return;
  }
  const element = document.createElement("span");
  element.className = "preset-slash-trigger-badge";
  element.textContent = _getSlashPresetTriggerModeLabel(_0x393451);
  element_f2edaf.appendChild(element);
}
function _getSlashCoverPreview() {
  if (_slashCoverPreviewEl?.isConnected) {
    return _slashCoverPreviewEl;
  }
  const element = document.createElement("div");
  element.className = "preset-slash-cover-preview";
  const element2 = document.createElement("img");
  element2.className = "preset-slash-cover-preview-img";
  element2.alt = "";
  element.appendChild(element2);
  document.body.appendChild(element);
  _slashCoverPreviewEl = element;
  return element;
}
function _hideSlashCoverPreview() {
  const element_f019e = _slashCoverPreviewEl;
  if (!element_f019e) {
    return;
  }
  element_f019e.classList.remove("is-visible");
}
function _removeSlashCoverPreview() {
  _slashCoverPreviewEl?.remove?.();
  _slashCoverPreviewEl = null;
}
function _preloadSlashCoverPreviewSrc(_0x3ae12e) {
  const _0x5b68c0 = String(_0x3ae12e || "").trim();
  if (!_0x5b68c0 || _slashCoverPreloadCache.has(_0x5b68c0)) {
    return;
  }
  if (typeof Image !== "function") {
    return;
  }
  let _0x1a6510 = null;
  try {
    _0x1a6510 = new Image();
    _0x1a6510.decoding = "async";
    _0x1a6510.loading = "eager";
    _slashCoverPreloadCache.set(_0x5b68c0, _0x1a6510);
    _0x1a6510.src = _0x5b68c0;
    if (typeof _0x1a6510.decode === "function") {
      const _0x1b3fb5 = _0x1a6510.decode();
      _0x1b3fb5?.catch?.(() => {});
    }
  } catch {
    _slashCoverPreloadCache.delete(_0x5b68c0);
  }
}
function _positionSlashCoverPreview(element_4f3754, element_382b44) {
  if (!element_4f3754 || !element_382b44 || typeof element_4f3754.getBoundingClientRect !== "function") {
    return;
  }
  const boundingClientRect = element_4f3754.getBoundingClientRect();
  const innerWidth = window.innerWidth || document.documentElement?.clientWidth || 0;
  const innerHeight = window.innerHeight || document.documentElement?.clientHeight || 0;
  const offsetWidth = element_382b44.offsetWidth || element_382b44.getBoundingClientRect?.().width || 220;
  const offsetHeight = element_382b44.offsetHeight || element_382b44.getBoundingClientRect?.().height || 220;
  const _0x507bb3 = 12;
  let _0x3e73e6 = boundingClientRect.right + _0x507bb3;
  if (innerWidth > 0 && _0x3e73e6 + offsetWidth + 8 > innerWidth) {
    _0x3e73e6 = boundingClientRect.left - offsetWidth - _0x507bb3;
  }
  let top = boundingClientRect.top;
  if (innerHeight > 0 && offsetHeight > 0) {
    top = Math.min(top, innerHeight - offsetHeight - 8);
    top = Math.max(8, top);
  }
  element_382b44.style.left = Math.max(8, _0x3e73e6) + "px";
  element_382b44.style.top = top + "px";
}
function _showSlashCoverPreviewForItem(_0x483a9f, _0x48c051) {
  const _0x2aadcd = String(_0x48c051?.dataset?.coverSrc || "").trim();
  if (!_0x2aadcd) {
    _hideSlashCoverPreview();
    return;
  }
  _preloadSlashCoverPreviewSrc(_0x2aadcd);
  const element_5bcdb8 = _getSlashCoverPreview();
  const _0x486c65 = element_5bcdb8?.querySelector?.(".preset-slash-cover-preview-img");
  if (!element_5bcdb8 || !_0x486c65) {
    return;
  }
  if (_0x486c65.src !== _0x2aadcd) {
    _0x486c65.src = _0x2aadcd;
  }
  _positionSlashCoverPreview(_0x48c051, element_5bcdb8);
  element_5bcdb8.classList.add("is-visible");
}
function _getSlashSubmenuPresetItems(_0x5b3f63) {
  const _0x1ec499 = Array.from(_0x5b3f63?.children || []).find(element_d4e36c => element_d4e36c.classList?.contains("preset-slash-submenu-list"));
  return Array.from(_0x1ec499?.children || []).filter(element_251172 => element_251172.classList?.contains("preset-slash-item"));
}
function _getSlashRootPresetItems() {
  const menu = _slashPositionState?.menu || _slashMenuEl;
  return Array.from(menu?.children || []).filter(element_35bcf4 => element_35bcf4.classList?.contains("preset-slash-item"));
}
function _getAllSlashSubmenus() {
  return Array.from(document.querySelectorAll?.(".preset-slash-submenu") || []);
}
function _findSlashItemById(_0x39f893) {
  const _0x81f455 = String(_0x39f893 || "");
  if (!_0x81f455) {
    return null;
  }
  const _0xa0e0bf = [..._getSlashRootPresetItems(), ..._getAllSlashSubmenus().flatMap(_getSlashSubmenuPresetItems)];
  return _0xa0e0bf.find(_0x53528d => _0x53528d.dataset?.itemId === _0x81f455) || null;
}
function _getSlashChildSubmenu(_0x35aafa) {
  const _0x3d51e4 = String(_0x35aafa?.dataset?.itemId || "");
  if (!_0x3d51e4) {
    return null;
  }
  return _getAllSlashSubmenus().find(_0xc1d017 => _0xc1d017.dataset?.parentItem === _0x3d51e4) || null;
}
function _getContainingSlashSubmenu(_0x235994) {
  let parentElement = _0x235994?.parentElement || _0x235994?.parentNode || null;
  while (parentElement) {
    if (parentElement.classList?.contains("preset-slash-submenu")) {
      return parentElement;
    }
    parentElement = parentElement.parentElement || parentElement.parentNode || null;
  }
  return null;
}
function _getSlashParentSubmenu(_0x4701ac) {
  const _0x3063e9 = _findSlashItemById(_0x4701ac?.dataset?.parentItem);
  return _getContainingSlashSubmenu(_0x3063e9);
}
function _clearSlashSubmenuHideTimer(_0x2e82ee) {
  const _0x4ab9fd = _slashSubmenuHideTimers.get(_0x2e82ee);
  if (_0x4ab9fd) {
    clearTimeout(_0x4ab9fd);
  }
  _slashSubmenuHideTimers.delete(_0x2e82ee);
}
function _clearAllSlashSubmenuHideTimers() {
  _slashSubmenuHideTimers.forEach(_0x5dbb3d => clearTimeout(_0x5dbb3d));
  _slashSubmenuHideTimers.clear();
}
function _closeSlashSubmenuBranch(element_3433d1) {
  if (!element_3433d1) {
    return;
  }
  _getSlashSubmenuPresetItems(element_3433d1).forEach(element_47421a => {
    _closeSlashSubmenuBranch(_getSlashChildSubmenu(element_47421a));
    element_47421a.classList?.remove("active");
  });
  _clearSlashSubmenuHideTimer(element_3433d1);
  element_3433d1.classList?.remove("open");
  _hideSlashCoverPreview();
}
function _scheduleSlashSubmenuClose(_0x478deb) {
  if (!_0x478deb) {
    return;
  }
  _clearSlashSubmenuHideTimer(_0x478deb);
  _slashSubmenuHideTimers.set(_0x478deb, setTimeout(() => {
    _slashSubmenuHideTimers.delete(_0x478deb);
    _closeSlashSubmenuBranch(_0x478deb);
  }, 100));
}
function _clearSlashSubmenuPathTimers(_0x151f02) {
  let _0x1c545 = _0x151f02;
  while (_0x1c545) {
    _clearSlashSubmenuHideTimer(_0x1c545);
    _0x1c545 = _getSlashParentSubmenu(_0x1c545);
  }
}
function _scheduleSlashSubmenuPathClose(_0x441cac) {
  let _0x1c3f9d = _0x441cac;
  while (_0x1c3f9d) {
    _scheduleSlashSubmenuClose(_0x1c3f9d);
    _0x1c3f9d = _getSlashParentSubmenu(_0x1c3f9d);
  }
}
function _getSlashSiblingItems(_0x4a470d) {
  const _0x10c13b = _getContainingSlashSubmenu(_0x4a470d);
  if (_0x10c13b) {
    return _getSlashSubmenuPresetItems(_0x10c13b);
  } else {
    return _getSlashRootPresetItems();
  }
}
function _activateSlashItem(_0x464e07, _0x624151 = null) {
  _getSlashSiblingItems(_0x464e07).forEach(element_3c9a23 => {
    element_3c9a23.classList?.toggle("active", element_3c9a23 === _0x464e07);
    const _0x3ef95e = _getSlashChildSubmenu(element_3c9a23);
    if (_0x3ef95e && _0x3ef95e !== _0x624151) {
      _closeSlashSubmenuBranch(_0x3ef95e);
    }
  });
}
function _openSlashSubmenu(_0xc3cb3c, element_41a3a8) {
  if (!_0xc3cb3c || !element_41a3a8) {
    return;
  }
  _activateSlashItem(_0xc3cb3c, element_41a3a8);
  _clearSlashSubmenuPathTimers(element_41a3a8);
  element_41a3a8.classList.add("open");
  _positionSlashSubmenu(_0xc3cb3c, element_41a3a8);
}
function _bindSlashSubmenuHover(element_2d931b) {
  element_2d931b.addEventListener("mouseenter", () => {
    _clearSlashSubmenuPathTimers(element_2d931b);
  });
  element_2d931b.addEventListener("mouseleave", () => {
    _hideSlashCoverPreview();
    _scheduleSlashSubmenuPathClose(element_2d931b);
  });
}
function _createSlashSubmenuItem({
  submenu: _0x2314cf,
  sub: _0x158d16,
  promptEl: _0x4e3797,
  nodeId: _0x32d430,
  range: _0xb84cc2,
  selection: _0x3024c1,
  onGenerate: _0x15e466,
  onPromptCommit: _0x37601d
}) {
  const element = document.createElement("div");
  element.className = "preset-slash-item has-desc";
  element.dataset.itemId = "slash-item-nested-" + _slashNestedItemSequence++;
  const isArray = Array.isArray(_0x158d16?.subItems) && _0x158d16.subItems.length > 0;
  const _0x5bd65c = isArray ? "" : getPromptPresetThumbSrc(_0x158d16);
  if (_0x5bd65c) {
    element.classList.add("has-cover-preview");
    element.dataset.coverSrc = _0x5bd65c;
    _preloadSlashCoverPreviewSrc(_0x5bd65c);
  }
  if (!isArray && _isSelectableSlashPreset(_0x158d16)) {
    element.classList.add("has-trigger-badge");
  }
  const element2 = document.createElement("div");
  element2.className = "preset-slash-title-wrap";
  const element3 = document.createElement("div");
  element3.className = "preset-slash-title";
  if (_0x158d16.icon) {
    _appendPresetIcon(element3, _0x158d16.icon);
  }
  element3.appendChild(document.createTextNode(_0x158d16.title || ""));
  if (isArray) {
    const element4 = document.createElement("span");
    element4.className = "preset-slash-title-arrow";
    element4.textContent = ">";
    element3.appendChild(element4);
  }
  const element4 = document.createElement("div");
  element4.className = "preset-slash-desc";
  element4.textContent = _0x158d16.desc || _0x158d16.template || "";
  element2.appendChild(element3);
  element2.appendChild(element4);
  element.appendChild(element2);
  if (!isArray && _isSelectableSlashPreset(_0x158d16)) {
    _appendSlashPresetTriggerBadge(element, _0x158d16);
  }
  if (isArray) {
    const _0x282828 = _createSlashSubmenu({
      parentItem: element,
      items: _0x158d16.subItems,
      promptEl: _0x4e3797,
      nodeId: _0x32d430,
      range: _0xb84cc2,
      selection: _0x3024c1,
      onGenerate: _0x15e466,
      onPromptCommit: _0x37601d
    });
    element.addEventListener("mouseenter", () => {
      _hideSlashCoverPreview();
      _openSlashSubmenu(element, _0x282828);
    });
    element.addEventListener("mouseleave", () => {
      _scheduleSlashSubmenuClose(_0x282828);
    });
    element.addEventListener("mousedown", event_2d0a2b => {
      event_2d0a2b.preventDefault();
      event_2d0a2b.stopPropagation();
    });
    return element;
  }
  element.addEventListener("mouseenter", () => {
    _activateSlashItem(element);
    _showSlashCoverPreviewForItem(_0x2314cf, element);
  });
  element.addEventListener("mouseleave", () => {
    _hideSlashCoverPreview(_0x2314cf);
  });
  element.addEventListener("mousedown", event_36c9ce => {
    event_36c9ce.preventDefault();
    event_36c9ce.stopPropagation();
    _selectPromptPreset({
      promptEl: _0x4e3797,
      nodeId: _0x32d430,
      preset: _0x158d16,
      range: _0xb84cc2,
      selection: _0x3024c1,
      onGenerate: _0x15e466,
      onPromptCommit: _0x37601d
    });
  });
  return element;
}
function _createSlashSubmenu({
  parentItem: _0x4b9134,
  items: _0x5abcc1,
  promptEl: _0x1c24ea,
  nodeId: _0x230d5a,
  range: _0x5de353,
  selection: _0x314443,
  onGenerate: _0x3937d1,
  onPromptCommit: _0x6f9f5f
}) {
  const element = document.createElement("div");
  element.className = "preset-slash-submenu";
  element.dataset.parentItem = _0x4b9134.dataset.itemId;
  const element2 = document.createElement("div");
  element2.className = "preset-slash-submenu-list";
  element.appendChild(element2);
  element2.addEventListener("scroll", _syncOpenSlashSubmenus, {
    passive: true
  });
  document.body.appendChild(element);
  (Array.isArray(_0x5abcc1) ? _0x5abcc1 : []).forEach(_0x12bb8d => {
    element2.appendChild(_createSlashSubmenuItem({
      submenu: element,
      sub: _0x12bb8d,
      promptEl: _0x1c24ea,
      nodeId: _0x230d5a,
      range: _0x5de353,
      selection: _0x314443,
      onGenerate: _0x3937d1,
      onPromptCommit: _0x6f9f5f
    }));
  });
  _bindSlashSubmenuHover(element);
  return element;
}
function _isSlashNodeConnected(_0x564260) {
  if (!_0x564260) {
    return false;
  }
  if (_0x564260.isConnected === true) {
    return true;
  }
  if (typeof document === "undefined") {
    return true;
  }
  if (typeof document.body?.contains === "function") {
    return document.body.contains(_0x564260);
  } else {
    return true;
  }
}
function _clearSlashOutsideDocClick() {
  if (_slashOutsideDocClickTimer) {
    clearTimeout(_slashOutsideDocClickTimer);
    _slashOutsideDocClickTimer = 0;
  }
  if (_slashOutsideDocClick && typeof document !== "undefined") {
    document.removeEventListener?.("mousedown", _slashOutsideDocClick);
  }
  _slashOutsideDocClick = null;
}
function _cleanupSlashMenuLifecycle() {
  const onOpenChange = _slashPositionState?.onOpenChange;
  _clearSlashOutsideDocClick();
  if (_slashViewportUnsubscribe) {
    _slashViewportUnsubscribe();
    _slashViewportUnsubscribe = null;
  }
  _slashPositionState = null;
  onOpenChange?.(false);
}
function _getSlashAnchorRect(element_b82107) {
  if (!element_b82107 || typeof element_b82107.getBoundingClientRect !== "function" || !_isSlashNodeConnected(element_b82107)) {
    return null;
  }
  return element_b82107.getBoundingClientRect();
}
function _positionSlashSubmenu(element_562dac, element_24ec70) {
  if (!element_562dac || !element_24ec70 || typeof element_562dac.getBoundingClientRect !== "function") {
    return;
  }
  const boundingClientRect = element_562dac.getBoundingClientRect();
  const innerWidth = window.innerWidth || document.documentElement?.clientWidth || 0;
  const offsetWidth = element_24ec70.offsetWidth || element_24ec70.getBoundingClientRect?.().width || 280;
  let _0x479ac5 = boundingClientRect.right + 6;
  if (innerWidth > 0 && _0x479ac5 + offsetWidth + 8 > innerWidth) {
    _0x479ac5 = boundingClientRect.left - offsetWidth - 6;
  }
  element_24ec70.style.left = Math.max(8, _0x479ac5) + "px";
  const innerHeight = window.innerHeight || document.documentElement?.clientHeight || 0;
  const offsetHeight = element_24ec70.offsetHeight || element_24ec70.getBoundingClientRect?.().height || 0;
  let top = boundingClientRect.top;
  if (innerHeight > 0 && offsetHeight > 0) {
    top = Math.min(top, innerHeight - offsetHeight - 8);
    top = Math.max(8, top);
  }
  element_24ec70.style.top = top + "px";
  const _0x44a267 = element_24ec70.querySelector?.(".preset-slash-item.active.has-cover-preview");
  if (_0x44a267) {
    _showSlashCoverPreviewForItem(element_24ec70, _0x44a267);
  }
}
function _syncOpenSlashSubmenus() {
  if (!_slashPositionState?.menu && !_slashMenuEl) {
    return;
  }
  document.querySelectorAll?.(".preset-slash-submenu").forEach(element_3d2d3f => {
    if (!element_3d2d3f.classList?.contains("open")) {
      return;
    }
    const parentItem = element_3d2d3f.dataset?.parentItem || "";
    if (!parentItem) {
      return;
    }
    const _0xa3f520 = _findSlashItemById(parentItem);
    _positionSlashSubmenu(_0xa3f520, element_3d2d3f);
  });
}
function _positionSlashMenu() {
  const _0x2ef23e = _slashPositionState;
  const menu = _0x2ef23e?.menu;
  if (!_0x2ef23e || !menu || !menu.classList?.contains("open")) {
    return;
  }
  const _0x20e3ad = _getSlashAnchorRect(_0x2ef23e.anchorEl);
  if (!_0x20e3ad) {
    closeSlashMenu();
    return;
  }
  const scrollTop = menu.scrollTop;
  menu.style.maxHeight = "";
  const offsetHeight = menu.offsetHeight || _0x2ef23e.menuHeight || 280;
  _0x2ef23e.menuHeight = offsetHeight;
  menu.style.visibility = "visible";
  const innerWidth = window.innerWidth || document.documentElement?.clientWidth || 0;
  const innerHeight = window.innerHeight || document.documentElement?.clientHeight || 0;
  if (_0x2ef23e.placement === "expanded-panel") {
    const _0x590271 = _getSlashAnchorRect(_0x2ef23e.containerEl);
    if (!_0x590271) {
      closeSlashMenu();
      return;
    }
    const _0x39190d = innerWidth <= 800 || _0x590271.width < 760;
    menu.classList.toggle("is-bottom-sheet", _0x39190d);
    menu.style.width = _0x39190d ? Math.max(0, _0x590271.width - 24) + "px" : "";
    const offsetWidth = menu.offsetWidth || Math.min(340, _0x590271.width - 24);
    const _0x2a71f3 = _0x39190d ? _0x590271.left + 12 : _0x590271.right - offsetWidth - 16;
    const _0x4e3e85 = _0x39190d ? _0x590271.top + Math.max(64, _0x590271.height * 0.48) : _0x590271.top + 52;
    const _0x18dd4a = _0x590271.bottom - (_0x39190d ? 68 : 76);
    const _0x2c30fc = Math.max(80, _0x18dd4a - _0x4e3e85);
    menu.style.left = Math.max(8, _0x2a71f3) + "px";
    menu.style.top = Math.max(8, _0x4e3e85) + "px";
    menu.style.height = _0x2c30fc + "px";
    menu.style.maxHeight = _0x2c30fc + "px";
    menu.style.transformOrigin = _0x39190d ? "bottom center" : "top right";
    menu.scrollTop = scrollTop;
    _syncOpenSlashSubmenus();
    return;
  }
  menu.classList.remove("is-bottom-sheet");
  menu.style.width = "";
  menu.style.height = "";
  const offsetWidth = menu.offsetWidth || 280;
  const _0x253d79 = _0x2ef23e.placement === "above-end";
  const _0x277944 = _0x253d79 ? _0x20e3ad.right - offsetWidth : _0x20e3ad.left;
  const _0x3810d2 = innerWidth > 0 ? innerWidth - offsetWidth - 8 : _0x277944;
  const _0x17f85b = Math.max(0, _0x20e3ad.top - 16);
  const _0x3e3245 = Math.max(0, innerHeight - _0x20e3ad.bottom - 16);
  const _0x2ff119 = offsetHeight <= _0x17f85b || offsetHeight > _0x3e3245 && _0x17f85b >= _0x3e3245;
  menu.style.maxHeight = (_0x2ff119 ? _0x17f85b : _0x3e3245) + "px";
  menu.scrollTop = scrollTop;
  const _0x2ca4e7 = Math.min(menu.offsetHeight || offsetHeight, _0x2ff119 ? _0x17f85b : _0x3e3245);
  menu.style.left = Math.max(8, Math.min(_0x277944, _0x3810d2)) + "px";
  menu.style.top = (_0x2ff119 ? Math.max(8, _0x20e3ad.top - _0x2ca4e7 - 8) : _0x20e3ad.bottom + 8) + "px";
  menu.style.transformOrigin = (_0x2ff119 ? "bottom" : "top") + " " + (_0x253d79 ? "right" : "left");
  _syncOpenSlashSubmenus();
}
function _watchSlashViewport() {
  if (_slashViewportUnsubscribe) {
    _slashViewportUnsubscribe();
  }
  const _0x2d6fd0 = AppStoreDefault.subscribeSelector?.(_0x21ff92 => _0x21ff92.viewport, () => _positionSlashMenu());
  const menu = _slashPositionState?.menu;
  menu?.addEventListener?.("scroll", _syncOpenSlashSubmenus, {
    passive: true
  });
  globalThis.window?.addEventListener?.("resize", _positionSlashMenu);
  _slashViewportUnsubscribe = () => {
    _0x2d6fd0?.();
    menu?.removeEventListener?.("scroll", _syncOpenSlashSubmenus);
    globalThis.window?.removeEventListener?.("resize", _positionSlashMenu);
  };
}
function _bindSlashOutsideDocClick(_0x2d4b1d) {
  _clearSlashOutsideDocClick();
  _slashOutsideDocClick = _0x341451 => {
    const _0x46a8e3 = Array.from(document.querySelectorAll?.(".preset-slash-submenu") || []).some(_0x1ec5c3 => _0x1ec5c3.contains?.(_0x341451.target));
    if (!_0x2d4b1d.contains(_0x341451.target) && !_0x46a8e3) {
      closeSlashMenu();
    }
  };
  _slashOutsideDocClickTimer = setTimeout(() => {
    _slashOutsideDocClickTimer = 0;
    if (_slashOutsideDocClick) {
      document.addEventListener?.("mousedown", _slashOutsideDocClick);
    }
  }, 10);
}
export function closeSlashMenu() {
  _cleanupSlashMenuLifecycle();
  _clearAllSlashSubmenuHideTimers();
  if (typeof document === "undefined") {
    resetSubMenuState();
    return;
  }
  const slashMenu = getSlashMenu();
  slashMenu.classList.remove("open");
  document.querySelectorAll(".preset-slash-submenu").forEach(_0x36378f => _0x36378f.remove());
  _removeSlashCoverPreview();
  _slashCoverPreloadCache.clear();
  slashMenu.replaceChildren();
  resetSubMenuState();
}
function _removeSlashTriggerText(_0x4e762c, _0x5ea4df) {
  const startContainer = _0x4e762c?.startContainer;
  if (!startContainer || startContainer.nodeType !== Node.TEXT_NODE) {
    return;
  }
  const textContent = startContainer.textContent;
  const startOffset = _0x4e762c.startOffset;
  const _0xd886d6 = Math.max(textContent.lastIndexOf("/", startOffset - 1), textContent.lastIndexOf("／", startOffset - 1));
  if (_0xd886d6 === -1) {
    return;
  }
  startContainer.textContent = textContent.substring(0, _0xd886d6) + textContent.substring(startOffset);
  _0x4e762c.setStart(startContainer, _0xd886d6);
  _0x4e762c.setEnd(startContainer, _0xd886d6);
  _0x5ea4df.removeAllRanges();
  _0x5ea4df.addRange(_0x4e762c);
}
function _selectPromptPreset({
  promptEl: element_569d0b,
  nodeId: _0x2d8946,
  preset: _0x5e3d3a,
  range: _0x47d7a5,
  selection: _0x2f3a2e,
  onGenerate: _0x2b8626,
  onPromptCommit: _0x4c282f
}) {
  closeSlashMenu();
  _removeSlashTriggerText(_0x47d7a5, _0x2f3a2e);
  element_569d0b.querySelectorAll(".preset-pill").forEach(_0x4d2b2e => _0x4d2b2e.remove());
  const _0xf02dbd = sanitizePromptHtml(element_569d0b.innerHTML);
  if (typeof _0x4c282f === "function") {
    _0x4c282f(_0xf02dbd);
  } else {
    AppStoreDefault.updateNodeData(_0x2d8946, {
      prompt: _0xf02dbd
    });
  }
  setTimeout(() => {
    _0x2b8626?.(_0x5e3d3a?.template, {
      insertPrompt: shouldInsertPromptForPreset(_0x5e3d3a)
    });
  }, 50);
}
export function checkSlashTrigger(_0x299108, {
  promptEl: _0x87fbb2,
  nodeType: _0x5ac8e5,
  nodeId: _0x301904,
  onGenerate: _0x3b1af1,
  explicit = false,
  anchorEl = null,
  containerEl = null,
  placement = "auto-start",
  onOpenChange: _0x59aa4e,
  onPromptCommit: _0x417576
}) {
  const _0x26d94c = {
    promptEl: _0x87fbb2,
    nodeType: _0x5ac8e5,
    nodeId: _0x301904,
    onGenerate: _0x3b1af1,
    explicit: explicit,
    anchorEl: anchorEl,
    containerEl: containerEl,
    placement: placement,
    onOpenChange: _0x59aa4e,
    onPromptCommit: _0x417576
  };
  if (deferPromptTriggerUntilCompositionEnd({
    event: _0x299108,
    promptEl: _0x87fbb2,
    triggerKey: "slash",
    onCompositionEnd: () => checkSlashTrigger({}, _0x26d94c)
  })) {
    return;
  }
  if (shouldSkipPromptTriggerForBulkInput(_0x299108)) {
    closeSlashMenu();
    return;
  }
  let _0x519a3e = null;
  let _0x512833 = null;
  if (!explicit) {
    _0x519a3e = window.getSelection();
    if (!_0x519a3e.rangeCount) {
      return;
    }
    _0x512833 = _0x519a3e.getRangeAt(0);
    if (_0x512833.startContainer.nodeType !== Node.TEXT_NODE) {
      closeSlashMenu();
      return;
    }
    const _0x101545 = _0x512833.startContainer.textContent.slice(0, _0x512833.startOffset);
    const _0x4d8097 = Math.max(_0x101545.lastIndexOf("/"), _0x101545.lastIndexOf("／"));
    if (_0x4d8097 === -1 || _0x4d8097 !== _0x101545.length - 1) {
      closeSlashMenu();
      return;
    }
  }
  const slashPromptPresetEntries = getSlashPromptPresetEntries(_0x5ac8e5);
  const slashMenu = getSlashMenu();
  _cleanupSlashMenuLifecycle();
  _clearAllSlashSubmenuHideTimers();
  _slashNestedItemSequence = 0;
  document.querySelectorAll(".preset-slash-submenu").forEach(_0x5c4f17 => _0x5c4f17.remove());
  slashMenu.replaceChildren();
  if (slashPromptPresetEntries.length > 0) {
    const element = document.createElement("div");
    element.className = "preset-slash-header";
    element.textContent = placement === "expanded-panel" ? getPromptPresetCollectionLabel(_0x5ac8e5) : slashMenuText("header");
    slashMenu.appendChild(element);
  }
  slashPromptPresetEntries.forEach((_0x30fc17, _0x32c882) => {
    const element = document.createElement("div");
    element.className = "preset-slash-item has-desc" + (_0x32c882 === 0 ? " active" : "");
    const _0x20bc0f = "slash-item-" + _0x32c882;
    element.dataset.itemId = _0x20bc0f;
    const element2 = document.createElement("div");
    element2.className = "preset-slash-title-wrap";
    const element3 = document.createElement("div");
    element3.className = "preset-slash-title";
    if (_0x30fc17.icon) {
      _appendPresetIcon(element3, _0x30fc17.icon);
    }
    element3.appendChild(document.createTextNode(_0x30fc17.title || ""));
    if (_0x30fc17.subItems) {
      const element4 = document.createElement("span");
      element4.className = "preset-slash-title-arrow";
      element4.textContent = ">";
      element3.appendChild(element4);
    }
    const element4 = document.createElement("div");
    element4.className = "preset-slash-desc";
    element4.textContent = _0x30fc17.desc || _0x30fc17.template || slashMenuText("subItemsDesc");
    element2.appendChild(element3);
    element2.appendChild(element4);
    element.appendChild(element2);
    if (_0x30fc17.subItems && _0x30fc17.subItems.length > 0) {
      element.style.overflow = "visible";
      const _0x5984ef = _createSlashSubmenu({
        parentItem: element,
        items: _0x30fc17.subItems,
        promptEl: _0x87fbb2,
        nodeId: _0x301904,
        range: _0x512833,
        selection: _0x519a3e,
        onGenerate: _0x3b1af1,
        onPromptCommit: _0x417576
      });
      element.addEventListener("mouseenter", () => {
        _hideSlashCoverPreview();
        _openSlashSubmenu(element, _0x5984ef);
      });
      element.addEventListener("mouseleave", () => {
        _scheduleSlashSubmenuClose(_0x5984ef);
      });
      element.addEventListener("mousedown", event_460c90 => {
        event_460c90.preventDefault();
        event_460c90.stopPropagation();
      });
    } else {
      if (_isSelectableSlashPreset(_0x30fc17)) {
        element.classList.add("has-trigger-badge");
        _appendSlashPresetTriggerBadge(element, _0x30fc17);
      }
      element.addEventListener("mouseenter", () => {
        _activateSlashItem(element);
      });
      element.addEventListener("mousedown", event_b9c069 => {
        event_b9c069.preventDefault();
        _selectPromptPreset({
          promptEl: _0x87fbb2,
          nodeId: _0x301904,
          preset: _0x30fc17,
          range: _0x512833,
          selection: _0x519a3e,
          onGenerate: _0x3b1af1,
          onPromptCommit: _0x417576
        });
      });
    }
    slashMenu.appendChild(element);
  });
  if (isPromptPresetNodeTypeSupported(_0x5ac8e5)) {
    const element = document.createElement("div");
    element.className = "preset-slash-item preset-slash-custom has-desc";
    if (slashPromptPresetEntries.length === 0) {
      element.classList.add("preset-slash-custom-first");
    }
    const element2 = document.createElement("div");
    element2.className = "preset-slash-title-wrap";
    const element3 = document.createElement("div");
    element3.className = "preset-slash-title preset-slash-custom-header";
    const element4 = document.createElement("span");
    element4.className = "preset-slash-custom-title";
    element4.textContent = slashMenuText("customTitle");
    const element5 = document.createElement("span");
    element5.className = "preset-slash-badge";
    element5.textContent = slashMenuText("customBadge");
    element3.appendChild(element4);
    element3.appendChild(element5);
    const element6 = document.createElement("div");
    element6.className = "preset-slash-desc";
    element6.textContent = slashMenuText("customDesc");
    element2.appendChild(element3);
    element2.appendChild(element6);
    element.appendChild(element2);
    element.addEventListener("mousedown", event_79f4 => {
      event_79f4.preventDefault();
      closeSlashMenu();
      openCustomPresetsManager({
        nodeType: _0x5ac8e5,
        sourceNodeId: _0x301904
      });
    });
    slashMenu.appendChild(element);
  }
  slashMenu.style.left = "-9999px";
  slashMenu.style.top = "-9999px";
  slashMenu.style.width = "";
  slashMenu.style.height = "";
  slashMenu.classList.toggle("preset-slash-menu--expanded", placement === "expanded-panel");
  slashMenu.classList.remove("is-bottom-sheet");
  slashMenu.classList.add("open");
  slashMenu.style.visibility = "hidden";
  _slashPositionState = {
    menu: slashMenu,
    anchorEl: anchorEl || _0x87fbb2.parentNode || _0x87fbb2,
    containerEl: containerEl,
    placement: ["above-end", "expanded-panel"].includes(placement) ? placement : "auto-start",
    menuHeight: slashMenu.offsetHeight || 280,
    onOpenChange: _0x59aa4e
  };
  _positionSlashMenu();
  _watchSlashViewport();
  _bindSlashOutsideDocClick(slashMenu);
  _0x59aa4e?.(true);
}
export function openPromptPresetMenu(_0x4d90c4 = {}) {
  return checkSlashTrigger({}, {
    ..._0x4d90c4,
    explicit: true
  });
}
function activateSubMenu(_0x5df299, _0x330a18) {
  if (!_0x5df299 || !_0x330a18) {
    return;
  }
  const _0x33a936 = _subMenuState.activeSubmenu ? {
    activeSubmenu: _subMenuState.activeSubmenu,
    parentItem: _subMenuState.parentItem,
    subItems: _subMenuState.subItems,
    subIndex: _subMenuState.subIndex
  } : null;
  const _0x38ae91 = _0x33a936 ? [..._subMenuState.stack, _0x33a936] : [];
  _openSlashSubmenu(_0x5df299, _0x330a18);
  const _0x60e9b7 = _getSlashSubmenuPresetItems(_0x330a18);
  _subMenuState = {
    activeSubmenu: _0x330a18,
    parentItem: _0x5df299,
    subItems: _0x60e9b7,
    subIndex: 0,
    stack: _0x38ae91
  };
  _0x60e9b7.forEach((element_175f05, _0x10d31c) => element_175f05.classList.toggle("active", _0x10d31c === 0));
  if (_0x60e9b7[0]) {
    _0x60e9b7[0].scrollIntoView({
      block: "nearest"
    });
  }
  _showSlashCoverPreviewForItem(_0x330a18, _0x60e9b7[0]);
}
function deactivateSubMenu() {
  if (!_subMenuState.activeSubmenu) {
    return;
  }
  const parentItem = _subMenuState.parentItem;
  const _0x40ce05 = _subMenuState.stack.at(-1) || null;
  const _0x383e9b = _subMenuState.stack.slice(0, -1);
  _closeSlashSubmenuBranch(_subMenuState.activeSubmenu);
  if (_0x40ce05) {
    _subMenuState = {
      ..._0x40ce05,
      stack: _0x383e9b
    };
    _0x40ce05.subItems.forEach((element_339b43, _0x18858a) => element_339b43.classList.toggle("active", _0x18858a === _0x40ce05.subIndex));
    _0x40ce05.subItems[_0x40ce05.subIndex]?.scrollIntoView?.({
      block: "nearest"
    });
    _showSlashCoverPreviewForItem(_0x40ce05.activeSubmenu, _0x40ce05.subItems[_0x40ce05.subIndex]);
    return;
  }
  _activateSlashItem(parentItem);
  resetSubMenuState();
}
export function handleSlashKeyboardNavigation(event) {
  const slashMenu = getSlashMenu();
  if (!slashMenu.classList.contains("open")) {
    return false;
  }
  if (_subMenuState.activeSubmenu) {
    const {
      subItems: subItems,
      subIndex: subIndex
    } = _subMenuState;
    if (event.key === "ArrowLeft") {
      event.preventDefault();
      deactivateSubMenu();
      return true;
    }
    if (event.key === "ArrowDown") {
      event.preventDefault();
      const _0x56d98a = subIndex < subItems.length - 1 ? subIndex + 1 : 0;
      _subMenuState.subIndex = _0x56d98a;
      subItems.forEach((element_5e3473, _0x5ddc11) => element_5e3473.classList.toggle("active", _0x5ddc11 === _0x56d98a));
      if (subItems[_0x56d98a]) {
        subItems[_0x56d98a].scrollIntoView({
          block: "nearest"
        });
      }
      _showSlashCoverPreviewForItem(_subMenuState.activeSubmenu, subItems[_0x56d98a]);
      return true;
    }
    if (event.key === "ArrowUp") {
      event.preventDefault();
      const _0x1a9090 = subIndex > 0 ? subIndex - 1 : subItems.length - 1;
      _subMenuState.subIndex = _0x1a9090;
      subItems.forEach((element_14452a, _0x1a565e) => element_14452a.classList.toggle("active", _0x1a565e === _0x1a9090));
      if (subItems[_0x1a9090]) {
        subItems[_0x1a9090].scrollIntoView({
          block: "nearest"
        });
      }
      _showSlashCoverPreviewForItem(_subMenuState.activeSubmenu, subItems[_0x1a9090]);
      return true;
    }
    if (event.key === "ArrowRight") {
      event.preventDefault();
      const _0xf7c1c4 = subItems[subIndex];
      const _0x5d72bb = _getSlashChildSubmenu(_0xf7c1c4);
      if (_0x5d72bb) {
        activateSubMenu(_0xf7c1c4, _0x5d72bb);
      }
      return true;
    }
    if (event.key === "Enter") {
      event.preventDefault();
      if (subIndex >= 0 && subItems[subIndex]) {
        const _0x51fdb7 = subItems[subIndex];
        const _0x25d18d = _getSlashChildSubmenu(_0x51fdb7);
        if (_0x25d18d) {
          activateSubMenu(_0x51fdb7, _0x25d18d);
          return true;
        }
        _0x51fdb7.dispatchEvent(new MouseEvent("mousedown"));
      }
      resetSubMenuState();
      return true;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      deactivateSubMenu();
      return true;
    }
    return false;
  }
  const _0x278580 = Array.from(slashMenu.children).filter(element_102339 => element_102339.classList && element_102339.classList.contains("preset-slash-item"));
  let index = _0x278580.findIndex(element_5c1d8d => element_5c1d8d.classList.contains("active"));
  if (event.key === "ArrowDown") {
    event.preventDefault();
    index = index < _0x278580.length - 1 ? index + 1 : 0;
    _0x278580.forEach((element_2f8015, _0x5c6c5d) => element_2f8015.classList.toggle("active", _0x5c6c5d === index));
    if (_0x278580[index]) {
      _0x278580[index].scrollIntoView({
        block: "nearest"
      });
    }
    return true;
  }
  if (event.key === "ArrowUp") {
    event.preventDefault();
    index = index > 0 ? index - 1 : _0x278580.length - 1;
    _0x278580.forEach((element_176b8e, _0x781bb4) => element_176b8e.classList.toggle("active", _0x781bb4 === index));
    if (_0x278580[index]) {
      _0x278580[index].scrollIntoView({
        block: "nearest"
      });
    }
    return true;
  }
  if (event.key === "ArrowRight") {
    event.preventDefault();
    if (index >= 0 && _0x278580[index]) {
      const _0x23c580 = _getSlashChildSubmenu(_0x278580[index]);
      if (_0x23c580) {
        activateSubMenu(_0x278580[index], _0x23c580);
      }
    }
    return true;
  }
  if (event.key === "Enter") {
    event.preventDefault();
    if (index >= 0) {
      const _0x37b722 = _getSlashChildSubmenu(_0x278580[index]);
      if (_0x37b722) {
        activateSubMenu(_0x278580[index], _0x37b722);
      } else {
        _0x278580[index].dispatchEvent(new MouseEvent("mousedown"));
      }
    }
    return true;
  }
  if (event.key === "Escape") {
    event.preventDefault();
    closeSlashMenu();
    return true;
  }
  return false;
}
