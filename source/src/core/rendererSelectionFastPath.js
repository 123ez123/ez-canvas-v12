function normalizeNumber(_0xaaed2f, _0x277b0 = 0) {
  if (Number.isFinite(_0xaaed2f)) {
    return _0xaaed2f;
  } else {
    return _0x277b0;
  }
}
function hasNodeRevision(_0x224c5f = {}) {
  return typeof _0x224c5f._nodesRev === "number" || typeof _0x224c5f._persistRev === "number";
}
export function createRendererSelectionFastPath({
  buildSelectionRelatedSets: _0x443c3d,
  cancelPendingRender: _0x2f881b,
  consumeViewport: _0x497c5b,
  ensureEdgeIndex: _0x19e14f,
  flushSelectionUpdate: _0xcba41f,
  hasPendingRender: _0x4094bf,
  renderAffectedEdges: _0xdadbc4,
  renderSelectionOverlays: _0x550dfe,
  setCurrentSnapshot: _0x5a089e
} = {}) {
  let _0x57bc28 = "";
  let _0x814761 = null;
  let _0x263f7e = false;
  let _0x1fb916 = null;
  function _0x4b3858(_0x3a7bf6 = {}) {
    const viewport = _0x3a7bf6.viewport || {};
    const ui = _0x3a7bf6.ui || {};
    const selectionBox = _0x3a7bf6.selectionBox || {};
    const picker = _0x3a7bf6.picker || {};
    const contextMenu = _0x3a7bf6.contextMenu || {};
    const connOverlay = _0x3a7bf6.connOverlay || {};
    const pickConnectMode = _0x3a7bf6.pickConnectMode || {};
    return JSON.stringify({
      nodeCount: typeof _0x3a7bf6._nodeCount === "number" ? _0x3a7bf6._nodeCount : Object.keys(_0x3a7bf6.nodes || {}).length,
      nodesRev: typeof _0x3a7bf6._nodesRev === "number" ? _0x3a7bf6._nodesRev : typeof _0x3a7bf6._persistRev === "number" ? _0x3a7bf6._persistRev : 0,
      renderRequestRev: typeof _0x3a7bf6._renderRequestRev === "number" ? _0x3a7bf6._renderRequestRev : 0,
      edgesRev: typeof _0x3a7bf6._edgesRev === "number" ? _0x3a7bf6._edgesRev : 0,
      viewport: {
        x: normalizeNumber(viewport.x),
        y: normalizeNumber(viewport.y),
        zoom: normalizeNumber(viewport.zoom, 1)
      },
      connOverlay: {
        srcId: connOverlay.srcId || "",
        hoverId: connOverlay.hoverId || "",
        side: connOverlay.side || "",
        active: connOverlay.active === true,
        invalidNodeIds: Array.isArray(connOverlay.invalidNodeIds) ? connOverlay.invalidNodeIds.map(_0x588f79 => String(_0x588f79)) : []
      },
      pickConnectMode: {
        active: pickConnectMode.active === true,
        sourceNodeId: pickConnectMode.sourceNodeId || "",
        hoverNodeId: pickConnectMode.hoverNodeId || "",
        handleDirection: pickConnectMode.handleDirection || ""
      },
      selectionBox: {
        active: selectionBox.active === true,
        x1: normalizeNumber(selectionBox.x1),
        y1: normalizeNumber(selectionBox.y1),
        x2: normalizeNumber(selectionBox.x2),
        y2: normalizeNumber(selectionBox.y2)
      },
      picker: {
        visible: picker.visible === true,
        x: normalizeNumber(picker.x),
        y: normalizeNumber(picker.y),
        screenX: normalizeNumber(picker.screenX),
        screenY: normalizeNumber(picker.screenY)
      },
      contextMenu: {
        visible: contextMenu.visible === true,
        x: normalizeNumber(contextMenu.x),
        y: normalizeNumber(contextMenu.y),
        itemCount: Array.isArray(contextMenu.items) ? contextMenu.items.length : 0
      },
      ui: {
        connectionLinesVisible: ui.connectionLinesVisible !== false,
        connectionLineStyle: ui.connectionLineStyle || "curve",
        imageVideoNodeResizeEnabled: ui.imageVideoNodeResizeEnabled === true,
        selectionRelatedHighlightEnabled: ui.selectionRelatedHighlightEnabled !== false,
        selectionRelatedHighlightColor: ui.selectionRelatedHighlightColor || "",
        showVideoMeta: ui.showVideoMeta === true,
        titleFollowsCanvasZoom: ui.titleFollowsCanvasZoom === true,
        alignFeatureEnabled: ui.alignFeatureEnabled !== false,
        alignFeatureTriggerMode: ui.alignFeatureTriggerMode || "click",
        alignPanelVisible: ui.alignPanelVisible === true,
        alignPanelAnchorWorld: ui.alignPanelAnchorWorld ? {
          x: normalizeNumber(ui.alignPanelAnchorWorld.x),
          y: normalizeNumber(ui.alignPanelAnchorWorld.y)
        } : null
      }
    });
  }
  function _0x1358ce(_0x15ef52 = {}) {
    const _0x2bf00a = Array.isArray(_0x15ef52.selectedNodeIds) ? _0x15ef52.selectedNodeIds.filter(Boolean) : [];
    const set = new Set(_0x2bf00a);
    const edges = _0x15ef52.edges || {};
    const _0x226f95 = typeof _0x15ef52._edgesRev === "number" ? _0x15ef52._edgesRev : 0;
    _0x19e14f?.(edges, _0x226f95);
    const _0x3887a6 = _0x15ef52.ui?.selectionRelatedHighlightEnabled === false ? {
      relatedNodeIds: new Set(),
      relatedEdgeIds: new Set()
    } : _0x443c3d?.(set, edges) || {};
    return {
      selectedNodeIds: _0x2bf00a,
      relatedNodeIds: _0x3887a6.relatedNodeIds || new Set(),
      relatedEdgeIds: _0x3887a6.relatedEdgeIds || new Set(),
      signature: _0x2bf00a.map(_0x230e3f => String(_0x230e3f)).join("")
    };
  }
  function _0x57f1cb(_0x4dccb6) {
    _0x57bc28 = _0x4b3858(_0x4dccb6);
    _0x814761 = _0x1358ce(_0x4dccb6);
    _0x263f7e = hasNodeRevision(_0x4dccb6);
    _0x1fb916 = _0x4dccb6?.nodes || null;
  }
  function _0x1bd2ce() {
    _0x57bc28 = "";
    _0x814761 = null;
    _0x263f7e = false;
    _0x1fb916 = null;
  }
  function _0x5db28e(_0x4defc5, _0x10daf1 = {}) {
    if (!_0x4defc5 || !_0x57bc28) {
      return false;
    }
    if ((!_0x263f7e || !hasNodeRevision(_0x4defc5)) && (_0x4defc5.nodes || null) !== _0x1fb916) {
      return false;
    }
    const _0x2285e7 = _0x4094bf?.() === true;
    if (_0x2285e7 && _0x10daf1?.allowPendingRaf !== true) {
      return false;
    }
    const _0x5e6427 = _0x4b3858(_0x4defc5);
    if (_0x5e6427 !== _0x57bc28) {
      return false;
    }
    const _0x159dde = _0x1358ce(_0x4defc5);
    const _0x801a20 = _0x814761;
    if (!_0x801a20) {
      return false;
    }
    if (_0x159dde.signature === _0x801a20.signature) {
      _0x5a089e?.(_0x4defc5);
      _0x814761 = _0x159dde;
      return true;
    }
    if (_0x2285e7 && _0x10daf1?.cancelPendingRaf === true) {
      _0x2f881b?.();
    }
    const set = new Set([...(_0x801a20.selectedNodeIds || []), ...(_0x159dde.selectedNodeIds || []), ...(_0x801a20.relatedNodeIds || []), ...(_0x159dde.relatedNodeIds || [])]);
    _0x5a089e?.(_0x4defc5);
    _0x497c5b?.(_0x4defc5.viewport);
    const _0x5df866 = _0xcba41f?.([...set], {
      skipInstanceUpdate: true
    });
    if (_0x5df866 === false) {
      return false;
    }
    const set2 = new Set([...(_0x801a20.relatedEdgeIds || []), ...(_0x159dde.relatedEdgeIds || [])]);
    _0xdadbc4?.(set2, _0x4defc5, _0x159dde.relatedEdgeIds);
    _0x550dfe?.(_0x4defc5);
    _0x814761 = _0x159dde;
    return true;
  }
  return {
    flushSelectionOnlySnapshot: _0x5db28e,
    rememberRenderedSnapshot: _0x57f1cb,
    reset: _0x1bd2ce
  };
}
