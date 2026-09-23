import { MATERIAL_FOLDER_ICON_MARKUP, MATERIAL_TREE_CHEVRON_ICON_SVG, NODE_TOOLBAR_MORE_ICON_SVG, PANEL_COLLAPSE_LEFT_ICON_SVG } from "../../components/sharedIconMarkup.js";
import { t } from "../../i18n/index.js";
import { createSafeSvg } from "../../utils/dom.js";
import { downloadNodeOutput } from "../nodeBatchExport.js";
import { showContextMenu } from "../interaction/contextMenuPresenter.js";
import { scrollElementHorizontallyWithWheel } from "../workspaceHorizontalWheel.js";
import { closeSidebarSubmenu, registerSidebarSubmenu } from "../sidebarSubmenuController.js";
import { buildNodeManagerModel, resolveNodeManagerName, NODE_MANAGER_FILTERS } from "./nodeManagerModel.js";
import { NODE_MANAGER_PLACEMENT_EVENT, normalizeNodeManagerPlacement } from "./nodeManagerPlacement.js";
import { createNodeManagerDragController } from "./nodeManagerDragController.js";
import { createNodeManagerListSnapshot } from "./nodeManagerListSnapshot.js";
const SIDEBAR_KEY = "node-manager";
const GROUP_DISCLOSURE_MOTION_MS = 150;
const VIDEO_PLAY_RETRY_MS = 1600;
const ICON_SELECTORS = Object.freeze({
  audio: ".nam-item[data-type=\"audio\"] svg",
  chevron: "#localeSelectTrigger .settings-preset-chevron",
  close: "#btnSettingsClose svg",
  filter: ".settings-nav-item[data-pane=\"canvas-align\"] svg",
  image: ".nam-item[data-type=\"image\"] svg",
  more: ".v2-material-more svg, .act-more-tools svg",
  node: "#btnNodeManager svg",
  search: ".settings-shortcuts-search-icon",
  text: ".nam-item[data-type=\"text\"] svg",
  video: ".nam-item[data-type=\"video\"] svg",
  videoPlay: ".video-play-btn svg"
});
function createSharedIcon(_0x2bcbfd) {
  const _0x5e4959 = _0x2bcbfd === "more" ? NODE_TOOLBAR_MORE_ICON_SVG : _0x2bcbfd === "treeChevron" ? MATERIAL_TREE_CHEVRON_ICON_SVG : _0x2bcbfd === "collapse" ? PANEL_COLLAPSE_LEFT_ICON_SVG : "";
  if (_0x5e4959) {
    return createSafeSvg(_0x5e4959);
  } else {
    return null;
  }
}
function getStoreState(_0x15e83a) {
  return _0x15e83a?.getStateRaw?.() || _0x15e83a?.getState?.() || {};
}
function createElement(_0x2b2ca0, _0x24d9d5 = "", _0x1a265d = {}) {
  const element = document.createElement(_0x2b2ca0);
  if (_0x24d9d5) {
    element.className = _0x24d9d5;
  }
  Object.entries(_0x1a265d).forEach(([_0x242f56, _0x129dd9]) => {
    if (_0x129dd9 == null) {
      return;
    }
    element.setAttribute(_0x242f56, String(_0x129dd9));
  });
  return element;
}
function cloneExistingIcon(_0x1d70bf, _0x5cd5c5 = "", _0x95a576) {
  const _0x5981e7 = ICON_SELECTORS[_0x1d70bf] || "";
  if (!_0x95a576.has(_0x1d70bf)) {
    _0x95a576.set(_0x1d70bf, (_0x5981e7 ? document.querySelector(_0x5981e7) : null) || createSharedIcon(_0x1d70bf));
  }
  const _0x1e5c97 = _0x95a576.get(_0x1d70bf);
  const element_40e20f = _0x1e5c97?.cloneNode?.(true);
  if (!element_40e20f) {
    return null;
  }
  element_40e20f.removeAttribute?.("id");
  element_40e20f.setAttribute?.("aria-hidden", "true");
  element_40e20f.setAttribute?.("focusable", "false");
  if (_0x5cd5c5) {
    element_40e20f.classList?.add(_0x5cd5c5);
  }
  return element_40e20f;
}
function installNodeManagerButtonIcon(element_3873b8) {
  if (!element_3873b8 || element_3873b8.querySelector?.("svg")) {
    return;
  }
  const _0x49a9ce = document.querySelector("#btnToggleDots svg");
  const element_5abcb1 = _0x49a9ce?.cloneNode?.(true);
  if (!element_5abcb1) {
    return;
  }
  element_5abcb1.removeAttribute?.("id");
  element_5abcb1.setAttribute?.("width", "20");
  element_5abcb1.setAttribute?.("height", "20");
  element_5abcb1.setAttribute?.("aria-hidden", "true");
  element_5abcb1.setAttribute?.("focusable", "false");
  element_3873b8.appendChild(element_5abcb1);
}
function getProjectName() {
  const _0x468ea6 = window.CanvasTabManager?.getCanvasProjectContext?.();
  const textContent = document.getElementById("projectNameText")?.textContent;
  return String(_0x468ea6?.projectName || textContent || t("projectDropdown.unnamedCanvas")).replace(/\s+/g, " ").trim();
}
function normalizeWheelDelta(event_21a27b, _0x2afd91) {
  const _0x1a9b9b = event_21a27b.deltaMode === 1 ? 16 : event_21a27b.deltaMode === 2 ? Math.max(1, _0x2afd91) : 1;
  return (Number(event_21a27b.deltaY) || Number(event_21a27b.deltaX) || 0) * _0x1a9b9b;
}
export function installScrollableWheelBoundary(element_3de3dd, {
  getAxis = () => "vertical"
} = {}) {
  const _0x2b4162 = event_468000 => {
    if (getAxis() === "horizontal") {
      const _0x4e7d68 = Math.max(0, Number(element_3de3dd.clientWidth) || 0);
      const _0x1efe23 = Math.max(0, (Number(element_3de3dd.scrollWidth) || 0) - _0x4e7d68);
      if (_0x1efe23 <= 0) {
        return;
      }
      if (!scrollElementHorizontallyWithWheel(event_468000, element_3de3dd, {
        stopPropagation: true
      })) {
        const _0x11809e = Number(event_468000.deltaY) || Number(event_468000.deltaX) || 0;
        if (!_0x11809e) {
          return;
        }
        event_468000.preventDefault();
        event_468000.stopPropagation();
      }
      return;
    }
    const _0x131f6d = Math.max(0, Number(element_3de3dd.clientHeight) || 0);
    const _0x51a370 = Math.max(0, (Number(element_3de3dd.scrollHeight) || 0) - _0x131f6d);
    if (_0x51a370 <= 0) {
      return;
    }
    const wheelDelta = normalizeWheelDelta(event_468000, _0x131f6d);
    if (!wheelDelta) {
      return;
    }
    element_3de3dd.scrollTop = Math.min(_0x51a370, Math.max(0, (Number(element_3de3dd.scrollTop) || 0) + wheelDelta));
    event_468000.preventDefault();
    event_468000.stopPropagation();
  };
  element_3de3dd.addEventListener("wheel", _0x2b4162, {
    passive: false
  });
  return () => element_3de3dd.removeEventListener("wheel", _0x2b4162);
}
function normalizeRect(node) {
  const _0x2983ef = Number(node?.left) || 0;
  const _0x3a368d = Number(node?.top) || 0;
  const _0x326a58 = Math.max(0, Number(node?.width) || 0);
  const _0x3e2ca4 = Math.max(0, Number(node?.height) || 0);
  return {
    left: _0x2983ef,
    top: _0x3a368d,
    width: _0x326a58,
    height: _0x3e2ca4,
    right: Number.isFinite(Number(node?.right)) ? Number(node.right) : _0x2983ef + _0x326a58,
    bottom: Number.isFinite(Number(node?.bottom)) ? Number(node.bottom) : _0x3a368d + _0x3e2ca4
  };
}
export function resolveNodeManagerViewportInsets({
  placement: _0x34edce,
  panelRect: _0x2d89bb,
  canvasRect: _0x54a8c6,
  gap = 12
} = {}) {
  const rect = normalizeRect(_0x2d89bb);
  const rect2 = normalizeRect(_0x54a8c6);
  const _0x5486d8 = Math.max(0, Number(gap) || 0);
  const _0x22e4b9 = {
    top: 0,
    right: 0,
    bottom: 0,
    left: 0
  };
  if (!(rect2.width > 0) || !(rect2.height > 0)) {
    return _0x22e4b9;
  }
  const _0x2ff9a4 = rect.right > rect2.left && rect.left < rect2.right;
  const _0x8d8c4 = rect.bottom > rect2.top && rect.top < rect2.bottom;
  if (!_0x2ff9a4 || !_0x8d8c4) {
    return _0x22e4b9;
  }
  const nodeManagerPlacement = normalizeNodeManagerPlacement(_0x34edce);
  if (nodeManagerPlacement === "left") {
    _0x22e4b9.left = Math.min(rect2.width - 1, Math.max(0, rect.right - rect2.left + _0x5486d8));
  } else if (nodeManagerPlacement === "right") {
    _0x22e4b9.right = Math.min(rect2.width - 1, Math.max(0, rect2.right - rect.left + _0x5486d8));
  } else {
    _0x22e4b9.bottom = Math.min(rect2.height - 1, Math.max(0, rect2.bottom - rect.top + _0x5486d8));
  }
  return _0x22e4b9;
}
export function createNodeManagerPanel({
  graphStore: _0x3cf865,
  uiStore: _0x3850c2,
  appViewport: _0x3bdf49,
  executeCanvasCommand: _0x3a6360,
  renameCurrentProject: _0x1ecaec,
  wrap = document.getElementById("v2-wrap"),
  canvasStage = document.querySelector(".v2-canvas-stage"),
  button = document.getElementById("btnNodeManager"),
  showToast = window.showToast
} = {}) {
  if (!_0x3cf865 || !wrap || !button) {
    return null;
  }
  installNodeManagerButtonIcon(button);
  const map = new Map();
  const _0x3857a4 = (_0x1ef1d7, _0x30a87e) => cloneExistingIcon(_0x1ef1d7, _0x30a87e, map);
  function _0x447511(element_275c59, _0x585b79, _0x4a1e7f = "") {
    const _0x3bc077 = _0x3857a4(_0x585b79, _0x4a1e7f);
    if (_0x3bc077) {
      element_275c59.appendChild(_0x3bc077);
    }
    return _0x3bc077;
  }
  let _0x3f8216 = "all";
  let _0x234bba = "";
  let _0x39ce90 = false;
  let _0x5db663 = null;
  const nodeManagerListSnapshot = createNodeManagerListSnapshot();
  const map2 = new Map();
  let _0x30fd3c = null;
  let _0x2dcc8b = null;
  let _0x48030b = false;
  let nodeManagerModel = buildNodeManagerModel({
    nodes: {}
  });
  const set = new Set();
  const set2 = new Set();
  const map3 = new Map();
  const _0x49250f = [];
  let element_3d51a2 = null;
  const _0x55b438 = () => ({
    maxZoom: 1.15,
    viewportInsets: resolveNodeManagerViewportInsets({
      placement: element_3d51a2?.dataset?.placement,
      panelRect: element_3d51a2?.getBoundingClientRect?.(),
      canvasRect: canvasStage?.getBoundingClientRect?.()
    })
  });
  const nodeManagerDragController = createNodeManagerDragController({
    graphStore: _0x3cf865,
    wrap: wrap,
    canvasStage: canvasStage,
    executeCanvasCommand: _0x3a6360,
    onDuplicateFailed: _0x363f6a => {
      showToast?.(_0x363f6a?.message || t("nodeManager.toasts.duplicateFailed"), "error");
    },
    onDuplicated: _0x3750d4 => {
      _0x3bdf49?.focusNode?.(_0x3750d4, 96, 240, _0x55b438());
    }
  });
  _0x49250f.push(() => nodeManagerDragController.destroy());
  element_3d51a2 = createElement("section", "node-manager-panel canvas-toolbar-panel-surface", {
    id: "nodeManagerPanel",
    role: "complementary",
    "aria-hidden": "true",
    "data-ui-stop": "1"
  });
  const element = createElement("h2", "node-manager-visually-hidden");
  const element2 = createElement("div", "node-manager-project-row");
  const element3 = createElement("div", "node-manager-project-name-host");
  const element4 = createElement("button", "node-manager-project-name", {
    type: "button"
  });
  const element5 = createElement("span", "node-manager-project-name-text", {
    "data-tooltip-overflow": "true"
  });
  element4.append(element5);
  element3.appendChild(element4);
  const element6 = createElement("button", "node-manager-icon-button node-manager-header-collapse", {
    type: "button"
  });
  _0x447511(element6, "collapse", "node-manager-collapse-icon");
  element2.append(element3, element6);
  const element7 = createElement("div", "node-manager-controls");
  const element8 = createElement("div", "node-manager-default-controls");
  const element9 = createElement("span", "node-manager-list-title");
  const element10 = createElement("button", "node-manager-icon-button node-manager-group-toggle", {
    type: "button"
  });
  _0x447511(element10, "chevron", "node-manager-group-toggle-icon");
  const element11 = createElement("button", "node-manager-filter-button", {
    type: "button",
    "aria-haspopup": "menu",
    "aria-expanded": "false"
  });
  const element12 = createElement("span", "node-manager-filter-label");
  const _0xcda5c3 = _0x3857a4("chevron", "node-manager-filter-chevron");
  element11.appendChild(element12);
  if (_0xcda5c3) {
    element11.appendChild(_0xcda5c3);
  }
  const element13 = createElement("button", "node-manager-icon-button", {
    type: "button"
  });
  _0x447511(element13, "search");
  element8.append(element9, element10, element11, element13);
  const element14 = createElement("div", "node-manager-search-controls");
  const element15 = createElement("label", "node-manager-search-field");
  const element16 = createElement("input", "node-manager-search-input", {
    type: "search",
    autocomplete: "off",
    spellcheck: "false"
  });
  _0x447511(element15, "search", "node-manager-search-field-icon");
  element15.appendChild(element16);
  const element17 = createElement("button", "node-manager-icon-button node-manager-search-filter-button", {
    type: "button",
    "aria-haspopup": "menu",
    "aria-expanded": "false"
  });
  _0x447511(element17, "filter", "node-manager-filter-search-icon");
  const element18 = createElement("button", "node-manager-icon-button", {
    type: "button"
  });
  _0x447511(element18, "close");
  element14.append(element15, element17, element18);
  element7.append(element8, element14);
  const element19 = createElement("div", "node-manager-list", {
    role: "list",
    tabindex: "0"
  });
  const element20 = createElement("footer", "node-manager-footer");
  const element21 = createElement("button", "node-manager-collapse-button", {
    type: "button"
  });
  _0x447511(element21, "collapse", "node-manager-collapse-icon");
  const element22 = createElement("span", "node-manager-collapse-label");
  element21.appendChild(element22);
  const element23 = createElement("span", "node-manager-total");
  element20.append(element21, element23);
  element_3d51a2.append(element, element2, element7, element19, element20);
  wrap.appendChild(element_3d51a2);
  function _0x22d5f8() {
    return element_3d51a2.classList.contains("show");
  }
  function _0x3ffaba() {
    _0x5db663?.close?.({
      restoreFocus: false
    });
    _0x5db663 = null;
  }
  function _0x1f1cb8(_0x2b1c4e) {
    const nodeManagerPlacement = normalizeNodeManagerPlacement(_0x2b1c4e);
    element_3d51a2.dataset.placement = nodeManagerPlacement;
    return nodeManagerPlacement;
  }
  function _0x499abe() {
    const projectName = getProjectName();
    element5.textContent = projectName;
    element5.setAttribute("data-tooltip", projectName);
  }
  function _0x5aeaac() {
    const groupIds = nodeManagerModel.groupIds || [];
    const _0x255ba7 = groupIds.length > 0 && groupIds.every(_0x58cec8 => set.has(_0x58cec8));
    const _0x4c2941 = t(_0x255ba7 ? "nodeManager.expandAll" : "nodeManager.collapseAll");
    element10.hidden = groupIds.length === 0;
    element10.classList.toggle("is-expand-action", _0x255ba7);
    element10.setAttribute("aria-label", _0x4c2941);
    element10.title = _0x4c2941;
  }
  function _0x596497() {
    element.textContent = t("nodeManager.title");
    element_3d51a2.setAttribute("aria-label", t("nodeManager.title"));
    element4.setAttribute("aria-label", t("nodeManager.renameProjectAria"));
    element9.textContent = t("nodeManager.listTitle");
    element19.setAttribute("aria-label", t("nodeManager.listAria"));
    element13.setAttribute("aria-label", t("nodeManager.search"));
    element13.title = t("nodeManager.search");
    element16.placeholder = t("nodeManager.searchPlaceholder");
    element16.setAttribute("aria-label", t("nodeManager.search"));
    element18.setAttribute("aria-label", t("nodeManager.closeSearch"));
    element18.title = t("nodeManager.closeSearch");
    element11.setAttribute("aria-label", t("nodeManager.filter"));
    element11.title = t("nodeManager.filter");
    element17.setAttribute("aria-label", t("nodeManager.filter"));
    element17.title = t("nodeManager.filter");
    element12.textContent = t("nodeManager.filters." + _0x3f8216);
    element21.setAttribute("aria-label", t("nodeManager.collapsePanel"));
    element21.title = t("nodeManager.collapsePanel");
    element6.setAttribute("aria-label", t("nodeManager.collapsePanel"));
    element6.title = t("nodeManager.collapsePanel");
    element22.textContent = t("nodeManager.collapsePanel");
    element23.textContent = t("nodeManager.total", {
      count: nodeManagerModel.totalNodeCount || 0
    });
    _0x499abe();
    _0x5aeaac();
  }
  function _0x578250() {
    if (!_0x22d5f8()) {
      return;
    }
    const set3 = new Set(getStoreState(_0x3cf865).selectedNodeIds || []);
    element19.querySelectorAll(".node-manager-row[data-node-id]").forEach(element_150676 => {
      const _0x478880 = set3.has(element_150676.dataset.nodeId);
      element_150676.classList.toggle("is-selected", _0x478880);
      const _0x338f6 = element_150676.querySelector(".node-manager-row-main");
      if (_0x478880) {
        _0x338f6?.setAttribute("aria-current", "true");
      } else {
        _0x338f6?.removeAttribute("aria-current");
      }
    });
  }
  function _0x1e9d96(_0x4b3587) {
    const _0x4e8c37 = String(_0x4b3587 || "");
    return Array.from(element19.querySelectorAll(".node-manager-row[data-node-id]")).find(_0x1b72dd => _0x1b72dd.dataset.nodeId === _0x4e8c37) || null;
  }
  function _0xe382b5(_0x40ff08, _0x4865a5) {
    const _0x850744 = _0x4865a5 === "group" ? "folder" : ICON_SELECTORS[_0x4865a5] ? _0x4865a5 : "node";
    _0x447511(_0x40ff08, _0x850744, "node-manager-thumb-fallback-icon");
  }
  function _0x27e6af(_0x388d47, _0x201f68) {
    const element24 = createElement("span", "node-manager-thumb is-" + _0x388d47.category);
    if (_0x388d47.kind === "group") {
      element24.classList.add("node-manager-folder-icon");
      element24.innerHTML = MATERIAL_FOLDER_ICON_MARKUP;
      return element24;
    }
    if (!_0x201f68) {
      _0xe382b5(element24, _0x388d47.category);
      return element24;
    }
    const element25 = createElement("img", "node-manager-thumb-image", {
      src: _0x201f68,
      alt: "",
      loading: "lazy",
      decoding: "async",
      draggable: "false"
    });
    element25.addEventListener("error", () => {
      element25.remove();
      _0xe382b5(element24, _0x388d47.category);
    }, {
      once: true
    });
    element24.appendChild(element25);
    if (_0x388d47.category === "video") {
      const element26 = createElement("span", "node-manager-video-badge");
      if (_0x447511(element26, "videoPlay")) {
        element24.appendChild(element26);
      }
    }
    return element24;
  }
  function _0x5ef07d(_0x209d93) {
    const elementById = document.getElementById(_0x209d93);
    const _0x4029c8 = elementById?.querySelector?.("video");
    if (_0x4029c8 && _0x4029c8.paused === false) {
      return true;
    }
    const _0x51c663 = elementById?.querySelector?.(".video-play-btn");
    if (_0x51c663) {
      _0x51c663.click();
      return true;
    }
    if (_0x4029c8?.play) {
      Promise.resolve(_0x4029c8.play()).catch(() => {});
      return true;
    }
    return false;
  }
  function _0x27952a(_0x5ea14c) {
    const _0x1286d5 = performance.now();
    const _0x1095a2 = () => {
      if (_0x5ef07d(_0x5ea14c)) {
        return;
      }
      if (performance.now() - _0x1286d5 < VIDEO_PLAY_RETRY_MS) {
        requestAnimationFrame(_0x1095a2);
      }
    };
    window.setTimeout(_0x1095a2, 280);
  }
  function _0x1bc081(_0x3f9994) {
    const _0x4ddaad = _0x3a6360?.("node.select", {
      ids: [_0x3f9994.id]
    });
    if (_0x4ddaad?.ok === false) {
      return;
    }
    if (_0x3f9994.category === "video") {
      _0x5ef07d(_0x3f9994.id);
    }
    _0x3bdf49?.focusNode?.(_0x3f9994.id, 96, 320, _0x55b438());
    if (_0x3f9994.category === "video") {
      _0x27952a(_0x3f9994.id);
    }
  }
  function _0x30a3f5(_0x2055ba, _0x330683) {
    const element_4238f0 = _0x1e9d96(_0x2055ba);
    if (!element_4238f0) {
      return;
    }
    element_4238f0.classList.toggle("is-busy", _0x330683);
    element_4238f0.setAttribute("aria-busy", String(_0x330683));
    element_4238f0.querySelector(".node-manager-row-spinner")?.remove();
    if (_0x330683) {
      const element24 = createElement("span", "project-package-loading-spinner node-manager-row-spinner", {
        "aria-hidden": "true"
      });
      element_4238f0.appendChild(element24);
    }
  }
  function _0x28b410() {
    _0x30fd3c?.cancel();
  }
  function _0xc37659(_0xb7fda4) {
    _0x28b410();
    const element_a50d6b = _0x1e9d96(_0xb7fda4.id);
    const element_f0c344 = element_a50d6b?.querySelector(".node-manager-row-name");
    if (!element_a50d6b || !element_f0c344) {
      return;
    }
    const nodeManagerName = resolveNodeManagerName(getStoreState(_0x3cf865).nodes?.[_0xb7fda4.id], _0xb7fda4.id);
    const element24 = createElement("input", "node-manager-row-rename", {
      type: "text",
      "aria-label": t("nodeManager.actions.rename")
    });
    element24.value = nodeManagerName;
    element_f0c344.replaceChildren(element24);
    element_a50d6b.classList.add("is-renaming");
    let _0x266a1a = false;
    const _0x3aca24 = () => {
      _0x266a1a = true;
      _0x30fd3c = null;
      element_f0c344.textContent = resolveNodeManagerName(getStoreState(_0x3cf865).nodes?.[_0xb7fda4.id], _0xb7fda4.id);
      element_f0c344.dataset.tooltip = element_f0c344.textContent;
      element_a50d6b.classList.remove("is-renaming");
      map2.delete(_0xb7fda4.id);
    };
    _0x30fd3c = {
      id: _0xb7fda4.id,
      input: element24,
      cancel: _0x3aca24
    };
    const _0x4ed675 = () => {
      if (_0x266a1a || _0x48030b) {
        return;
      }
      const _0x275115 = String(element24.value || "").replace(/\s+/g, " ").trim();
      const isConnected = element24.isConnected;
      _0x3aca24();
      if (!isConnected) {
        return;
      }
      if (!_0x275115 || _0x275115 === nodeManagerName) {
        return;
      }
      const _0x32c0da = _0x3a6360?.("node.rename", {
        nodeId: _0xb7fda4.id,
        name: _0x275115
      });
      if (_0x32c0da?.ok === false) {
        showToast?.(_0x32c0da.message || t("nodeManager.toasts.renameFailed"), "error");
        _0x49391e();
      }
    };
    element24.addEventListener("pointerdown", event_12e4ab => event_12e4ab.stopPropagation());
    element24.addEventListener("keydown", event => {
      if (event.isComposing) {
        return;
      }
      if (event.key === "Enter") {
        event.preventDefault();
        event.stopPropagation();
        element24.blur();
      } else if (event.key === "Escape") {
        event.preventDefault();
        event.stopPropagation();
        _0x28b410();
        element_a50d6b.querySelector(".node-manager-row-main")?.focus({
          preventScroll: true
        });
      }
    });
    element24.addEventListener("blur", _0x4ed675);
    element24.focus();
    element24.select();
  }
  async function _0x4e6ab8(_0x48476d) {
    if (set2.has(_0x48476d.id)) {
      return;
    }
    set2.add(_0x48476d.id);
    _0x30a3f5(_0x48476d.id, true);
    try {
      await downloadNodeOutput({
        node: getStoreState(_0x3cf865).nodes?.[_0x48476d.id] || _0x48476d.node,
        nodeId: _0x48476d.id,
        showToast: showToast
      });
    } finally {
      set2.delete(_0x48476d.id);
      _0x30a3f5(_0x48476d.id, false);
    }
  }
  function _0x4af253(_0x377a8a) {
    const _0x5f293f = _0x3a6360?.("node.delete", {
      ids: [_0x377a8a.id]
    });
    if (_0x5f293f?.ok === false) {
      showToast?.(_0x5f293f.message || t("nodeManager.toasts.deleteFailed"), "error");
    }
  }
  function _0x29e1a2(_0x49732e, _0x55f3ce, _0x5dda33, _0x40ecbc) {
    const _0x468a58 = _0x40ecbc?.closest?.(".node-manager-more-button");
    if (_0x468a58?.getAttribute?.("aria-expanded") === "true") {
      _0x3ffaba();
      return;
    }
    _0x3ffaba();
    _0x468a58?.setAttribute?.("aria-expanded", "true");
    let _0x5f3dcd = null;
    _0x5f3dcd = showContextMenu(_0x55f3ce, _0x5dda33, [{
      label: t("nodeManager.actions.rename"),
      icon: "edit",
      shortcutActionId: "context-node-manager-rename",
      action: () => _0xc37659(_0x49732e)
    }, {
      label: t("nodeManager.actions.download"),
      icon: "download",
      disabled: _0x49732e.kind === "group" || set2.has(_0x49732e.id),
      shortcutActionId: "context-node-manager-download",
      action: () => void _0x4e6ab8(_0x49732e)
    }, {
      label: t("nodeManager.actions.delete"),
      icon: "delete",
      danger: true,
      shortcutActionId: "context-node-manager-delete",
      action: () => _0x4af253(_0x49732e)
    }], {
      ariaLabel: t("nodeManager.actions.menuAria", {
        name: _0x49732e.name
      }),
      ensureItemIcons: true,
      dismissOnOwnerPointerDown: _0x468a58 ? false : undefined,
      ownerElement: _0x468a58 || _0x40ecbc?.closest?.(".node-manager-row") || _0x40ecbc,
      ownerRoot: element19,
      restoreTarget: _0x40ecbc,
      sidebarSubmenuOwner: SIDEBAR_KEY,
      onClose: () => {
        _0x468a58?.setAttribute?.("aria-expanded", "false");
        if (_0x5db663 === _0x5f3dcd) {
          _0x5db663 = null;
        }
      }
    });
    _0x5db663 = _0x5f3dcd;
  }
  function _0x1975e3(_0x1dee24, _0x734610) {
    const _0x5e8703 = set2.has(_0x1dee24.id);
    const element24 = createElement("div", "node-manager-row is-" + _0x1dee24.kind, {
      role: "listitem",
      "aria-busy": String(_0x5e8703),
      "data-node-id": _0x1dee24.id
    });
    element24.classList.toggle("is-busy", _0x5e8703);
    element24.style.setProperty("--node-manager-indent", Math.max(0, _0x1dee24.depth) * 16 + "px");
    if (_0x1dee24.kind === "group") {
      element24.setAttribute("aria-expanded", String(!_0x1dee24.collapsed));
    }
    if (_0x1dee24.kind === "group") {
      const element25 = createElement("button", "node-manager-group-chevron", {
        type: "button",
        "aria-expanded": String(!_0x1dee24.collapsed),
        "aria-label": t(_0x1dee24.collapsed ? "nodeManager.expandGroup" : "nodeManager.collapseGroup", {
          name: _0x1dee24.name
        })
      });
      _0x447511(element25, "treeChevron");
      element25.classList.toggle("is-open", !_0x1dee24.collapsed);
      element25.addEventListener("click", event_3dc452 => {
        event_3dc452.preventDefault();
        event_3dc452.stopPropagation();
        if (set.has(_0x1dee24.id)) {
          set.delete(_0x1dee24.id);
        } else {
          set.add(_0x1dee24.id);
        }
        const _0x3c15b3 = !set.has(_0x1dee24.id);
        element24.setAttribute("aria-expanded", String(_0x3c15b3));
        element25.setAttribute("aria-expanded", String(_0x3c15b3));
        element25.setAttribute("aria-label", t(_0x3c15b3 ? "nodeManager.collapseGroup" : "nodeManager.expandGroup", {
          name: _0x1dee24.name
        }));
        element25.classList.toggle("is-open", _0x3c15b3);
        const _0x216265 = map3.get(_0x1dee24.id);
        if (_0x216265) {
          window.clearTimeout(_0x216265);
        }
        const matches = window.matchMedia?.("(prefers-reduced-motion: reduce)")?.matches;
        if (matches) {
          _0x5eb882();
          return;
        }
        map3.set(_0x1dee24.id, window.setTimeout(() => {
          map3.delete(_0x1dee24.id);
          _0x5eb882();
        }, GROUP_DISCLOSURE_MOTION_MS));
      });
      element24.appendChild(element25);
    } else {
      element24.appendChild(createElement("span", "node-manager-group-chevron-spacer"));
    }
    const element25 = createElement("button", "node-manager-row-main", {
      type: "button"
    });
    element25.appendChild(_0x27e6af(_0x1dee24, _0x734610));
    const _0x40c123 = _0x1dee24.name || t("nodeManager.unnamed");
    const element26 = createElement("span", "node-manager-row-name", {
      "data-tooltip": _0x40c123,
      "data-tooltip-overflow": "true"
    });
    element26.textContent = _0x40c123;
    element25.appendChild(element26);
    if (_0x1dee24.kind === "group") {
      const element27 = createElement("span", "node-manager-group-count");
      element27.textContent = t("nodeManager.groupCount", {
        count: _0x1dee24.childCount || 0
      });
      element25.appendChild(element27);
    } else {
      nodeManagerDragController.bindNodeRow({
        trigger: element25,
        row: element24,
        nodeId: _0x1dee24.id
      });
    }
    element25.addEventListener("click", () => _0x1bc081(_0x1dee24));
    element24.appendChild(element25);
    const element27 = createElement("button", "node-manager-more-button", {
      type: "button",
      "aria-haspopup": "menu",
      "aria-expanded": "false",
      "aria-label": t("nodeManager.actions.more"),
      title: t("nodeManager.actions.more")
    });
    _0x447511(element27, "more", "node-manager-more-icon");
    element27.addEventListener("click", event_3b87b7 => {
      event_3b87b7.preventDefault();
      event_3b87b7.stopPropagation();
      const boundingClientRect = element27.getBoundingClientRect();
      _0x29e1a2(_0x1dee24, boundingClientRect.right, boundingClientRect.bottom + 4, element27);
    });
    element24.appendChild(element27);
    if (_0x5e8703) {
      element24.appendChild(createElement("span", "project-package-loading-spinner node-manager-row-spinner", {
        "aria-hidden": "true"
      }));
    }
    element24.addEventListener("contextmenu", event => {
      if (event.target?.closest?.("input")) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      _0x29e1a2(_0x1dee24, event.clientX, event.clientY, element25);
    });
    return element24;
  }
  function _0x49391e({
    force = false
  } = {}) {
    const storeState = getStoreState(_0x3cf865);
    const _0x38f281 = nodeManagerListSnapshot.read(storeState.nodes || {});
    if (!force && !_0x38f281.changed) {
      return;
    }
    map.clear();
    const scrollTop = element19.scrollTop;
    const scrollLeft = element19.scrollLeft;
    nodeManagerModel = buildNodeManagerModel({
      nodes: storeState.nodes || {},
      filter: _0x3f8216,
      query: _0x234bba,
      collapsedGroupIds: set
    });
    const _0x144968 = [];
    const set3 = new Set(nodeManagerModel.items.map(_0x1139bb => _0x1139bb.id));
    if (_0x30fd3c && !set3.has(_0x30fd3c.id)) {
      _0x28b410();
    }
    if (nodeManagerModel.items.length === 0) {
      const element24 = createElement("div", "node-manager-empty", {
        role: "status"
      });
      element24.textContent = t("nodeManager.empty");
      _0x144968.push(element24);
    } else {
      nodeManagerModel.items.forEach(_0x5e071f => {
        const _0x4f2fcc = _0x38f281.byId.get(_0x5e071f.id);
        const _0x501794 = JSON.stringify([_0x5e071f.name, _0x5e071f.kind, _0x5e071f.depth, _0x5e071f.childCount, _0x5e071f.collapsed, t("nodeManager.actions.more")]);
        let _0x2cc855 = map2.get(_0x5e071f.id);
        if (!_0x2cc855 || (_0x2cc855.signature !== _0x501794 || _0x2cc855.presentation !== _0x4f2fcc) && _0x30fd3c?.id !== _0x5e071f.id) {
          _0x2cc855 = {
            signature: _0x501794,
            presentation: _0x4f2fcc,
            row: _0x1975e3(_0x5e071f, _0x4f2fcc?.coverUrl || "")
          };
          map2.set(_0x5e071f.id, _0x2cc855);
        }
        _0x144968.push(_0x2cc855.row);
      });
    }
    _0x3ffaba();
    const input = _0x30fd3c?.input;
    const _0x471d82 = input && document.activeElement === input;
    const _0x3d2ec7 = _0x471d82 ? [input.selectionStart, input.selectionEnd] : null;
    _0x48030b = true;
    try {
      let firstChild = element19.firstChild;
      for (const _0x2e2888 of _0x144968) {
        if (_0x2e2888 !== firstChild) {
          element19.insertBefore(_0x2e2888, firstChild);
        }
        firstChild = _0x2e2888.nextSibling;
      }
      while (firstChild) {
        const nextSibling = firstChild.nextSibling;
        firstChild.remove();
        firstChild = nextSibling;
      }
      if (_0x471d82 && input.isConnected && document.activeElement !== input) {
        input.focus({
          preventScroll: true
        });
        input.setSelectionRange(..._0x3d2ec7);
      }
    } finally {
      _0x48030b = false;
    }
    for (const _0x988728 of map2.keys()) {
      if (!set3.has(_0x988728)) {
        map2.delete(_0x988728);
      }
    }
    element19.scrollTop = scrollTop;
    element19.scrollLeft = scrollLeft;
    element12.textContent = t("nodeManager.filters." + _0x3f8216);
    element23.textContent = t("nodeManager.total", {
      count: nodeManagerModel.totalNodeCount
    });
    _0x5aeaac();
    _0x578250();
  }
  function _0x5eb882() {
    _0x49391e({
      force: true
    });
  }
  function _0x80daad(element_482490 = element11) {
    if (element_482490.getAttribute("aria-expanded") === "true") {
      _0x3ffaba();
      return;
    }
    _0x3ffaba();
    element_482490.setAttribute("aria-expanded", "true");
    const boundingClientRect = element_482490.getBoundingClientRect();
    let _0x54d38e = null;
    _0x54d38e = showContextMenu(boundingClientRect.left, boundingClientRect.bottom + 4, NODE_MANAGER_FILTERS.map(_0x3022d7 => ({
      label: t("nodeManager.filters." + _0x3022d7),
      checked: _0x3022d7 === _0x3f8216,
      action: () => {
        if (_0x3022d7 === _0x3f8216) {
          return;
        }
        _0x3f8216 = _0x3022d7;
        _0x5eb882();
      }
    })), {
      ariaLabel: t("nodeManager.filter"),
      dismissOnOwnerPointerDown: false,
      ownerElement: element_482490,
      ownerRoot: element7,
      restoreTarget: element_482490,
      sidebarSubmenuOwner: SIDEBAR_KEY,
      onClose: () => {
        element_482490.setAttribute("aria-expanded", "false");
        if (_0x5db663 === _0x54d38e) {
          _0x5db663 = null;
        }
      }
    });
    _0x5db663 = _0x54d38e;
  }
  function _0x9462d7(_0x205408, {
    clear = false,
    focus = true
  } = {}) {
    _0x39ce90 = _0x205408 === true;
    if (clear) {
      _0x234bba = "";
      element16.value = "";
    }
    element_3d51a2.classList.toggle("is-searching", _0x39ce90);
    if (focus && _0x39ce90) {
      requestAnimationFrame(() => element16.focus());
    }
    _0x5eb882();
  }
  function _0xffa3a5() {
    _0x2dcc8b?.();
    const _0x54fbf0 = window.CanvasTabManager?.getActiveCanvasId?.();
    const projectName = getProjectName();
    const element24 = createElement("input", "node-manager-project-rename", {
      type: "text",
      "aria-label": t("nodeManager.projectNameAria")
    });
    element24.value = projectName;
    element3.replaceChildren(element24);
    let _0x53828f = false;
    let _0x6ac0b0 = false;
    const _0xed80e3 = () => {
      if (_0x2dcc8b === _0x3cad01) {
        _0x2dcc8b = null;
        element2.removeAttribute("aria-busy");
      }
      element3.replaceChildren(element4);
      _0x499abe();
    };
    const _0x3cad01 = () => {
      if (_0x53828f) {
        return;
      }
      _0x53828f = true;
      _0xed80e3();
    };
    _0x2dcc8b = _0x3cad01;
    const _0x194a27 = async () => {
      if (_0x53828f || _0x6ac0b0) {
        return;
      }
      if (window.CanvasTabManager?.getActiveCanvasId?.() !== _0x54fbf0) {
        _0x3cad01();
        return;
      }
      const _0x4f6dd1 = String(element24.value || "").replace(/\s+/g, " ").trim();
      if (!_0x4f6dd1 || _0x4f6dd1 === projectName) {
        _0x3cad01();
        return;
      }
      _0x6ac0b0 = true;
      element24.disabled = true;
      element2.setAttribute("aria-busy", "true");
      const element25 = createElement("span", "project-package-loading-spinner node-manager-project-spinner", {
        "aria-hidden": "true"
      });
      element3.appendChild(element25);
      try {
        const _0x18bccc = await Promise.resolve(_0x1ecaec?.(_0x4f6dd1));
        if (_0x53828f) {
          return;
        }
        if (!_0x18bccc) {
          throw new Error(t("nodeManager.toasts.projectRenameFailed"));
        }
        _0x53828f = true;
        _0xed80e3();
      } catch (error_234f22) {
        if (_0x53828f) {
          return;
        }
        _0x6ac0b0 = false;
        element24.disabled = false;
        element25.remove();
        showToast?.(error_234f22?.message || t("nodeManager.toasts.projectRenameFailed"), "error");
        element24.focus();
        element24.select();
      } finally {
        if (!_0x2dcc8b || _0x2dcc8b === _0x3cad01) {
          element2.removeAttribute("aria-busy");
        }
      }
    };
    element24.addEventListener("keydown", event => {
      if (event.isComposing) {
        return;
      }
      if (event.key === "Enter") {
        event.preventDefault();
        event.stopPropagation();
        _0x194a27();
      } else if (event.key === "Escape") {
        event.preventDefault();
        event.stopPropagation();
        _0x3cad01();
      }
    });
    element24.addEventListener("blur", () => void _0x194a27());
    element24.focus();
    element24.select();
  }
  function _0x45e7ee() {
    element_3d51a2.classList.add("show");
    element_3d51a2.setAttribute("aria-hidden", "false");
    wrap.classList.add("node-manager-open");
    _0x596497();
    _0x49391e({
      force: true
    });
  }
  function _0x1d935a() {
    _0x28b410();
    _0x2dcc8b?.();
    const _0x2262cf = element_3d51a2.contains(document.activeElement);
    _0x3ffaba();
    element_3d51a2.classList.remove("show");
    element_3d51a2.setAttribute("aria-hidden", "true");
    wrap.classList.remove("node-manager-open");
    if (_0x2262cf) {
      requestAnimationFrame(() => button.focus());
    }
  }
  registerSidebarSubmenu({
    key: SIDEBAR_KEY,
    button: button,
    panel: element_3d51a2,
    open: _0x45e7ee,
    close: _0x1d935a,
    isOpen: _0x22d5f8,
    closeOnOutsidePointerDown: false,
    ignorePointerDown: _0xc6bbbb => !!_0xc6bbbb?.target?.closest?.("[data-sidebar-submenu-owner=\"" + SIDEBAR_KEY + "\"]")
  });
  button.removeAttribute("aria-haspopup");
  element4.addEventListener("click", _0xffa3a5);
  element13.addEventListener("click", () => _0x9462d7(true));
  element18.addEventListener("click", () => _0x9462d7(false, {
    clear: true,
    focus: false
  }));
  element11.addEventListener("click", () => _0x80daad(element11));
  element17.addEventListener("click", () => _0x80daad(element17));
  element10.addEventListener("click", () => {
    const groupIds = nodeManagerModel.groupIds || [];
    const _0x4f892d = groupIds.length > 0 && groupIds.every(_0x430e84 => set.has(_0x430e84));
    if (_0x4f892d) {
      set.clear();
    } else {
      groupIds.forEach(_0x19fb41 => set.add(_0x19fb41));
    }
    _0x5eb882();
  });
  element21.addEventListener("click", () => closeSidebarSubmenu(SIDEBAR_KEY));
  element6.addEventListener("click", () => closeSidebarSubmenu(SIDEBAR_KEY));
  element16.addEventListener("input", () => {
    _0x234bba = element16.value;
    _0x5eb882();
  });
  element16.addEventListener("keydown", event => {
    if (event.key !== "Escape") {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x9462d7(false, {
      clear: true,
      focus: false
    });
    element13.focus();
  });
  _0x49250f.push(installScrollableWheelBoundary(element19, {
    getAxis: () => element_3d51a2.dataset.placement === "bottom" ? "horizontal" : "vertical"
  }));
  _0x49250f.push(() => {
    map3.forEach(_0x42931d => window.clearTimeout(_0x42931d));
    map3.clear();
  });
  const _0x11204a = _0x3cf865.subscribeSelector?.(_0x2d737b => Number(_0x2d737b._nodesRev || 0), () => {
    if (!_0x22d5f8()) {
      return;
    }
    _0x49391e();
  });
  const _0x57ada7 = _0x3cf865.subscribeSelector?.(_0x3862fb => (_0x3862fb.selectedNodeIds || []).join("|"), _0x578250);
  const _0x53a125 = _0x3850c2?.subscribeSelector?.(_0x1936e5 => normalizeNodeManagerPlacement(_0x1936e5.ui?.nodeManagerPlacement), _0x1f1cb8);
  _0x49250f.push(_0x11204a, _0x57ada7, _0x53a125);
  const _0x318ca6 = _0x381529 => _0x1f1cb8(_0x381529?.detail?.placement);
  const _0x3285d9 = () => {
    _0x28b410();
    _0x2dcc8b?.();
    _0x499abe();
    nodeManagerListSnapshot.clear();
    if (_0x22d5f8()) {
      _0x49391e({
        force: true
      });
    }
  };
  const _0x500664 = () => {
    _0x596497();
    if (_0x22d5f8()) {
      _0x5eb882();
    }
  };
  window.addEventListener(NODE_MANAGER_PLACEMENT_EVENT, _0x318ca6);
  window.addEventListener("aicanvas:active-canvas-changed", _0x3285d9);
  window.addEventListener("aicanvas:locale-change", _0x500664);
  _0x49250f.push(() => window.removeEventListener(NODE_MANAGER_PLACEMENT_EVENT, _0x318ca6));
  _0x49250f.push(() => window.removeEventListener("aicanvas:active-canvas-changed", _0x3285d9));
  _0x49250f.push(() => window.removeEventListener("aicanvas:locale-change", _0x500664));
  const elementById = document.getElementById("projectNameText");
  const _0x2d3b70 = elementById && typeof MutationObserver === "function" ? new MutationObserver(_0x499abe) : null;
  _0x2d3b70?.observe(elementById, {
    childList: true,
    characterData: true,
    subtree: true
  });
  _0x49250f.push(() => _0x2d3b70?.disconnect());
  _0x1f1cb8(getStoreState(_0x3850c2).ui?.nodeManagerPlacement);
  _0x596497();
  _0x49391e({
    force: true
  });
  return {
    panel: element_3d51a2,
    open: () => _0x45e7ee(),
    close: () => closeSidebarSubmenu(SIDEBAR_KEY),
    destroy() {
      _0x1d935a();
      map2.clear();
      nodeManagerListSnapshot.clear();
      map.clear();
      _0x49250f.forEach(_0x566798 => _0x566798?.());
      element_3d51a2.remove();
    }
  };
}
