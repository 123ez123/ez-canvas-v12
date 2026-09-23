import { executeCommand } from "../core/interaction.js";
import { RENDERER_VIRTUALIZATION_CONFIG } from "../core/rendererVirtualization.js";
import { liftRendererNodePresentationZIndex } from "../core/rendererNodePresentation.js";
import { getAlignableSelectionNodes, screenToWorld } from "../core/math.js";
import { cancelSelectedGenerateButtons, executeSelectedGenerateButtons, hasActiveSelectedGenerateBatch, hasRunningSelectedGenerateNodes } from "../modules/groupExecution.js";
import { getSelectedMediaComposeKind } from "../modules/mediaComposeSelection.js";
import { hasMaterialComparisonPair } from "../modules/materialComparisonEntries.js";
import { exportSelectedNodesBatch } from "../modules/nodeBatchExport.js";
import { showContextMenu } from "../modules/interaction/contextMenuPresenter.js";
import { stopActiveSyncVideoPlayback, syncPlaySelectedVideos } from "../modules/videoSyncPlayback.js";
import { t } from "../i18n/index.js";
let _inited = false;
let _guardInstalled = false;
const LABEL_RENAME_CLICK_THRESHOLD_PX = 5;
const NODE_LABEL_RENAMING_CLASS = "is-renaming-label";
const EDGE_SCISSOR_HOVER_DELAY_MS = 500;
const EDGE_POINTER_HIT_DISABLED_BODY_CLASSES = ["is-panning", "is-dragging", "is-zooming", "is-edge-interaction-lite"];
export function shouldResolvePooledEdgePointerHit({
  target: element_2f4399,
  canvasEl: _0xbf85b4,
  scissorBtn = null,
  bodyClassList = null
} = {}) {
  if (!element_2f4399 || !_0xbf85b4) {
    return false;
  }
  if (element_2f4399 !== _0xbf85b4 && !_0xbf85b4.contains?.(element_2f4399)) {
    return false;
  }
  if (EDGE_POINTER_HIT_DISABLED_BODY_CLASSES.some(_0xc99de4 => bodyClassList?.contains?.(_0xc99de4))) {
    return false;
  }
  if (scissorBtn && (element_2f4399 === scissorBtn || scissorBtn.contains?.(element_2f4399))) {
    return false;
  }
  if (element_2f4399.closest?.("g.connection-group[data-conn-id]")) {
    return false;
  }
  if (element_2f4399.closest?.(".v2-node")) {
    return false;
  }
  if (element_2f4399.closest?.("[data-ui-stop=\"1\"]")) {
    return false;
  }
  if (element_2f4399.closest?.("button")) {
    return false;
  }
  if (element_2f4399.closest?.("input")) {
    return false;
  }
  if (element_2f4399.closest?.("textarea")) {
    return false;
  }
  if (element_2f4399.closest?.("select")) {
    return false;
  }
  if (element_2f4399.closest?.("[contenteditable=\"true\"]")) {
    return false;
  }
  return true;
}
function _formatNodeLabelText(_0x1fae12) {
  const _0x28420c = String(_0x1fae12 || "").trim();
  if (!_0x28420c) {
    return "";
  }
  const _0x26898b = /^[\x00-\x7F]*$/.test(_0x28420c);
  if (_0x26898b && _0x28420c.length > 20) {
    return _0x28420c.slice(0, 20) + "...";
  }
  return _0x28420c;
}
function _escapeHtml(_0x4279ba) {
  return String(_0x4279ba || "").replace(/[&<>"']/g, _0x5abf27 => {
    if (_0x5abf27 === "&") {
      return "&amp;";
    }
    if (_0x5abf27 === "<") {
      return "&lt;";
    }
    if (_0x5abf27 === ">") {
      return "&gt;";
    }
    if (_0x5abf27 === "\"") {
      return "&quot;";
    }
    return "&#39;";
  });
}
function _stackHasRendererJs(_0x30baf2) {
  const _0x3ed5e3 = _getGuardCallsite(_0x30baf2);
  if (!_0x3ed5e3) {
    return false;
  }
  return _0x3ed5e3.includes("renderer.js") || _0x3ed5e3.includes("/renderer.js") || _0x3ed5e3.includes("\\renderer.js");
}
function _getGuardCallsite(_0x451456) {
  const _0x149694 = String(_0x451456 || "").split("\n");
  for (const _0x39d51d of _0x149694) {
    if (!_0x39d51d.includes("at ")) {
      continue;
    }
    const _0x142a73 = _0x39d51d.match(/\(([^)]+)\)/);
    const _0x382a4e = (_0x142a73 ? _0x142a73[1] : _0x39d51d.replace(/^\s*at\s+/, "")).trim();
    if (!_0x382a4e.includes(".js")) {
      continue;
    }
    const _0x5c3532 = _0x382a4e.replace(/:\d+:\d+$/, "");
    if (_0x5c3532.includes("rendererUiEvents.js") || _0x5c3532.includes("/rendererUiEvents.js") || _0x5c3532.includes("\\rendererUiEvents.js")) {
      continue;
    }
    return _0x5c3532;
  }
  return "";
}
function _createGuardError() {
  return new Error("[架构守卫] 禁止在 renderer.js 中绑定 DOM 事件，请迁移到 UI 层");
}
export function installRendererEventBindingGuard() {
  if (_guardInstalled) {
    return;
  }
  _guardInstalled = true;
  const addEventListener = EventTarget.prototype.addEventListener;
  EventTarget.prototype.addEventListener = function (..._0x37f1af) {
    const stack = new Error().stack;
    if (_stackHasRendererJs(stack)) {
      throw _createGuardError();
    }
    return addEventListener.apply(this, _0x37f1af);
  };
  const _0x3c5ff1 = (_0x502d40, _0x57b2da) => {
    if (!_0x502d40) {
      return;
    }
    const ownPropertyDescriptor = Object.getOwnPropertyDescriptor(_0x502d40, _0x57b2da);
    if (!ownPropertyDescriptor || typeof ownPropertyDescriptor.set !== "function") {
      return;
    }
    Object.defineProperty(_0x502d40, _0x57b2da, {
      configurable: ownPropertyDescriptor.configurable,
      enumerable: ownPropertyDescriptor.enumerable,
      get: ownPropertyDescriptor.get,
      set(_0x537773) {
        const stack = new Error().stack;
        if (_stackHasRendererJs(stack)) {
          throw _createGuardError();
        }
        return ownPropertyDescriptor.set.call(this, _0x537773);
      }
    });
  };
  const _0x5367dc = ["onclick", "onmouseenter", "onmouseleave", "onpointerdown", "onpointerup", "onpointermove"];
  for (const _0x19087f of _0x5367dc) {
    _0x3c5ff1(globalThis.HTMLElement?.prototype, _0x19087f);
    _0x3c5ff1(globalThis.SVGElement?.prototype, _0x19087f);
  }
}
export function initRendererUiEvents({
  wrap: _0x16145c,
  store: _0x498920,
  canDeleteEdge = () => true
}) {
  if (_inited) {
    return;
  }
  _inited = true;
  const weakMap = new WeakMap();
  const map = new Map();
  const _0xf7b9f4 = {
    "ms-align-left": "left",
    "ms-align-h-center": "h-center",
    "ms-align-right": "right",
    "ms-align-top": "top",
    "ms-align-v-center": "v-center",
    "ms-align-bottom": "bottom",
    "ms-distribute-h": "distribute-h",
    "ms-distribute-v": "distribute-v",
    "ms-arrange-grid": "arrange-grid"
  };
  let _0x262f74 = null;
  let element_356fb0 = null;
  let _0x4385b1 = null;
  let _0x9b140b = null;
  let _0x33252f = null;
  let _0x315a62 = null;
  let _0x38c2ca = "";
  let _0x3f863a = null;
  let _0x37d0fa = {
    x: 0,
    y: 0
  };
  const elementById = document.getElementById("v2-canvas");
  const _0x5084a3 = !!elementById;
  const _0x3ffaad = (_0x11cba0, _0x440deb = null) => typeof canDeleteEdge === "function" ? canDeleteEdge({
    edgeId: _0x11cba0,
    event: _0x440deb,
    store: _0x498920
  }) !== false : canDeleteEdge !== false;
  const _0x3b1248 = ({
    restoreFocus = false
  } = {}) => {
    const _0x2df04c = _0x262f74;
    _0x262f74 = null;
    _0x2df04c?.close?.({
      restoreFocus: restoreFocus
    });
  };
  const _0x49523b = () => {
    _0x3b1248();
    _0x498920?.setAlignPanelVisible?.(false);
  };
  const _0x26e2dc = (_0x2d276e = undefined) => {
    const _0x2ab669 = _0x498920?.getState?.();
    if (_0x2ab669?.ui?.alignFeatureEnabled === false) {
      _0x49523b();
      return;
    }
    executeCommand("align_nodes", {
      mode: "arrange-grid",
      columns: _0x2d276e
    });
  };
  const _0x338800 = (element_45687f, _0x3cabf4, _0x2b9512) => {
    if (!element_45687f || element_45687f.disabled) {
      return;
    }
    _0x3b1248();
    element_45687f.setAttribute("aria-expanded", "true");
    let _0x4669d0 = null;
    _0x4669d0 = showContextMenu(_0x3cabf4, _0x2b9512, [{
      label: t("coreUi.renderer.align.gridAuto"),
      icon: "grid",
      shortcutActionId: "context-align-grid-auto",
      action: () => _0x26e2dc()
    }, "sep", ...[2, 3, 4, 5].map(_0x1d4a63 => ({
      label: t("coreUi.renderer.align.gridColumns", {
        count: _0x1d4a63
      }),
      icon: "grid",
      shortcutActionId: "context-align-grid-" + _0x1d4a63,
      action: () => _0x26e2dc(_0x1d4a63)
    }))], {
      ariaLabel: t("coreUi.renderer.align.gridMenu"),
      ensureItemIcons: true,
      includeNodePicker: false,
      restoreTarget: element_45687f,
      ownerRoot: element_45687f.ownerDocument || document,
      ownerElement: element_45687f,
      onClose: () => {
        element_45687f.setAttribute("aria-expanded", "false");
        if (_0x262f74 === _0x4669d0) {
          _0x262f74 = null;
        }
      }
    });
    _0x262f74 = _0x4669d0;
  };
  const _0x2ba4db = _0x37c06a => {
    const _0x1e18a4 = _0x37c06a?.closest?.(".v2-node");
    if (!_0x1e18a4) {
      return "";
    }
    return _0x1e18a4.dataset.nodeId || _0x1e18a4.id || "";
  };
  const _0x2830fa = _0x2d4a9d => {
    if (!_0x2d4a9d) {
      return;
    }
    window.v2Renderer?.pinNode?.(_0x2d4a9d, "recent-ui");
    const _0x456f86 = map.get(_0x2d4a9d);
    if (_0x456f86) {
      clearTimeout(_0x456f86);
    }
    const _0x270538 = setTimeout(() => {
      map.delete(_0x2d4a9d);
      window.v2Renderer?.unpinNode?.(_0x2d4a9d, "recent-ui");
    }, RENDERER_VIRTUALIZATION_CONFIG.recentPinMs);
    map.set(_0x2d4a9d, _0x270538);
  };
  const _0xab504a = _0x527ed4 => {
    if (!_0x527ed4) {
      return;
    }
    window.v2Renderer?.pinNode?.(_0x527ed4, "focus");
  };
  const _0x5a995d = (_0x1a1e76, _0x5383ea) => {
    if (!_0x1a1e76 || !_0x5383ea) {
      return;
    }
    if (_0x3f863a) {
      clearTimeout(_0x3f863a);
      _0x3f863a = null;
    }
    if (_0x38c2ca && _0x38c2ca !== _0x5383ea) {
      window.v2Renderer?.flushNode?.(_0x38c2ca);
    }
    _0x38c2ca = _0x5383ea;
    liftRendererNodePresentationZIndex(_0x1a1e76, "180");
  };
  const _0x1de087 = (_0x5de6b9, _0x566a34) => {
    if (!_0x566a34) {
      return;
    }
    if (_0x3f863a) {
      clearTimeout(_0x3f863a);
    }
    _0x3f863a = setTimeout(() => {
      _0x3f863a = null;
      const activeElement = document.activeElement;
      if (_0x5de6b9 && activeElement && _0x5de6b9.contains(activeElement)) {
        return;
      }
      window.v2Renderer?.unpinNode?.(_0x566a34, "focus");
      if (_0x38c2ca === _0x566a34) {
        _0x38c2ca = "";
        window.v2Renderer?.flushNode?.(_0x566a34);
      }
    }, 1200);
  };
  const _0x2abc91 = (_0xd0f94f, _0x2b1700) => {
    window.v2Renderer?.setEdgeInteractionHighlight?.(_0xd0f94f, _0x2b1700);
    const element_2107cd = document.querySelector("g.connection-group[data-conn-id=\"" + _0xd0f94f + "\"]");
    if (element_2107cd) {
      if (_0x2b1700) {
        element_2107cd.classList.add("connection-highlighted");
      } else {
        element_2107cd.classList.remove("connection-highlighted");
      }
    }
  };
  const _0x96eda9 = (_0x38cf49, _0xc1c738) => {
    window.v2Renderer?.setHoveredEdge?.(_0x38cf49, _0xc1c738);
  };
  const _0x2a64e9 = ({
    preserveHover = false
  } = {}) => {
    clearTimeout(_0x33252f);
    clearTimeout(_0x315a62);
    _0x33252f = null;
    _0x315a62 = null;
    if (_0x9b140b) {
      _0x2abc91(_0x9b140b, false);
    }
    if (!preserveHover && _0x4385b1) {
      _0x96eda9(_0x4385b1, false);
      _0x4385b1 = null;
    }
    _0x9b140b = null;
    if (element_356fb0) {
      element_356fb0.style.display = "none";
    }
  };
  const _0x14469a = () => {
    if (element_356fb0) {
      return element_356fb0;
    }
    element_356fb0 = document.createElement("div");
    element_356fb0.id = "v2-conn-scissor-btn";
    element_356fb0.className = "conn-scissor-btn";
    const _0x5a9c37 = "http://www.w3.org/2000/svg";
    const elementNS = document.createElementNS(_0x5a9c37, "svg");
    elementNS.setAttribute("width", "16");
    elementNS.setAttribute("height", "16");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "none");
    elementNS.setAttribute("stroke", "currentColor");
    elementNS.setAttribute("stroke-width", "2.5");
    elementNS.setAttribute("stroke-linecap", "round");
    elementNS.setAttribute("stroke-linejoin", "round");
    const elementNS2 = document.createElementNS(_0x5a9c37, "circle");
    elementNS2.setAttribute("cx", "6");
    elementNS2.setAttribute("cy", "6");
    elementNS2.setAttribute("r", "3");
    const elementNS3 = document.createElementNS(_0x5a9c37, "circle");
    elementNS3.setAttribute("cx", "6");
    elementNS3.setAttribute("cy", "18");
    elementNS3.setAttribute("r", "3");
    const elementNS4 = document.createElementNS(_0x5a9c37, "line");
    elementNS4.setAttribute("x1", "20");
    elementNS4.setAttribute("y1", "4");
    elementNS4.setAttribute("x2", "8.12");
    elementNS4.setAttribute("y2", "15.88");
    const elementNS5 = document.createElementNS(_0x5a9c37, "line");
    elementNS5.setAttribute("x1", "14.47");
    elementNS5.setAttribute("y1", "14.48");
    elementNS5.setAttribute("x2", "20");
    elementNS5.setAttribute("y2", "20");
    const elementNS6 = document.createElementNS(_0x5a9c37, "line");
    elementNS6.setAttribute("x1", "8.12");
    elementNS6.setAttribute("y1", "8.12");
    elementNS6.setAttribute("x2", "12");
    elementNS6.setAttribute("y2", "12");
    elementNS.appendChild(elementNS2);
    elementNS.appendChild(elementNS3);
    elementNS.appendChild(elementNS4);
    elementNS.appendChild(elementNS5);
    elementNS.appendChild(elementNS6);
    element_356fb0.appendChild(elementNS);
    element_356fb0.style.position = _0x5084a3 ? "absolute" : "fixed";
    element_356fb0.style.display = "none";
    element_356fb0.style.zIndex = _0x5084a3 ? "9" : "90";
    element_356fb0.style.transform = "translate(-50%, -50%)";
    element_356fb0.style.pointerEvents = "auto";
    (elementById || document.body).appendChild(element_356fb0);
    element_356fb0.addEventListener("pointerdown", event_34c199 => event_34c199.stopPropagation());
    element_356fb0.addEventListener("click", event_7e62ea => {
      event_7e62ea.stopPropagation();
      if (_0x9b140b && _0x3ffaad(_0x9b140b, event_7e62ea)) {
        executeCommand("delete_edge", {
          id: _0x9b140b
        });
        _0x2a64e9();
      }
    });
    element_356fb0.addEventListener("mouseenter", () => {
      clearTimeout(_0x315a62);
      _0x315a62 = null;
    });
    element_356fb0.addEventListener("mouseleave", () => {
      _0x2a64e9();
    });
    return element_356fb0;
  };
  const _0x12f6a4 = (_0x3522e7, _0x43bb10) => {
    const _0x1411df = _0x14469a();
    if (_0x5084a3) {
      const viewport = _0x498920?.getStateRaw?.()?.viewport || _0x498920?.getState?.()?.viewport || {};
      const _0x2064ec = screenToWorld(_0x3522e7, _0x43bb10, viewport);
      _0x1411df.style.left = _0x2064ec.x + "px";
      _0x1411df.style.top = _0x2064ec.y + "px";
      return;
    }
    _0x1411df.style.left = _0x3522e7 + "px";
    _0x1411df.style.top = _0x43bb10 + "px";
  };
  const _0x4df343 = (_0x4c58e0, _0x30002c = null) => {
    if (!_0x4c58e0) {
      return;
    }
    if (_0x4385b1 === _0x4c58e0) {
      return;
    }
    if (_0x4385b1) {
      _0x96eda9(_0x4385b1, false);
    }
    if (_0x9b140b && _0x9b140b !== _0x4c58e0) {
      _0x2abc91(_0x9b140b, false);
      _0x9b140b = null;
      if (element_356fb0) {
        element_356fb0.style.display = "none";
      }
    }
    _0x4385b1 = _0x4c58e0;
    _0x96eda9(_0x4c58e0, true);
    if (!_0x3ffaad(_0x4c58e0, _0x30002c)) {
      _0x2a64e9({
        preserveHover: true
      });
      return;
    }
    clearTimeout(_0x33252f);
    clearTimeout(_0x315a62);
    _0x315a62 = null;
    _0x14469a();
    _0x33252f = setTimeout(() => {
      if (_0x4385b1 === _0x4c58e0) {
        _0x9b140b = _0x4c58e0;
        _0x2abc91(_0x4c58e0, true);
        _0x12f6a4(_0x37d0fa.x, _0x37d0fa.y);
        element_356fb0.style.display = "flex";
      }
    }, EDGE_SCISSOR_HOVER_DELAY_MS);
  };
  const _0x52929d = (_0x50d197, _0x56b4d6) => {
    if (element_356fb0 && _0x56b4d6 && (_0x56b4d6 === element_356fb0 || element_356fb0.contains(_0x56b4d6))) {
      return;
    }
    _0x96eda9(_0x50d197, false);
    if (_0x4385b1 === _0x50d197) {
      _0x4385b1 = null;
    }
    clearTimeout(_0x33252f);
    _0x33252f = null;
    if (_0x9b140b !== _0x50d197) {
      return;
    }
    _0x315a62 = setTimeout(() => {
      if (_0x9b140b === _0x50d197) {
        _0x2a64e9();
      }
    }, 100);
  };
  if (_0x498920?.subscribeRaw) {
    _0x498920.subscribeRaw(_0x1e20a9 => {
      if (!_0x9b140b) {
        return;
      }
      if (!_0x1e20a9?.edges?.[_0x9b140b]) {
        _0x2a64e9();
      }
    });
  }
  document.addEventListener("pointerdown", event_371e07 => {
    const _0x16ee33 = _0x2ba4db(event_371e07.target);
    if (_0x16ee33) {
      _0x2830fa(_0x16ee33);
    }
    const _0x477d25 = event_371e07.target?.closest?.(".node-label[contenteditable=\"true\"]");
    if (_0x477d25) {
      event_371e07.stopPropagation();
    }
  }, true);
  document.addEventListener("focusin", _0xce57fd => {
    const _0x535c54 = _0xce57fd.target?.closest?.(".v2-node");
    const nodeId = _0x535c54?.dataset?.nodeId || _0x535c54?.id || "";
    if (nodeId) {
      _0xab504a(nodeId);
      _0x5a995d(_0x535c54, nodeId);
    }
  }, true);
  document.addEventListener("focusout", _0xdce5f8 => {
    const _0x1e9611 = _0xdce5f8.target?.closest?.(".v2-node");
    const nodeId = _0x1e9611?.dataset?.nodeId || _0x1e9611?.id || "";
    if (nodeId) {
      _0x1de087(_0x1e9611, nodeId);
    }
  }, true);
  document.addEventListener("pointerdown", event => {
    const _0x2f5eb5 = event.target?.closest?.(".node-label[data-node-id]");
    if (!_0x2f5eb5) {
      return;
    }
    if (_0x2f5eb5.getAttribute("contenteditable") === "true") {
      event.stopPropagation();
      return;
    }
    weakMap.set(_0x2f5eb5, {
      x: event.clientX,
      y: event.clientY
    });
  });
  document.addEventListener("keyup", _0x441dfa => {
    if (_0x441dfa.key === "Control") {
      _0x2a64e9();
    }
  });
  document.addEventListener("click", event => {
    const _0x5c0ff4 = event.target?.closest?.(".v2-pick-connect-banner [data-ui-action=\"exit-pick-connect\"]");
    if (_0x5c0ff4) {
      event.stopPropagation();
      executeCommand("set_pick_connect_mode", {
        active: false
      });
      return;
    }
    const _0x155fe3 = event.target?.closest?.("#v2-picker button[data-node-type]");
    if (_0x155fe3) {
      event.stopPropagation();
      const _0x283f41 = _0x498920?.getState?.();
      const picker = _0x283f41?.picker;
      const nodeType = _0x155fe3.dataset.nodeType;
      const _0x392489 = Number(_0x155fe3.dataset.width) || 300;
      const _0x48f578 = Number(_0x155fe3.dataset.height) || 300;
      const defaultLabel = _0x155fe3.dataset.defaultLabel || t("coreUi.renderer.defaultNodeNames.node");
      if (picker && picker.visible) {
        executeCommand("create_node", {
          type: nodeType,
          x: picker.x,
          y: picker.y,
          width: _0x392489,
          height: _0x48f578,
          label: defaultLabel,
          content: ""
        });
        executeCommand("hide_picker");
      }
      return;
    }
    const _0x56d729 = event.target?.closest?.("#v2-align-center-panel button[data-ui-action]");
    if (_0x56d729) {
      event.stopPropagation();
      if (_0x56d729.disabled) {
        return;
      }
      const _0x1a0ea1 = _0xf7b9f4[_0x56d729.dataset.uiAction];
      if (!_0x1a0ea1) {
        return;
      }
      const _0x437be1 = _0x498920?.getState?.();
      if (_0x437be1?.ui?.alignFeatureEnabled === false) {
        _0x49523b();
        return;
      }
      executeCommand("align_nodes", {
        mode: _0x1a0ea1
      });
      return;
    }
    const element_3467d8 = event.target?.closest?.(".v2-multi-select-tab button[data-ui-action]");
    if (element_3467d8) {
      event.stopPropagation();
      if (element_3467d8.disabled) {
        return;
      }
      const uiAction = element_3467d8.dataset.uiAction;
      if (uiAction === "ms-sync-video-play") {
        if (stopActiveSyncVideoPlayback()) {
          return;
        }
        const _0x39f404 = _0x498920?.getState?.();
        const selectedNodeIds = _0x39f404?.selectedNodeIds || [];
        if (selectedNodeIds.length >= 2) {
          syncPlaySelectedVideos({
            selectedIds: selectedNodeIds,
            state: _0x39f404,
            loop: event.shiftKey === true,
            shouldStopOnPointerEvent: _0x3626aa => _0x3626aa?.target?.closest?.(".v2-multi-select-tab button[data-ui-action=\"ms-sync-video-play\"]") !== element_3467d8
          });
        }
        return;
      }
      if (uiAction === "ms-run-selected") {
        const _0x1d8ecd = _0x498920?.getState?.();
        const selectedNodeIds = _0x1d8ecd?.selectedNodeIds || [];
        const _0x15b594 = _0x279955 => {
          const _0x232dae = _0x498920?.getState?.();
          const hasRunningSelectedGenerateNodes2 = _0x279955 || hasRunningSelectedGenerateNodes(_0x232dae?.nodes || {}, _0x232dae?.selectedNodeIds || selectedNodeIds);
          const _0x37f309 = hasRunningSelectedGenerateNodes2 ? t("groupExecution.stopSelected") : t("coreUi.renderer.multiSelect.runSelected");
          element_3467d8.dataset.batchActive = String(hasRunningSelectedGenerateNodes2);
          element_3467d8.dataset.tooltip = _0x37f309;
          element_3467d8.setAttribute("aria-label", _0x37f309);
          element_3467d8.setAttribute("aria-busy", String(hasRunningSelectedGenerateNodes2));
          element_3467d8.classList.toggle("is-active", hasRunningSelectedGenerateNodes2);
        };
        if (hasActiveSelectedGenerateBatch() || hasRunningSelectedGenerateNodes(_0x1d8ecd?.nodes || {}, selectedNodeIds)) {
          cancelSelectedGenerateButtons({
            selectedIds: selectedNodeIds,
            state: _0x1d8ecd
          });
          _0x15b594(false);
          return;
        }
        if (selectedNodeIds.length > 0) {
          executeSelectedGenerateButtons({
            selectedIds: selectedNodeIds,
            state: _0x1d8ecd,
            onStateChange: _0x15b594
          });
        }
        return;
      }
      if (uiAction === "ms-asset") {
        const selectedNodeIds = _0x498920?.getState?.()?.selectedNodeIds || [];
        if (selectedNodeIds.length > 0) {
          import("../modules/AssetManager.js").then(({
            assetManager: _0x534005
          }) => {
            _0x534005.showLibrarySavePanel([...selectedNodeIds], element_3467d8);
          });
        }
        return;
      }
      if (uiAction === "ms-batch-download") {
        const _0x28e2a9 = _0x498920?.getState?.() || {};
        exportSelectedNodesBatch({
          state: _0x28e2a9
        });
        return;
      }
      if (uiAction === "ms-group") {
        const selectedNodeIds = _0x498920?.getState?.()?.selectedNodeIds || [];
        if (selectedNodeIds.length >= 2) {
          executeCommand("group", {
            ids: selectedNodeIds
          });
        }
        return;
      }
      if (uiAction === "ms-material-comparison") {
        const _0x498e76 = _0x498920?.getState?.() || {};
        const selectedNodeIds = _0x498e76.selectedNodeIds || [];
        const _0x2e59d4 = selectedNodeIds.map(_0x240a4a => _0x498e76.nodes?.[_0x240a4a]).filter(Boolean);
        if (!hasMaterialComparisonPair(_0x2e59d4)) {
          return;
        }
        element_3467d8.disabled = true;
        element_3467d8.classList.add("is-loading");
        element_3467d8.setAttribute("aria-busy", "true");
        import("../modules/materialComparison.js").then(({
          openMaterialComparison: _0x27eea1
        }) => {
          _0x27eea1(_0x2e59d4);
        }).catch(() => {
          globalThis.window?.showToast?.(t("canvasInteraction.toasts.materialComparisonFailed"), "error");
        }).finally(() => {
          element_3467d8.disabled = false;
          element_3467d8.classList.remove("is-loading");
          element_3467d8.setAttribute("aria-busy", "false");
        });
        return;
      }
      if (uiAction === "ms-create-collage") {
        const selectedNodeIds = _0x498920?.getState?.()?.selectedNodeIds || [];
        if (selectedNodeIds.length >= 2) {
          executeCommand("create_collage_from_selection", {
            ids: selectedNodeIds
          });
        }
        return;
      }
      if (uiAction === "ms-compose-video") {
        const _0x305877 = _0x498920?.getState?.();
        const selectedNodeIds = _0x305877?.selectedNodeIds || [];
        if (selectedNodeIds.length >= 2) {
          import("../modules/VideoComposeController.js").then(({
            composeSelectedAudios: _0x38d787,
            composeSelectedVideos: _0x91947c
          }) => {
            const selectedMediaComposeKind = getSelectedMediaComposeKind(_0x305877?.nodes || {}, selectedNodeIds) || element_3467d8.dataset.composeKind;
            if (selectedMediaComposeKind === "audio") {
              _0x38d787(selectedNodeIds, element_3467d8);
            } else {
              _0x91947c(selectedNodeIds, element_3467d8);
            }
          });
        }
        return;
      }
      if (uiAction === "ms-reset-image-size") {
        const selectedNodeIds = _0x498920?.getState?.()?.selectedNodeIds || [];
        if (selectedNodeIds.length > 0) {
          executeCommand("reset_source_media_size", {
            ids: selectedNodeIds
          });
        }
        return;
      }
      return;
    }
    if (!event.target?.closest?.("#v2-align-center-panel")) {
      _0x49523b();
    }
    const element_329346 = event.target?.closest?.(".node-label[data-node-id]");
    if (element_329346) {
      if (element_329346.getAttribute("contenteditable") === "true") {
        return;
      }
      const _0xe4f7a4 = weakMap.get(element_329346) || {
        x: event.clientX,
        y: event.clientY
      };
      const _0x1717f3 = event.clientX - _0xe4f7a4.x;
      const _0x42e193 = event.clientY - _0xe4f7a4.y;
      if (Math.sqrt(_0x1717f3 * _0x1717f3 + _0x42e193 * _0x42e193) > LABEL_RENAME_CLICK_THRESHOLD_PX) {
        return;
      }
      event.stopPropagation();
      const defaultName = element_329346.dataset.defaultName || t("app.sourceDefaults.node");
      const fullName = element_329346.dataset.fullName || "";
      const element_2c4b94 = element_329346.closest(".v2-node");
      element_329346.textContent = fullName || defaultName;
      element_329346.contentEditable = "true";
      if (element_2c4b94) {
        element_2c4b94.classList.add(NODE_LABEL_RENAMING_CLASS);
      }
      element_329346.focus();
    }
  });
  document.addEventListener("contextmenu", event => {
    const _0x52d122 = event.target?.closest?.("#v2-align-center-panel button[data-ui-action=\"ms-arrange-grid\"]");
    if (!_0x52d122) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    event.stopImmediatePropagation?.();
    _0x338800(_0x52d122, event.clientX, event.clientY);
  }, true);
  document.addEventListener("keydown", event => {
    const element_439e1f = event.target?.closest?.("#v2-align-center-panel button[data-ui-action=\"ms-arrange-grid\"]");
    const shiftKey = event.key === "ArrowDown" || event.key === "ContextMenu" || event.key === "F10" && event.shiftKey;
    if (element_439e1f && shiftKey) {
      event.preventDefault();
      event.stopPropagation();
      const boundingClientRect = element_439e1f.getBoundingClientRect();
      _0x338800(element_439e1f, boundingClientRect.left + boundingClientRect.width / 2, boundingClientRect.bottom + 8);
      return;
    }
    const element_35d57c = event.target?.closest?.(".node-label[data-node-id]");
    if (!element_35d57c) {
      return;
    }
    if (element_35d57c.getAttribute("contenteditable") !== "true") {
      return;
    }
    if (event.key === "Enter") {
      event.preventDefault();
      element_35d57c.blur();
    }
  });
  document.addEventListener("focusout", _0x3325c2 => {
    const element_25b6ae = _0x3325c2.target?.closest?.(".node-label[data-node-id]");
    if (!element_25b6ae) {
      return;
    }
    if (element_25b6ae.getAttribute("contenteditable") !== "true") {
      return;
    }
    const defaultName = element_25b6ae.dataset.defaultName || t("app.sourceDefaults.node");
    const nodeId = element_25b6ae.dataset.nodeId;
    const _0x488c56 = element_25b6ae.dataset.isBeta === "1";
    const element_272dc8 = element_25b6ae.closest(".v2-node");
    const _0x286426 = element_25b6ae.innerText.trim().replace(/Beta\s*$/i, "").trim() || defaultName;
    element_25b6ae.contentEditable = "false";
    if (element_272dc8) {
      element_272dc8.classList.remove(NODE_LABEL_RENAMING_CLASS);
    }
    if (nodeId) {
      executeCommand("rename_node", {
        id: nodeId,
        name: _0x286426
      });
    }
    const _0x312109 = _formatNodeLabelText(_0x286426);
    element_25b6ae.dataset.fullName = _0x286426;
    element_25b6ae.title = _0x286426 || t("app.nodeLabel.renameTooltip");
    if (_0x488c56) {
      element_25b6ae.replaceChildren();
      element_25b6ae.appendChild(document.createTextNode(_0x312109 || defaultName));
      const element = document.createElement("span");
      element.className = "v2-node-beta-pill";
      element.textContent = "Beta";
      element_25b6ae.appendChild(element);
    } else {
      element_25b6ae.textContent = _0x312109 || defaultName;
    }
  });
  document.addEventListener("pointerover", _0x235118 => {
    const _0x5b3b1d = _0x235118.target?.closest?.("g.connection-group[data-conn-id]");
    if (_0x5b3b1d) {
      if (_0x235118.relatedTarget && _0x5b3b1d.contains(_0x235118.relatedTarget)) {
        return;
      }
      const attribute = _0x5b3b1d.getAttribute("data-conn-id");
      _0x4df343(attribute, _0x235118);
      return;
    }
    const _0x23acce = _0x235118.target?.closest?.("#v2-picker button[data-node-type]");
    if (_0x23acce) {
      _0x23acce.style.background = "var(--blue-25)";
      return;
    }
  });
  document.addEventListener("pointerout", _0x236140 => {
    const _0x466263 = _0x236140.target?.closest?.("g.connection-group[data-conn-id]");
    if (_0x466263) {
      if (_0x236140.relatedTarget && _0x466263.contains(_0x236140.relatedTarget)) {
        return;
      }
      _0x52929d(_0x466263.getAttribute("data-conn-id"), _0x236140.relatedTarget);
      return;
    }
    const _0x519d53 = _0x236140.target?.closest?.("#v2-picker button[data-node-type]");
    if (_0x519d53) {
      _0x519d53.style.background = "var(--blue-10)";
      return;
    }
  });
  document.addEventListener("pointermove", event => {
    _0x37d0fa.x = event.clientX;
    _0x37d0fa.y = event.clientY;
    const _0x95550b = event.target?.closest?.("g.connection-group[data-conn-id]");
    const _0x19594d = element_356fb0 && (event.target === element_356fb0 || element_356fb0.contains?.(event.target));
    if (_0x95550b) {
      _0x4df343(_0x95550b.getAttribute("data-conn-id"), event);
    } else if (!_0x19594d) {
      const shouldResolvePooledEdgePointerHit2 = shouldResolvePooledEdgePointerHit({
        target: event.target,
        canvasEl: elementById,
        scissorBtn: element_356fb0,
        bodyClassList: document.body?.classList
      });
      const _0x4abf3f = shouldResolvePooledEdgePointerHit2 ? window.v2Renderer?.hitTestEdgeAtScreenPoint?.(event.clientX, event.clientY) || "" : "";
      if (_0x4abf3f) {
        _0x4df343(_0x4abf3f, event);
      } else if (_0x4385b1) {
        _0x52929d(_0x4385b1, event.relatedTarget);
      }
    }
    if (!_0x9b140b || !element_356fb0 || element_356fb0.style.display === "none") {
      return;
    }
    _0x12f6a4(event.clientX, event.clientY);
  });
  _0x16145c?.addEventListener?.("pointerdown", event_2e5a80 => {
    const _0x4d14cd = event_2e5a80.target?.closest?.("[data-ui-stop=\"1\"]");
    if (_0x4d14cd) {
      event_2e5a80.stopPropagation();
    }
  });
  window.addEventListener("v2-align-feature-changed", () => {
    _0x49523b();
  });
  _0x498920?.subscribeSelector?.(_0x117e4d => ({
    enabled: _0x117e4d?.ui?.alignFeatureEnabled !== false,
    alignableCount: getAlignableSelectionNodes(_0x117e4d?.nodes || {}, Array.isArray(_0x117e4d?.selectedNodeIds) ? _0x117e4d.selectedNodeIds : []).length
  }), ({
    enabled: _0x4b3fab,
    alignableCount: _0x4e9a35
  }) => {
    if (!_0x4b3fab || _0x4e9a35 < 2) {
      _0x49523b();
    }
  });
}
