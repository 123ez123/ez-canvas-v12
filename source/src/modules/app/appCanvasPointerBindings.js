import { findClosestNode, getViewportScreenCenter, hitTestNode, worldToScreen } from "../../core/math.js";
import { getShortcuts } from "../shortcuts.js";
import { CANVAS_WHEEL_BEHAVIOR_PAN, readCanvasWheelBehavior } from "../settings/canvasControlSettings.js";
const CANVAS_UI_EXCLUSION_SELECTOR = ".header, .sidebar-floating, .canvas-controls-floating, .empty-hint, .fab-btn, .mascot-wrap, .node-add-menu, .minimap-wrapper, [data-ui-stop=\"1\"]";
const CANVAS_PAN_OVERLAY_SELECTOR = ".side-plus-btn";
const ACTIVE_WHITEBOARD_INTERACTION_SELECTOR = ".whiteboard-node-component.is-whiteboard-editing";
function selectVideoInteractionLockState(_0x2eab5d = {}) {
  const videoKeying = _0x2eab5d.videoKeying || null;
  const videoClip = _0x2eab5d.videoClip || null;
  const _0x4a29cf = videoKeying?.active ? videoKeying : videoClip?.active ? videoClip : null;
  return {
    active: !!_0x4a29cf?.active,
    nodeId: _0x4a29cf?.nodeId || null
  };
}
function getInitialState(_0x17bdb0) {
  if (typeof _0x17bdb0?.getState === "function") {
    return _0x17bdb0.getState() || {};
  }
  return {};
}
function subscribeSelectorOrPrime(_0x17da85, _0x25f3d5, _0x2cc8e0) {
  if (typeof _0x17da85?.subscribeSelector === "function") {
    return _0x17da85.subscribeSelector(_0x25f3d5, _0x2cc8e0);
  }
  _0x2cc8e0(_0x25f3d5(getInitialState(_0x17da85)));
  return () => {};
}
function subscribeRawOrPrime(_0x47d88a, _0x477b6e) {
  if (typeof _0x47d88a?.subscribeRaw === "function") {
    return _0x47d88a.subscribeRaw(_0x477b6e);
  }
  _0x477b6e(getInitialState(_0x47d88a));
  return () => {};
}
function getRequiredInteractionFunction(_0x328692, _0x436c6b) {
  const _0x415cf4 = _0x328692?.[_0x436c6b];
  if (typeof _0x415cf4 !== "function") {
    throw new TypeError("[appCanvasPointerBindings] missing interaction." + _0x436c6b);
  }
  return _0x415cf4;
}
export function createCanvasPointerStateCache({
  graphStore: _0x2392f0,
  uiStore: _0x493393
} = {}) {
  const _0x5b830d = {
    nodes: {},
    videoInteractionLock: null,
    pickerVisible: false,
    annotateActive: false
  };
  const _0x421770 = [subscribeRawOrPrime(_0x2392f0, _0x4d7629 => {
    _0x5b830d.nodes = _0x4d7629?.nodes || {};
  }), subscribeSelectorOrPrime(_0x493393, selectVideoInteractionLockState, _0x494b5e => {
    _0x5b830d.videoInteractionLock = _0x494b5e?.active ? _0x494b5e : null;
  }), subscribeSelectorOrPrime(_0x493393, _0xaaf942 => !!_0xaaf942.picker?.visible, _0xfbe4e => {
    _0x5b830d.pickerVisible = !!_0xfbe4e;
  }), subscribeSelectorOrPrime(_0x493393, _0x3be281 => !!_0x3be281.annotate?.active, _0x18cff6 => {
    _0x5b830d.annotateActive = !!_0x18cff6;
  })];
  return {
    cache: _0x5b830d,
    dispose() {
      _0x421770.forEach(_0x42d497 => _0x42d497?.());
    }
  };
}
function isVideoInteractionLocked(_0x4fae29) {
  return !!_0x4fae29.videoInteractionLock?.active;
}
function isPanoramaEditing(_0x300755) {
  const _0x388831 = _0x300755?.type === "panorama-360" ? _0x300755?.panorama360Node : _0x300755?.sceneNode;
  return (_0x300755?.type === "panorama-scene" || _0x300755?.type === "panorama-360") && _0x300755?.isCollapsed !== true && _0x388831?.ui?.isEditing === true;
}
function blurActiveEditableForCanvasPointer(element_20f7a6, _0x15dfc4) {
  if (!element_20f7a6) {
    return;
  }
  if (element_20f7a6.closest?.("input, textarea, [contenteditable='true']")) {
    return;
  }
  const activeElement = _0x15dfc4?.activeElement;
  if (!activeElement) {
    return;
  }
  const _0x5bc4da = activeElement.tagName === "INPUT" || activeElement.tagName === "TEXTAREA" || activeElement.contentEditable === "true";
  if (_0x5bc4da && typeof activeElement.blur === "function") {
    activeElement.blur();
  }
}
function isScrollableTextEditWheel(_0xeee2a9, _0x3863c9) {
  const _0x11fa5e = _0xeee2a9?.closest?.(".source-text-content");
  if (!_0x11fa5e || _0x3863c9?.activeElement !== _0x11fa5e) {
    return false;
  }
  return _0x11fa5e.scrollHeight > _0x11fa5e.clientHeight;
}
function getWheelDeltaScale(_0x363463, _0x1a24be) {
  if (_0x363463 === 1) {
    return 16;
  }
  if (_0x363463 === 2) {
    return Math.max(1, Number(_0x1a24be) || 800);
  }
  return 1;
}
function normalizeWheelDelta(_0x57dc8f, _0x7bf5d, _0x4a76b7) {
  const _0x4736da = Number(_0x57dc8f);
  if (!Number.isFinite(_0x4736da)) {
    return 0;
  }
  return _0x4736da * getWheelDeltaScale(_0x7bf5d, _0x4a76b7);
}
export function resolveCanvasWheelGesture(_0x495eb0, _0x3fd4b5 = readCanvasWheelBehavior(), node = {}) {
  const _0x255597 = _0x3fd4b5 === CANVAS_WHEEL_BEHAVIOR_PAN ? "pan" : "zoom";
  const _0x5566c6 = Number(_0x495eb0?.deltaMode) || 0;
  const _0x3cb5b9 = Number(_0x495eb0?.deltaX) || 0;
  const _0xea5823 = Number(_0x495eb0?.deltaY) || 0;
  if (_0x255597 !== "pan" || _0x495eb0?.ctrlKey || _0x495eb0?.metaKey) {
    const _0xb5c457 = _0xea5823 || _0x3cb5b9;
    return {
      type: "zoom",
      deltaY: normalizeWheelDelta(_0xb5c457, _0x5566c6, _0xea5823 ? node.height : node.width)
    };
  }
  if (_0x495eb0?.shiftKey) {
    const _0x263211 = _0x3cb5b9 || _0xea5823;
    return {
      type: "pan",
      deltaX: normalizeWheelDelta(_0x263211, _0x5566c6, node.width),
      deltaY: 0
    };
  }
  return {
    type: "pan",
    deltaX: normalizeWheelDelta(_0x3cb5b9, _0x5566c6, node.width),
    deltaY: normalizeWheelDelta(_0xea5823, _0x5566c6, node.height)
  };
}
function getElementComputedStyle(_0x4c5d14, _0x2136d5) {
  const getComputedStyle = _0x4c5d14?.ownerDocument?.defaultView?.getComputedStyle || _0x2136d5?.getComputedStyle;
  if (typeof getComputedStyle !== "function") {
    return null;
  }
  try {
    return getComputedStyle.call(_0x4c5d14?.ownerDocument?.defaultView || _0x2136d5, _0x4c5d14);
  } catch {
    return null;
  }
}
function isScrollableOverflowValue(_0x55bc53) {
  return _0x55bc53 === "auto" || _0x55bc53 === "scroll" || _0x55bc53 === "overlay";
}
export function findScrollableWheelAncestor(_0x5c3966, _0x4c1387, _0x2a6794) {
  let _0x3d9876 = _0x5c3966?.nodeType === 3 ? _0x5c3966.parentElement : _0x5c3966;
  while (_0x3d9876 && _0x3d9876 !== _0x4c1387) {
    const _0x59d265 = Number(_0x3d9876.scrollHeight) > Number(_0x3d9876.clientHeight);
    const _0x5b4fd2 = Number(_0x3d9876.scrollWidth) > Number(_0x3d9876.clientWidth);
    if (_0x5b4fd2 || _0x59d265) {
      const elementComputedStyle = getElementComputedStyle(_0x3d9876, _0x2a6794);
      const overflow = elementComputedStyle?.overflow;
      const isScrollableOverflowValue2 = _0x59d265 && (isScrollableOverflowValue(elementComputedStyle?.overflowY) || isScrollableOverflowValue(overflow));
      const isScrollableOverflowValue3 = _0x5b4fd2 && (isScrollableOverflowValue(elementComputedStyle?.overflowX) || isScrollableOverflowValue(overflow));
      if (isScrollableOverflowValue3 || isScrollableOverflowValue2) {
        return _0x3d9876;
      }
    }
    _0x3d9876 = _0x3d9876.parentElement || null;
  }
  return null;
}
function isCanvasPanSurfaceTarget(element_2f361d, _0x1a4e83) {
  if (!element_2f361d || !_0x1a4e83) {
    return false;
  }
  if (_0x1a4e83.contains?.(element_2f361d)) {
    return true;
  }
  return !!element_2f361d.closest?.(CANVAS_PAN_OVERLAY_SELECTOR);
}
function isActiveWhiteboardInteractionTarget(_0x121b69) {
  return !!_0x121b69?.closest?.(ACTIVE_WHITEBOARD_INTERACTION_SELECTOR);
}
function normalizeModifierShortcutToken(_0x2bebc1) {
  const _0x5b348d = String(_0x2bebc1 || "").trim().toLowerCase();
  if (_0x5b348d === "ctrl" || _0x5b348d === "control" || _0x5b348d === "meta") {
    return "Ctrl";
  }
  if (_0x5b348d === "shift") {
    return "Shift";
  }
  if (_0x5b348d === "alt" || _0x5b348d === "option") {
    return "Alt";
  }
  return "";
}
function isPointerModifierShortcutActive(_0x25c638, _0x461cf7, _0x613843) {
  const _0xbbb14d = getShortcuts?.()?.[_0x461cf7]?.keys;
  const _0x2fe360 = Array.isArray(_0xbbb14d) && _0xbbb14d.length > 0 ? _0xbbb14d : [_0x613843];
  if (_0x2fe360.length !== 1) {
    return false;
  }
  const modifierShortcutToken = normalizeModifierShortcutToken(_0x2fe360[0]);
  if (modifierShortcutToken === "Ctrl") {
    return !!_0x25c638?.ctrlKey || !!_0x25c638?.metaKey;
  }
  if (modifierShortcutToken === "Shift") {
    return _0x25c638?.shiftKey === true;
  }
  if (modifierShortcutToken === "Alt") {
    return _0x25c638?.altKey === true;
  }
  return false;
}
function createLastPointerTracker(_0x5ce604, _0x318493 = {}) {
  const viewportScreenCenter = getViewportScreenCenter(_0x318493, Number(_0x5ce604?.innerWidth) || 0, Number(_0x5ce604?.innerHeight) || 0);
  const _0x46f924 = {
    x: viewportScreenCenter.x,
    y: viewportScreenCenter.y
  };
  function _0x1166df() {
    if (!_0x5ce604) {
      return;
    }
    _0x5ce604._lastMx = _0x46f924.x;
    _0x5ce604._lastMy = _0x46f924.y;
  }
  function _0x39ccbc(event) {
    _0x46f924.x = event.clientX;
    _0x46f924.y = event.clientY;
    _0x1166df();
  }
  _0x1166df();
  return {
    updateFromEvent: _0x39ccbc,
    getCursorScreenPosition() {
      return {
        x: _0x46f924.x,
        y: _0x46f924.y
      };
    }
  };
}
export function installAppCanvasPointerBindings({
  graphStore: _0x1eee53,
  uiStore: _0x211e3e,
  wrap: _0x12b104,
  appViewport: _0x50dcb1,
  interaction: _0x477813,
  targetWindow = typeof window === "undefined" ? null : window,
  targetDocument = typeof document === "undefined" ? null : document,
  getCanvasWheelBehavior = readCanvasWheelBehavior
} = {}) {
  const requiredInteractionFunction = getRequiredInteractionFunction(_0x477813, "getDragContext");
  const requiredInteractionFunction2 = getRequiredInteractionFunction(_0x477813, "handlePointerDown");
  const requiredInteractionFunction3 = getRequiredInteractionFunction(_0x477813, "handlePointerMove");
  const requiredInteractionFunction4 = getRequiredInteractionFunction(_0x477813, "handlePointerUp");
  const requiredInteractionFunction5 = getRequiredInteractionFunction(_0x477813, "handleWheel");
  const requiredInteractionFunction6 = getRequiredInteractionFunction(_0x477813, "handleWheelPan");
  const _0x7055f4 = typeof _0x477813?.settleWheelZoom === "function" ? _0x477813.settleWheelZoom : null;
  const _0x477fb1 = typeof _0x477813?.settleWheelPan === "function" ? _0x477813.settleWheelPan : null;
  const requiredInteractionFunction7 = getRequiredInteractionFunction(_0x477813, "initConnectionHandles");
  const requiredInteractionFunction8 = getRequiredInteractionFunction(_0x477813, "initPickConnect");
  const canvasPointerStateCache = createCanvasPointerStateCache({
    graphStore: _0x1eee53,
    uiStore: _0x211e3e
  });
  const {
    cache: cache
  } = canvasPointerStateCache;
  const lastPointerTracker = createLastPointerTracker(targetWindow, _0x1eee53?.getState?.()?.viewport || {});
  const _0x20160e = [];
  let _0x535681 = null;
  let _0x53d8b4 = false;
  function _0x3810f1() {
    return targetDocument?.getElementById?.("v2-wrap") || _0x12b104 || null;
  }
  function _0x188262(element_2793d7, _0x1283f1, _0x111408, _0x3d29d8) {
    if (!element_2793d7 || typeof element_2793d7.addEventListener !== "function") {
      return;
    }
    element_2793d7.addEventListener(_0x1283f1, _0x111408, _0x3d29d8);
    _0x20160e.push(() => element_2793d7.removeEventListener?.(_0x1283f1, _0x111408, _0x3d29d8));
  }
  function _0x342d9f() {
    const _0x49745a = requiredInteractionFunction();
    return _0x535681 != null || !!_0x49745a?.isPanning || !!_0x49745a?.isDragging || !!_0x49745a?.isConnecting || !!_0x49745a?.isBoxSelecting || !!_0x49745a?.isDraggingCell;
  }
  function _0x21fecf(event, _0x2e511d) {
    const canvasWheelGesture = resolveCanvasWheelGesture(event, getCanvasWheelBehavior?.(), {
      width: Number(targetWindow?.innerWidth) || 0,
      height: Number(targetWindow?.innerHeight) || 0
    });
    const _0xad1dfd = canvasWheelGesture.type === "zoom" ? canvasWheelGesture.deltaY !== 0 : canvasWheelGesture.deltaX !== 0 || canvasWheelGesture.deltaY !== 0;
    if (!_0xad1dfd) {
      return false;
    }
    event.preventDefault();
    event.__aiCanvasWheelHandled = true;
    if (isVideoInteractionLocked(cache)) {
      return true;
    }
    if (canvasWheelGesture.type === "zoom") {
      _0x477fb1?.();
      _0x50dcb1?.clearTrackedFocus?.("wheel-zoom");
      requiredInteractionFunction5(event.clientX, event.clientY, canvasWheelGesture.deltaY, _0x2e511d);
    } else {
      _0x7055f4?.();
      _0x50dcb1?.clearTrackedFocus?.("wheel-pan");
      requiredInteractionFunction6(canvasWheelGesture.deltaX, canvasWheelGesture.deltaY, _0x2e511d);
    }
    return true;
  }
  if (targetWindow) {
    targetWindow._mathImports = {
      findClosestNode: findClosestNode,
      worldToScreen: worldToScreen,
      hitTestNode: hitTestNode
    };
  }
  const _0x80436 = _0x3810f1();
  requiredInteractionFunction8(_0x80436);
  requiredInteractionFunction7(_0x80436);
  _0x188262(targetWindow, "pointerdown", event => {
    if (event.button === 0 || event.button === 1 || event.button === 2) {
      _0x7055f4?.();
      _0x477fb1?.();
    }
    const _0xda1e1b = _0x3810f1();
    if (!isCanvasPanSurfaceTarget(event.target, _0xda1e1b)) {
      return;
    }
    if (isActiveWhiteboardInteractionTarget(event.target)) {
      if (event.button === 0 || event.button === 1) {
        _0x50dcb1?.clearTrackedFocus?.("whiteboard-geometry-start");
      }
      return;
    }
    const element_5ebc19 = event.target?.closest?.(".panorama-scene-viewport");
    if (element_5ebc19) {
      const _0x249180 = element_5ebc19.closest(".v2-node");
      const id = _0x249180?.id || "";
      const _0x57a9af = id ? cache.nodes?.[id] : null;
      if (isPanoramaEditing(_0x57a9af)) {
        return;
      }
    }
    const videoInteractionLock = cache.videoInteractionLock;
    if (videoInteractionLock?.active) {
      const _0x3b6b1f = videoInteractionLock.nodeId ? targetDocument?.getElementById?.(videoInteractionLock.nodeId) : null;
      if (_0x3b6b1f && _0x3b6b1f.contains(event.target)) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      return;
    }
    const _spaceHeld = event.button === 1 || targetWindow?._spaceHeld && event.button === 0;
    if (!_spaceHeld) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x50dcb1?.clearTrackedFocus?.("pan-start");
    if (targetWindow?._spaceHeld) {
      _0xda1e1b.style.cursor = "var(--grab-cursor)";
    }
    const _0x51f0bf = requiredInteractionFunction();
    const _0xafbb2c = !!_0x51f0bf?.isDragging;
    try {
      _0xda1e1b.setPointerCapture(event.pointerId);
      _0x535681 = event.pointerId;
    } catch {}
    if (!_0xafbb2c) {
      requiredInteractionFunction2(event.clientX, event.clientY, true, false, event);
    }
  }, {
    capture: true
  });
  _0x188262(_0x12b104, "pointerdown", event => {
    lastPointerTracker.updateFromEvent(event);
    if (isActiveWhiteboardInteractionTarget(event.target)) {
      return;
    }
    const _0x3c46b4 = event.target?.closest?.(CANVAS_UI_EXCLUSION_SELECTOR);
    if (_0x3c46b4) {
      return;
    }
    blurActiveEditableForCanvasPointer(event.target, targetDocument);
    _0x211e3e?.hideContextMenu?.();
    const videoInteractionLock = cache.videoInteractionLock;
    if (videoInteractionLock?.active) {
      const _0x1ec08e = videoInteractionLock.nodeId ? targetDocument?.getElementById?.(videoInteractionLock.nodeId) : null;
      if (!_0x1ec08e || !_0x1ec08e.contains(event.target)) {
        return;
      }
      return;
    }
    const isPointerModifierShortcutActive2 = isPointerModifierShortcutActive(event, "duplicate-with-edges", "Alt") && !targetWindow?._spaceHeld;
    if (cache.pickerVisible) {
      _0x211e3e?.hidePicker?.();
      return;
    }
    if (event.button === 0 || event.button === 1) {
      _0x50dcb1?.clearTrackedFocus?.("canvas-geometry-start");
    }
    requiredInteractionFunction2(event.clientX, event.clientY, false, isPointerModifierShortcutActive2, event);
    if (_0x535681 != null) {
      return;
    }
    const _0x1ec748 = requiredInteractionFunction();
    if (_0x1ec748.isPanning) {
      _0x50dcb1?.clearTrackedFocus?.("pan-start");
    }
    if (_0x1ec748.isPanning || _0x1ec748.isConnecting || _0x1ec748.isBoxSelecting || _0x1ec748.isDraggingCell) {
      try {
        _0x12b104.setPointerCapture(event.pointerId);
        _0x535681 = event.pointerId;
      } catch {}
    }
  });
  _0x188262(_0x12b104, "dblclick", () => {});
  _0x188262(_0x12b104, "pointermove", event => {
    lastPointerTracker.updateFromEvent(event);
    if (isActiveWhiteboardInteractionTarget(event.target) && !_0x342d9f()) {
      return;
    }
    if (isVideoInteractionLocked(cache)) {
      return;
    }
    if (_0x53d8b4 && requiredInteractionFunction()?.isDragging) {
      event.__aiCanvasLeftDragHeld = true;
    }
    requiredInteractionFunction3(event.clientX, event.clientY, event);
    if (_0x535681 != null) {
      return;
    }
    const _0x29deaf = requiredInteractionFunction();
    if (_0x29deaf.isDragging && _0x29deaf.hasMoved) {
      try {
        _0x12b104.setPointerCapture(event.pointerId);
        _0x535681 = event.pointerId;
      } catch {}
    }
  });
  _0x188262(_0x12b104, "pointerup", event => {
    if (isVideoInteractionLocked(cache)) {
      return;
    }
    const _0x443a7c = requiredInteractionFunction();
    const _0x1d8c64 = !!_0x443a7c?.isDragging && event.button !== 0 && (event.buttons & 1) !== 0;
    if (_0x1d8c64) {
      _0x53d8b4 = true;
      event.__aiCanvasLeftDragHeld = true;
      requiredInteractionFunction3(event.clientX, event.clientY, event);
      if (targetWindow?._spaceHeld) {
        _0x12b104.style.cursor = "var(--grab-cursor)";
      }
      return;
    }
    _0x53d8b4 = false;
    _0x535681 = null;
    requiredInteractionFunction4(event.clientX, event.clientY);
    if (targetWindow?._spaceHeld) {
      _0x12b104.style.cursor = "var(--grab-cursor)";
    }
  });
  _0x188262(_0x12b104, "pointercancel", event => {
    _0x53d8b4 = false;
    _0x535681 = null;
    if (isVideoInteractionLocked(cache)) {
      return;
    }
    requiredInteractionFunction4(event.clientX, event.clientY, true);
    if (targetWindow?._spaceHeld) {
      _0x12b104.style.cursor = "var(--grab-cursor)";
    }
  });
  _0x188262(targetWindow, "blur", () => {
    _0x535681 = null;
    _0x53d8b4 = false;
    requiredInteractionFunction4(0, 0, true);
  });
  _0x188262(targetDocument, "pointerup", event => {
    const _0x299f6e = _0x3810f1();
    const _0x5a2c91 = requiredInteractionFunction();
    const _0x14d0bb = !!_0x5a2c91?.isDragging && event.button !== 0 && (event.buttons & 1) !== 0;
    if (_0x535681 != null) {
      if (_0x14d0bb) {
        _0x53d8b4 = true;
        event.__aiCanvasLeftDragHeld = true;
        requiredInteractionFunction3(event.clientX, event.clientY, event);
        return;
      }
      _0x53d8b4 = false;
      _0x535681 = null;
      return;
    }
    if (_0x299f6e && _0x299f6e.contains(event.target)) {
      return;
    }
    if (_0x14d0bb) {
      _0x53d8b4 = true;
      event.__aiCanvasLeftDragHeld = true;
      requiredInteractionFunction3(event.clientX, event.clientY, event);
      return;
    }
    _0x53d8b4 = false;
    requiredInteractionFunction4();
    if (targetWindow?._spaceHeld && _0x299f6e) {
      _0x299f6e.style.cursor = "var(--grab-cursor)";
    }
  });
  _0x188262(_0x12b104, "wheel", _0x486f30 => {
    if (_0x486f30.__aiCanvasWheelHandled) {
      return;
    }
    lastPointerTracker.updateFromEvent(_0x486f30);
    const target = _0x486f30.target;
    if (isActiveWhiteboardInteractionTarget(target)) {
      return;
    }
    if (findScrollableWheelAncestor(target, _0x12b104, targetWindow)) {
      return;
    }
    const tagName = target?.tagName;
    const _0x25e08c = tagName === "INPUT" || tagName === "TEXTAREA" || target?.contentEditable === "true" || target?.closest?.("[contenteditable=\"true\"]");
    if (_0x25e08c || isScrollableTextEditWheel(target, targetDocument)) {
      return;
    }
    _0x21fecf(_0x486f30, target);
  }, {
    passive: false
  });
  _0x188262(targetDocument, "wheel", event => {
    if (event.ctrlKey || event.metaKey) {
      event.preventDefault();
    }
    const target = event.target;
    if (!target) {
      return;
    }
    lastPointerTracker.updateFromEvent(event);
    const _0x476709 = target.closest?.(".side-plus-btn");
    const _0x487d6c = target.closest?.("#v2-conn-scissor-btn") || target.closest?.(".conn-scissor-btn");
    if (!_0x476709 && !_0x487d6c) {
      return;
    }
    if (cache.annotateActive) {
      return;
    }
    _0x21fecf(event, target);
  }, {
    passive: false,
    capture: true
  });
  _0x188262(_0x12b104, "mousedown", event_4c2b06 => {
    if (event_4c2b06.button === 1) {
      event_4c2b06.preventDefault();
    }
  });
  return {
    getCursorScreenPosition: lastPointerTracker.getCursorScreenPosition,
    dispose() {
      _0x20160e.splice(0).forEach(_0xb2fc39 => _0xb2fc39());
      canvasPointerStateCache.dispose();
    }
  };
}
