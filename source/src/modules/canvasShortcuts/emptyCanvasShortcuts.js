import { fetchCanvasShortcuts, saveCanvasShortcuts } from "../../../api/canvasShortcutsApi.js";
import { getViewportScreenCenter, screenToWorld } from "../../core/math.js";
import { canManageCanvasShortcuts, createShortcutCatalogStore } from "./shortcutCatalog.js";
import { captureShortcutGraph, insertShortcutGraph } from "./shortcutGraph.js";
import { createShortcutLibraryView } from "./shortcutLibraryView.js";
export function initEmptyCanvasShortcuts({
  store: _0x4f2aea,
  executeCommand: _0x57e2bc,
  focusNodes: _0x13fc57,
  commit: _0x6ad210,
  getNodeDefaultSize: _0x32d7df
}) {
  const elementById = document.getElementById("emptyHint");
  if (!elementById) {
    return;
  }
  const shortcutLibraryView = createShortcutLibraryView(elementById, {
    onActivate: _0x1dbb85
  });
  const shortcutCatalogStore = createShortcutCatalogStore({
    load: fetchCanvasShortcuts,
    save: saveCanvasShortcuts,
    canManage: canManageCanvasShortcuts
  });
  const _0x19dabc = () => shortcutLibraryView.render(shortcutCatalogStore.getState().catalog);
  const _0x23cd57 = _0x3db4aa => {
    if (!window._isAppLoaded || _0x3db4aa > 0) {
      shortcutLibraryView.close();
    }
    elementById.classList.toggle("hidden", !window._isAppLoaded || _0x3db4aa > 0);
  };
  window._checkEmptyHint = () => _0x23cd57(_0x4f2aea.getStateRaw()._nodeCount || 0);
  _0x4f2aea.subscribeSelector(_0x2319cd => _0x2319cd._nodeCount || 0, _0x23cd57);
  window._checkEmptyHint();
  shortcutCatalogStore.subscribe(_0x19dabc);
  _0x19dabc();
  shortcutCatalogStore.load().catch(_0x4311e4 => console.warn("Canvas shortcuts:", _0x4311e4.message));
  let _0x263dfc = false;
  elementById.addEventListener("dblclick", event_369d02 => event_369d02.stopPropagation());
  elementById.addEventListener("click", event_4f0683 => {
    event_4f0683.stopPropagation();
    const _0x22b76d = event_4f0683.target.closest("[data-shortcut-id]");
    if (!_0x22b76d || _0x263dfc) {
      return;
    }
    const item = shortcutLibraryView.resolveItem(_0x22b76d);
    if (item) {
      _0x1dbb85(item, _0x22b76d);
    }
  });
  async function _0x1dbb85(_0x594727, _0x9ece9) {
    if (_0x263dfc) {
      return;
    }
    _0x263dfc = true;
    _0x9ece9.disabled = true;
    try {
      const viewport = _0x4f2aea.getState().viewport;
      const viewportScreenCenter = getViewportScreenCenter(viewport, window.innerWidth, window.innerHeight);
      const _0x395179 = screenToWorld(viewportScreenCenter.x, viewportScreenCenter.y, viewport);
      if (_0x594727.action.kind === "node") {
        const _0x406982 = _0x32d7df(_0x594727.action.nodeType);
        _0x57e2bc("create_node", {
          type: _0x594727.action.nodeType,
          x: _0x395179.x - _0x406982.width / 2,
          y: _0x395179.y - _0x406982.height / 2
        });
      } else {
        const _0x44ada5 = insertShortcutGraph({
          store: _0x4f2aea,
          graph: _0x594727.action.graph,
          center: _0x395179,
          commit: _0x6ad210
        });
        _0x13fc57(_0x44ada5, 80, 250);
      }
    } catch (error_2b23e6) {
      window.showToast?.(error_2b23e6.message || "模板添加失败", "error");
    } finally {
      _0x263dfc = false;
      _0x9ece9.disabled = false;
    }
  }
  let _0x852743 = false;
  window.addEventListener("v2:canvas-node-menu-items", _0x4603e3 => {
    const {
      nodeIds: nodeIds,
      items: items
    } = _0x4603e3.detail || {};
    if (!canManageCanvasShortcuts() || !nodeIds?.length || !Array.isArray(items)) {
      return;
    }
    const _0x1ad1e2 = [...nodeIds];
    items.push({
      label: "加入快捷模板",
      icon: "add-to-library",
      action: () => window.dispatchEvent(new CustomEvent("canvas-shortcuts:manage", {
        detail: {
          nodeIds: _0x1ad1e2
        }
      }))
    });
  });
  window.addEventListener("canvas-shortcuts:manage", async _0x51d95a => {
    if (!canManageCanvasShortcuts() || _0x852743 || document.getElementById("canvasShortcutsManager")) {
      return;
    }
    _0x852743 = true;
    const elementById2 = document.getElementById("devEntryShortcutsBtn");
    elementById2?.setAttribute("aria-busy", "true");
    if (elementById2) {
      elementById2.disabled = true;
    }
    try {
      const _0x14aadb = Array.isArray(_0x51d95a.detail?.nodeIds) ? captureShortcutGraph(_0x4f2aea, _0x51d95a.detail.nodeIds) : null;
      await shortcutCatalogStore.load();
      const {
        openShortcutManager: openShortcutManager
      } = await import("./shortcutManager.js");
      if (canManageCanvasShortcuts()) {
        openShortcutManager({
          catalogStore: shortcutCatalogStore,
          canvasStore: _0x4f2aea,
          initialGraph: _0x14aadb,
          returnFocus: document.getElementById("devEntryShortcutsBtn")
        });
      }
    } catch (error_51ba1a) {
      window.showToast?.(error_51ba1a.message || "快捷方式加载失败", "error");
    } finally {
      _0x852743 = false;
      elementById2?.removeAttribute("aria-busy");
      if (elementById2) {
        elementById2.disabled = false;
      }
    }
  });
}
