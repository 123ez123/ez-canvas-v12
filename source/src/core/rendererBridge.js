export function syncRendererBridge(_0x34ae4e, _0x228d44 = {}) {
  if (!_0x34ae4e) {
    return;
  }
  const {
    componentMap: componentMap,
    wrapperMap: wrapperMap,
    mountedNodeIds: mountedNodeIds,
    nodeToEdgeIds: nodeToEdgeIds,
    getEdgeLayerStats: getEdgeLayerStats,
    hitTestEdgeAtScreenPoint: hitTestEdgeAtScreenPoint,
    prepareDynamicEdges: prepareDynamicEdges,
    setEdgeInteractionHighlight: setEdgeInteractionHighlight,
    setHoveredEdge: setHoveredEdge,
    markViewportInteractionBusy: markViewportInteractionBusy,
    releaseViewportInteractionBusy: releaseViewportInteractionBusy,
    pinNode: pinNode,
    unpinNode: unpinNode,
    releaseFastPreviewForPlayback: releaseFastPreviewForPlayback,
    prepareMediaSlotSource: prepareMediaSlotSource,
    reportMediaSlotFrame: reportMediaSlotFrame,
    flushNode: flushNode,
    flushNodes: flushNodes,
    flushSelection: flushSelection,
    captureRasterPreviewNode: captureRasterPreviewNode,
    excludeRasterPreviewNode: excludeRasterPreviewNode,
    syncFastPreviewDragProxy: syncFastPreviewDragProxy
  } = _0x228d44;
  _0x34ae4e.v2Renderer = _0x34ae4e.v2Renderer || {};
  delete _0x34ae4e.v2Renderer.nodeInstances;
  delete _0x34ae4e.v2Renderer.wrapperMap;
  Object.assign(_0x34ae4e.v2Renderer, {
    getMountedNodeCount() {
      return wrapperMap?.size || 0;
    },
    isNodeMounted(_0x51f9ba) {
      return !!_0x51f9ba && !!mountedNodeIds?.has?.(_0x51f9ba) && !!wrapperMap?.get?.(_0x51f9ba)?.isConnected;
    },
    getMountedWrapper(_0x1b7736) {
      if (!_0x1b7736 || !mountedNodeIds?.has?.(_0x1b7736)) {
        return null;
      }
      const _0x32b212 = wrapperMap?.get?.(_0x1b7736);
      if (_0x32b212?.isConnected) {
        return _0x32b212;
      } else {
        return null;
      }
    },
    getDragSurfaceWrapper(_0x216b48) {
      const mountedWrapper = this.getMountedWrapper(_0x216b48);
      if (mountedWrapper?.dataset?.rendererPresentationOwner === "fast-preview") {
        return null;
      } else {
        return mountedWrapper;
      }
    },
    queryMountedNodeElement(_0x203fd9, _0x51eac1) {
      const _0x42cde5 = _0x203fd9 ? componentMap?.get?.(_0x203fd9) : null;
      const el = _0x42cde5?.el || this.getMountedWrapper(_0x203fd9);
      if (_0x51eac1) {
        return el?.querySelector?.(_0x51eac1) || null;
      } else {
        return el || null;
      }
    },
    highlightDropSlot(_0x38177e, {
      kind = "",
      index = -1
    } = {}) {
      if (!_0x38177e) {
        return false;
      }
      const _0x542ac3 = componentMap?.get?.(_0x38177e);
      if (kind === "storyboard" && typeof _0x542ac3?.highlightCell === "function") {
        _0x542ac3.highlightCell(index);
        return true;
      }
      if (kind === "collage" && typeof _0x542ac3?.highlightSlot === "function") {
        _0x542ac3.highlightSlot(index);
        return true;
      }
      return false;
    },
    clearDropSlotHighlight(_0x1f8f1e) {
      if (!_0x1f8f1e) {
        return false;
      }
      const _0x2edd5f = componentMap?.get?.(_0x1f8f1e);
      let _0xb7946f = false;
      if (typeof _0x2edd5f?.highlightCell === "function") {
        _0x2edd5f.highlightCell(-1);
        _0xb7946f = true;
      }
      if (typeof _0x2edd5f?.highlightSlot === "function") {
        _0x2edd5f.highlightSlot(-1);
        _0xb7946f = true;
      }
      return _0xb7946f;
    },
    syncNodeDragPreview(_0x188a43, _0x1afc4a) {
      if (!_0x188a43) {
        return false;
      }
      let _0x52c148 = false;
      const _0x23fc97 = wrapperMap?.get?.(_0x188a43);
      const _0x2ed490 = !!_0x23fc97 && _0x23fc97.isConnected !== false;
      const _0x47a230 = _0x2ed490 && _0x23fc97?.dataset?.rendererPresentationOwner !== "fast-preview";
      const _0x3836bf = _0x1afc4a?.active === true && typeof captureRasterPreviewNode === "function" ? captureRasterPreviewNode(_0x188a43) : null;
      const _0xcc1dd6 = _0x3836bf ? {
        ..._0x1afc4a,
        rasterFrame: _0x3836bf
      } : _0x1afc4a;
      const _0x322e0a = componentMap?.get?.(_0x188a43);
      if (typeof _0x322e0a?.syncDragPreview === "function") {
        _0x322e0a.syncDragPreview(_0x1afc4a);
        _0x52c148 = true;
      }
      let _0x282d7a = false;
      if (typeof syncFastPreviewDragProxy === "function") {
        _0x282d7a = syncFastPreviewDragProxy(_0x188a43, _0xcc1dd6) === true;
        _0x52c148 = _0x282d7a || _0x52c148;
      }
      const _0x4ce9dd = (_0x1afc4a?.active === true || _0x1afc4a?.remove === true) && (_0x47a230 || _0x1afc4a?.active === true && _0x282d7a);
      if (_0x4ce9dd && typeof excludeRasterPreviewNode === "function") {
        _0x52c148 = excludeRasterPreviewNode(_0x188a43) === true || _0x52c148;
      }
      return _0x52c148;
    },
    applyImmediateCellSwapPreview(_0x2be468, {
      sourceIndex: _0x10ccb1,
      targetIndex: _0x32de0f
    } = {}) {
      if (!_0x2be468) {
        return {
          ok: false,
          revert() {}
        };
      }
      const _0x2aa802 = componentMap?.get?.(_0x2be468);
      if (typeof _0x2aa802?.applyImmediateCellSwap !== "function") {
        return {
          ok: false,
          revert() {}
        };
      }
      const immediateCellSwap = _0x2aa802.applyImmediateCellSwap(_0x10ccb1, _0x32de0f);
      if (immediateCellSwap && immediateCellSwap.ok === true && typeof immediateCellSwap.revert === "function") {
        return immediateCellSwap;
      } else {
        return {
          ok: false,
          revert() {}
        };
      }
    },
    previewCollageItems(_0x443343, _0x41e4be) {
      if (!_0x443343) {
        return false;
      }
      const _0x2d9a1b = componentMap?.get?.(_0x443343);
      if (typeof _0x2d9a1b?.previewItems !== "function") {
        return false;
      }
      _0x2d9a1b.previewItems(_0x41e4be);
      return true;
    },
    runMountedNodeGeneration(_0x5ebf02) {
      if (!_0x5ebf02) {
        return {
          started: false,
          result: null
        };
      }
      const _0x3393b5 = componentMap?.get?.(_0x5ebf02);
      if (typeof _0x3393b5?.runGeneration !== "function") {
        return {
          started: false,
          result: null
        };
      }
      return {
        started: true,
        result: Promise.resolve().then(() => _0x3393b5.runGeneration())
      };
    },
    getEdgeIdsForNode(_0x3e8889) {
      if (!_0x3e8889) {
        return [];
      }
      const _0x583ee8 = nodeToEdgeIds?.get?.(_0x3e8889);
      if (_0x583ee8) {
        return Array.from(_0x583ee8);
      } else {
        return [];
      }
    },
    ...(typeof getEdgeLayerStats === "function" ? {
      getEdgeLayerStats: getEdgeLayerStats
    } : {}),
    ...(typeof hitTestEdgeAtScreenPoint === "function" ? {
      hitTestEdgeAtScreenPoint: hitTestEdgeAtScreenPoint
    } : {}),
    ...(typeof prepareDynamicEdges === "function" ? {
      prepareDynamicEdges: prepareDynamicEdges
    } : {}),
    ...(typeof setEdgeInteractionHighlight === "function" ? {
      setEdgeInteractionHighlight: setEdgeInteractionHighlight
    } : {}),
    ...(typeof setHoveredEdge === "function" ? {
      setHoveredEdge: setHoveredEdge
    } : {}),
    markViewportInteractionBusy: markViewportInteractionBusy,
    releaseViewportInteractionBusy: releaseViewportInteractionBusy,
    ...(typeof releaseFastPreviewForPlayback === "function" ? {
      releaseFastPreviewForPlayback: releaseFastPreviewForPlayback
    } : {}),
    ...(typeof prepareMediaSlotSource === "function" ? {
      prepareMediaSlotSource: prepareMediaSlotSource
    } : {}),
    ...(typeof reportMediaSlotFrame === "function" ? {
      reportMediaSlotFrame: reportMediaSlotFrame
    } : {}),
    pinNode: pinNode,
    unpinNode: unpinNode,
    ...(typeof flushNode === "function" ? {
      flushNode: flushNode
    } : {}),
    ...(typeof flushNodes === "function" ? {
      flushNodes: flushNodes
    } : {}),
    ...(typeof flushSelection === "function" ? {
      flushSelection: flushSelection
    } : {})
  });
}
