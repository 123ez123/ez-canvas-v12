import { screenToWorld, worldToScreen, projectPointToViewportEdge, spreadViewportBoundaryPoint } from "../../core/math.js";
import { loadCursorMetrics } from "../../../api/cursorAssetApi.js";
import { readOffscreenMembers, subscribeCollaborationPreferences } from "./collaborationPreferences.js";
import { collaborationMemberColor } from "./collaborationMemberColor.js";
import { drawCollaborationMediaStatus } from "./collaborationMediaStatus.js";
import { getViewportPanPreview, VIEWPORT_PAN_PREVIEW_FRAME_EVENT } from "../../core/viewportPanPreview.js";
import { readNodeGeometryPreview, subscribeNodeGeometryPreview } from "../../core/nodeGeometryPreview.js";
import { createCollaborationGeometry } from "./collaborationGeometry.js";
export function createCollaborationPresence({
  store: _0x40056c,
  getSession: _0x2a6978,
  drawComments = () => {},
  documentObject = document,
  windowObject = window
}) {
  const element = documentObject.createElement("div");
  element.className = "collaboration-presence";
  element.setAttribute("aria-label", "协作成员位置");
  documentObject.body.append(element);
  const map = new Map();
  const collaborationGeometry = createCollaborationGeometry({
    store: _0x40056c,
    getSession: _0x2a6978,
    windowObject: windowObject
  });
  const map2 = new Map();
  let _0x58b16e = null;
  let _0x2fb62d = null;
  let _0xfc2731 = null;
  let _0xedb2db = false;
  let _0x10d7f4 = "";
  let offscreenMembers = readOffscreenMembers();
  const _0x2656ef = () => ({
    ..._0x40056c.getStateRaw().viewport,
    ...getViewportPanPreview()
  });
  const _0x2246fb = () => {
    const _0x101a4a = documentObject.querySelector(".v2-canvas-stage");
    return _0x101a4a?.getBoundingClientRect() || {
      left: 0,
      top: 0,
      width: windowObject.innerWidth,
      height: windowObject.innerHeight
    };
  };
  function _0x1b59f3() {
    const propertyValue = windowObject.getComputedStyle(documentObject.documentElement).getPropertyValue("--pointer-cursor-image");
    const _0x22d7cd = propertyValue.match(/url\(["']?([^"')]+)["']?\)/)?.[1];
    if (!_0x22d7cd || _0x10d7f4 === _0x22d7cd) {
      return;
    }
    _0x10d7f4 = _0x22d7cd;
    loadCursorMetrics(_0x22d7cd).then(node => {
      if (_0xedb2db || _0x10d7f4 !== _0x22d7cd) {
        return;
      }
      element.style.setProperty("--member-cursor-width", node.width + "px");
      element.style.setProperty("--member-cursor-height", node.height + "px");
      element.style.setProperty("--member-hotspot-x", node.hotspot.x + "px");
      element.style.setProperty("--member-hotspot-y", node.hotspot.y + "px");
    }).catch(() => {});
  }
  const _0x3277dc = () => {
    _0xfc2731 = null;
    clearTimeout(_0x58b16e);
    _0x58b16e = null;
    collaborationGeometry.update();
    const _0x5b48d1 = _0x2a6978();
    const state = _0x5b48d1?.state;
    const _0x4f70ff = _0x2246fb();
    element.hidden = !state || _0x4f70ff.width <= 0 || _0x4f70ff.height <= 0;
    let _0x4c7374 = _0x2656ef();
    if (state?.locateView) {
      const locateView = state.locateView;
      state.locateView = null;
      state.followActorId = "";
      const _0x506c59 = worldToScreen(locateView.x, locateView.y, {
        ..._0x4c7374,
        zoom: locateView.zoom
      });
      _0x40056c.updateViewport(_0x4c7374.x + _0x4f70ff.left + _0x4f70ff.width / 2 - _0x506c59.x, _0x4c7374.y + _0x4f70ff.top + _0x4f70ff.height / 2 - _0x506c59.y, locateView.zoom);
      _0x4c7374 = _0x40056c.getStateRaw().viewport;
    }
    const _0x5822cb = state?.presence?.find(_0x4c30f8 => _0x4c30f8.actorId === state.locateActorId);
    if (_0x5822cb && Number.isFinite(_0x5822cb.x) && Number.isFinite(_0x5822cb.y)) {
      const _0x1dbec0 = worldToScreen(_0x5822cb.x, _0x5822cb.y, _0x4c7374);
      state.locateActorId = "";
      _0x40056c.updateViewport(_0x4c7374.x + _0x4f70ff.left + _0x4f70ff.width / 2 - _0x1dbec0.x, _0x4c7374.y + _0x4f70ff.top + _0x4f70ff.height / 2 - _0x1dbec0.y, _0x4c7374.zoom);
      _0x4c7374 = _0x40056c.getStateRaw().viewport;
    }
    const _0x35e082 = state?.presence?.find(_0x3c7228 => _0x3c7228.actorId === state.followActorId && _0x3c7228.clientId !== state.clientId && (!_0x3c7228.expiresAt || _0x3c7228.expiresAt * 1000 > Date.now()));
    if (state?.followActorId && !_0x35e082) {
      _0x5b48d1.follow("");
    }
    if (_0x35e082?.view) {
      const _0x127b43 = worldToScreen(_0x35e082.view.x, _0x35e082.view.y, {
        ..._0x4c7374,
        zoom: _0x35e082.view.zoom
      });
      const _0x2ffdc5 = _0x4c7374.x + _0x4f70ff.left + _0x4f70ff.width / 2 - _0x127b43.x;
      const _0x3cf7c9 = _0x4c7374.y + _0x4f70ff.top + _0x4f70ff.height / 2 - _0x127b43.y;
      if (Math.abs(_0x2ffdc5 - _0x4c7374.x) > 0.1 || Math.abs(_0x3cf7c9 - _0x4c7374.y) > 0.1 || _0x4c7374.zoom !== _0x35e082.view.zoom) {
        _0x40056c.updateViewport(_0x2ffdc5, _0x3cf7c9, _0x35e082.view.zoom);
      }
      _0x4c7374 = _0x40056c.getStateRaw().viewport;
    }
    const set = new Set();
    const _0x7ccea3 = [];
    const _0x595dca = (_0x2c7400, _0x4342cf) => {
      set.add(_0x2c7400);
      if (!map.has(_0x2c7400)) {
        const element2 = documentObject.createElement("div");
        element2.className = _0x4342cf;
        if (_0x4342cf === "collaboration-cursor") {
          const element3 = documentObject.createElement("span");
          element3.className = "collaboration-cursor-shape";
          const element4 = documentObject.createElement("span");
          element4.className = "collaboration-direction-arrow";
          const element5 = documentObject.createElement("span");
          element5.className = "collaboration-cursor-name";
          element2.append(element3, element4, element5);
          element2.addEventListener("click", () => _0x2a6978()?.locate(element2.dataset.actorId));
          element2.addEventListener("keydown", event => {
            if (event.key === "Enter" || event.key === " ") {
              event.preventDefault();
              _0x2a6978()?.locate(element2.dataset.actorId);
            }
          });
        }
        element.append(element2);
        map.set(_0x2c7400, element2);
      }
      return map.get(_0x2c7400);
    };
    for (const _0xb7e3e4 of state?.presence || []) {
      if (_0xb7e3e4.clientId === state.clientId) {
        continue;
      }
      if (_0xb7e3e4.expiresAt && _0xb7e3e4.expiresAt * 1000 < Date.now()) {
        continue;
      }
      const _0x28ba44 = collaborationMemberColor(state.members?.find(_0x50cff4 => _0x50cff4.id === _0xb7e3e4.actorId) || {
        id: _0xb7e3e4.actorId
      });
      const _0x543316 = Object.keys(state.locks || {}).filter(_0xbbe556 => state.locks[_0xbbe556].clientId === _0xb7e3e4.clientId && state.locks[_0xbbe556].expiresAt * 1000 > Date.now());
      for (const _0x29ff5e of new Set([...(_0xb7e3e4.selected || []), ..._0x543316])) {
        const nodeGeometryPreview = readNodeGeometryPreview(_0x29ff5e, _0x40056c.getStateRaw().nodes[_0x29ff5e]);
        if (!nodeGeometryPreview || !nodeGeometryPreview.width || !nodeGeometryPreview.height) {
          continue;
        }
        const _0x2fe934 = _0x595dca(_0xb7e3e4.clientId + ":" + _0x29ff5e, "collaboration-selection");
        const _0x515d5a = worldToScreen(nodeGeometryPreview.x, nodeGeometryPreview.y, _0x4c7374);
        _0x2fe934.style.transform = "translate(" + _0x515d5a.x + "px, " + _0x515d5a.y + "px)";
        _0x2fe934.style.width = nodeGeometryPreview.width * _0x4c7374.zoom + "px";
        _0x2fe934.style.height = nodeGeometryPreview.height * _0x4c7374.zoom + "px";
        _0x2fe934.dataset.member = _0x543316.includes(_0x29ff5e) ? _0xb7e3e4.name + " · 正在编辑" : _0xb7e3e4.name;
        _0x2fe934.dataset.nodeId = _0x29ff5e;
        _0x2fe934.style.setProperty("--member-color", _0x28ba44);
      }
      if (_0xb7e3e4.x == null || _0xb7e3e4.y == null) {
        continue;
      }
      const element_55a02d = _0x595dca(_0xb7e3e4.clientId, "collaboration-cursor");
      const _0x1621cb = worldToScreen(_0xb7e3e4.x, _0xb7e3e4.y, _0x4c7374);
      const _0x49244b = projectPointToViewportEdge(_0x1621cb, _0x4f70ff);
      const _0x5b260f = _0x49244b.outside ? spreadViewportBoundaryPoint(_0x49244b, _0x4f70ff, _0x7ccea3) : _0x1621cb;
      element_55a02d.style.transform = "translate(" + _0x5b260f.x + "px, " + _0x5b260f.y + "px)";
      element_55a02d.style.setProperty("--member-color", _0x28ba44);
      element_55a02d.style.setProperty("--member-direction", _0x49244b.angle + "deg");
      element_55a02d.classList.toggle("is-offscreen", _0x49244b.outside);
      element_55a02d.classList.toggle("is-right", _0x5b260f.x > _0x4f70ff.left + _0x4f70ff.width / 2);
      element_55a02d.classList.toggle("is-bottom", _0x5b260f.y > _0x4f70ff.top + _0x4f70ff.height - 60);
      const _0x4e180a = element_55a02d.querySelector(".collaboration-cursor-name");
      if (_0x4e180a.textContent !== _0xb7e3e4.name) {
        _0x4e180a.textContent = _0xb7e3e4.name;
      }
      element_55a02d.dataset.member = _0xb7e3e4.name;
      element_55a02d.dataset.actorId = _0xb7e3e4.actorId;
      element_55a02d.setAttribute("role", "button");
      element_55a02d.tabIndex = _0x49244b.outside && offscreenMembers ? 0 : -1;
      element_55a02d.setAttribute("aria-label", "定位 " + _0xb7e3e4.name);
      element_55a02d.hidden = _0x49244b.outside && !offscreenMembers;
    }
    const set2 = new Set(state?.editingPending || []);
    for (const _0x3130e2 of map2.keys()) {
      if (!set2.has(_0x3130e2)) {
        map2.delete(_0x3130e2);
      }
    }
    for (const _0x19fcd4 of set2) {
      if (!map2.has(_0x19fcd4)) {
        map2.set(_0x19fcd4, Date.now());
      }
      if (Date.now() - map2.get(_0x19fcd4) < 200) {
        continue;
      }
      const nodeGeometryPreview = readNodeGeometryPreview(_0x19fcd4, _0x40056c.getStateRaw().nodes[_0x19fcd4]);
      if (nodeGeometryPreview !== _0x40056c.getStateRaw().nodes[_0x19fcd4]) {
        continue;
      }
      if (!nodeGeometryPreview) {
        continue;
      }
      const element_5013d2 = _0x595dca("editing:" + _0x19fcd4, "collaboration-media-status collaboration-feedback is-pending");
      const _0x4001a5 = worldToScreen(nodeGeometryPreview.x, nodeGeometryPreview.y, _0x4c7374);
      element_5013d2.style.transform = "translate(" + _0x4001a5.x + "px, " + _0x4001a5.y + "px)";
      element_5013d2.textContent = "正在获取编辑权限…";
      element_5013d2.setAttribute("role", "status");
    }
    drawCollaborationMediaStatus({
      state: state,
      nodes: _0x40056c.getStateRaw().nodes,
      viewport: _0x4c7374,
      bounds: _0x4f70ff,
      entryFor: _0x595dca,
      getSession: _0x2a6978,
      documentObject: documentObject
    });
    drawComments({
      state: state,
      nodes: _0x40056c.getStateRaw().nodes,
      selected: _0x40056c.getStateRaw().selectedNodeIds,
      viewport: _0x4c7374,
      bounds: _0x4f70ff,
      entryFor: _0x595dca
    });
    for (const [_0xca62f0, _0x4f82c7] of map) {
      if (!set.has(_0xca62f0)) {
        _0x4f82c7.remove();
        map.delete(_0xca62f0);
      }
    }
    if (set2.size || collaborationGeometry.active()) {
      _0x58b16e = setTimeout(() => {
        if (!_0xedb2db && !_0xfc2731) {
          _0xfc2731 = windowObject.requestAnimationFrame(_0x3277dc);
        }
      }, 200);
    }
  };
  const _0x548ebe = () => {
    if (_0xedb2db) {
      return;
    }
    const _0x1e672b = _0x2656ef();
    const _0xd47504 = _0x2246fb();
    _0x2a6978()?.setPresence({
      ...(_0x2fb62d ? screenToWorld(_0x2fb62d.x, _0x2fb62d.y, _0x1e672b) : {}),
      view: {
        ...screenToWorld(_0xd47504.left + _0xd47504.width / 2, _0xd47504.top + _0xd47504.height / 2, _0x1e672b),
        zoom: _0x1e672b.zoom
      },
      selected: [...(_0x40056c.getStateRaw().selectedNodeIds || [])]
    });
    if (!_0xfc2731) {
      _0xfc2731 = windowObject.requestAnimationFrame(_0x3277dc);
    }
  };
  const _0x202c7f = subscribeCollaborationPreferences(_0x137877 => {
    offscreenMembers = _0x137877;
    _0x548ebe();
  });
  const _0x54cfb5 = subscribeNodeGeometryPreview(() => {
    if (!_0xedb2db && !_0xfc2731) {
      _0xfc2731 = windowObject.requestAnimationFrame(_0x3277dc);
    }
  });
  const mutationObserver = new windowObject.MutationObserver(_0x1b59f3);
  mutationObserver.observe(documentObject.documentElement, {
    attributes: true,
    attributeFilter: ["style", "class"]
  });
  _0x1b59f3();
  windowObject.addEventListener("resize", _0x548ebe);
  windowObject.addEventListener(VIEWPORT_PAN_PREVIEW_FRAME_EVENT, _0x548ebe);
  const _0x3aeebe = event => {
    if (!event.target.closest?.(".v2-canvas-stage")) {
      return;
    }
    _0x2fb62d = {
      x: event.clientX,
      y: event.clientY
    };
    _0x2a6978()?.setPresence(screenToWorld(_0x2fb62d.x, _0x2fb62d.y, _0x2656ef()));
  };
  documentObject.addEventListener("pointermove", _0x3aeebe, {
    passive: true
  });
  const _0x352715 = event => {
    if (event.type === "keydown" && ["Shift", "Control", "Alt", "Meta"].includes(event.key)) {
      return;
    }
    const _0xe775e5 = event.target.closest?.(".v2-canvas-stage, [data-node-id]") || event.type === "keydown" && event.target === documentObject.body;
    if (_0xe775e5 && _0x2a6978()?.state.followActorId) {
      _0x2a6978().follow("");
    }
  };
  const _0x55c0df = ["pointerdown", "wheel", "keydown"];
  for (const _0x19c148 of _0x55c0df) {
    documentObject.addEventListener(_0x19c148, _0x352715, {
      capture: true,
      passive: true
    });
  }
  const _0x4463e3 = _0x40056c.subscribeSelector(_0x428892 => [_0x428892._nodesRev, _0x428892.viewport.x, _0x428892.viewport.y, _0x428892.viewport.zoom, _0x428892.viewport._screenOriginX, _0x428892.viewport._screenOriginY, ...(_0x428892.selectedNodeIds || [])].join(":"), _0x548ebe);
  return {
    redraw: _0x548ebe,
    destroy() {
      _0xedb2db = true;
      clearTimeout(_0x58b16e);
      collaborationGeometry.clear();
      _0x4463e3();
      _0x202c7f();
      _0x54cfb5();
      mutationObserver.disconnect();
      windowObject.removeEventListener("resize", _0x548ebe);
      windowObject.removeEventListener(VIEWPORT_PAN_PREVIEW_FRAME_EVENT, _0x548ebe);
      documentObject.removeEventListener("pointermove", _0x3aeebe);
      for (const _0x8138b5 of _0x55c0df) {
        documentObject.removeEventListener(_0x8138b5, _0x352715, true);
      }
      if (_0xfc2731) {
        windowObject.cancelAnimationFrame(_0xfc2731);
      }
      element.remove();
    }
  };
}
