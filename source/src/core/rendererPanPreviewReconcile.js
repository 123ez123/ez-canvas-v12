import { getInteractionRenderState } from "./interaction.js";
import { getViewportPanPreview, VIEWPORT_PAN_PREVIEW_FRAME_EVENT } from "./viewportPanPreview.js";
import { readViewportInteractionState } from "./viewportInteractionState.js";
import { getRendererStructuralReconcileDelayMs, RENDERER_VIRTUALIZATION_CONFIG } from "./rendererVirtualization.js";
import { canReuseRendererViewportPreviewCoverage } from "./rendererViewportPreviewCoverage.js";
import { resolveViewportInteractionReconcileDelay } from "./rendererInteractionRenderPolicy.js";
import { isRendererRuntimeDiagnosticsEnabled, recordRendererRuntimeDiagnostic } from "./rendererRuntimeDiagnostics.js";
const DENSE_PAN_PREVIEW_RECONCILE_INTERVAL_MS = 96;
const PAN_MEDIA_LOOKAHEAD_REFRESH_MS = 160;
const DENSE_PAN_PREVIEW_HIGH_ZOOM_BUCKET_PX = 240;
const DENSE_ZOOM_PREVIEW_RECONCILE_INTERVAL_MS = 160;
function getWindowLike() {
  if (typeof window !== "undefined") {
    return window;
  } else {
    return globalThis;
  }
}
function requestFrame(_0x2c3ce1) {
  const windowLike = getWindowLike();
  if (typeof windowLike?.requestAnimationFrame === "function") {
    return windowLike.requestAnimationFrame(_0x2c3ce1);
  }
  return setTimeout(() => _0x2c3ce1(Date.now()), 16);
}
function cancelFrame(_0xa65b51) {
  const windowLike = getWindowLike();
  if (typeof windowLike?.cancelAnimationFrame === "function") {
    windowLike.cancelAnimationFrame(_0xa65b51);
    return;
  }
  clearTimeout(_0xa65b51);
}
function normalizeViewport(_0x2114ce, _0x53c028 = null) {
  const _0x21b104 = _0x2114ce && typeof _0x2114ce === "object" ? _0x2114ce : {};
  const _0xd9a1e8 = _0x53c028 && typeof _0x53c028 === "object" ? _0x53c028 : {};
  const _0x40169c = Number(_0x21b104.x);
  const _0x1fe0ae = Number(_0x21b104.y);
  const _0x1c954a = Number(_0x21b104.zoom);
  const _0x500b4e = Number(_0xd9a1e8.x);
  const _0x300377 = Number(_0xd9a1e8.y);
  const _0x4ce6db = Number(_0xd9a1e8.zoom);
  const _0x1cc297 = Number.isFinite(_0x1c954a) ? _0x1c954a : Number.isFinite(_0x4ce6db) ? _0x4ce6db : 1;
  return {
    x: Number.isFinite(_0x40169c) ? _0x40169c : Number.isFinite(_0x500b4e) ? _0x500b4e : 0,
    y: Number.isFinite(_0x1fe0ae) ? _0x1fe0ae : Number.isFinite(_0x300377) ? _0x300377 : 0,
    zoom: _0x1cc297 > 0 ? _0x1cc297 : 1
  };
}
function nowMs() {
  if (typeof performance !== "undefined" && performance && typeof performance.now === "function") {
    return performance.now();
  } else {
    return Date.now();
  }
}
function quantizeSigned(_0x25907b, _0x37c2bc) {
  const _0x2caeaa = Math.max(1, Number(_0x37c2bc) || 1);
  return Math.trunc(Number(_0x25907b || 0) / _0x2caeaa) * _0x2caeaa;
}
function getDensePanPreviewBucket(_0x4921f3, _0x40c15c) {
  const _0x1fc2fe = Number(_0x4921f3?.zoom) || 1;
  const _0x4f5ef8 = Number(_0x40c15c) || 0;
  if (_0x4f5ef8 < RENDERER_VIRTUALIZATION_CONFIG.denseNodeCount) {
    return null;
  }
  const _0x197b02 = _0x1fc2fe <= RENDERER_VIRTUALIZATION_CONFIG.veryDenseLowZoomThreshold && _0x4f5ef8 >= RENDERER_VIRTUALIZATION_CONFIG.veryDenseNodeCount;
  const _0x2fef10 = _0x1fc2fe <= RENDERER_VIRTUALIZATION_CONFIG.denseLowZoomThreshold && _0x4f5ef8 >= RENDERER_VIRTUALIZATION_CONFIG.denseNodeCount;
  const _0xa1d0a5 = _0x197b02 ? 192 : _0x2fef10 ? 64 : DENSE_PAN_PREVIEW_HIGH_ZOOM_BUCKET_PX;
  return {
    key: quantizeSigned(_0x4921f3.x, _0xa1d0a5) + ":" + quantizeSigned(_0x4921f3.y, _0xa1d0a5) + ":" + _0x1fc2fe.toFixed(3),
    bucketSize: _0xa1d0a5
  };
}
function addNodeAndChildren(_0x5d4c5d, _0x4f6b7c, _0x53503d) {
  if (!_0x4f6b7c || _0x5d4c5d.has(_0x4f6b7c)) {
    return;
  }
  _0x5d4c5d.add(_0x4f6b7c);
  const _0x498f92 = _0x53503d?.[_0x4f6b7c];
  if (!_0x498f92) {
    return;
  }
  const _0x3289ff = _0x498f92 instanceof Set ? _0x498f92 : Array.isArray(_0x498f92) ? _0x498f92 : [];
  for (const _0x314801 of _0x3289ff) {
    addNodeAndChildren(_0x5d4c5d, _0x314801, _0x53503d);
  }
}
function collectActiveDragNodeIds({
  dragContext: _0x4d239c,
  selectedNodeIds: _0x4fc19c,
  parentToChildren: _0x57e310
} = {}) {
  const set = new Set();
  if (!_0x4d239c?.isDragging || _0x4d239c.isCommittingDrag === true) {
    return set;
  }
  const targetNodeId = _0x4d239c.targetNodeId || null;
  const _0x3457d5 = Array.isArray(_0x4fc19c) ? _0x4fc19c : [];
  const _0x1926d9 = targetNodeId && _0x3457d5.includes(targetNodeId) ? _0x3457d5 : targetNodeId ? [targetNodeId] : [];
  for (const _0x2c908d of _0x1926d9) {
    addNodeAndChildren(set, _0x2c908d, _0x57e310);
  }
  return set;
}
function omitNodeIds(_0x1d6b2e, _0x30559d) {
  if (!_0x30559d || _0x30559d.size === 0) {
    return _0x1d6b2e;
  }
  const _0x502187 = {};
  for (const [_0x2066d4, _0x4f2b94] of Object.entries(_0x1d6b2e || {})) {
    if (!_0x30559d.has(_0x2066d4)) {
      _0x502187[_0x2066d4] = _0x4f2b94;
    }
  }
  return _0x502187;
}
export function createRendererPanPreviewReconciler({
  canvasEl: _0xe7957b,
  svgWrapper: _0x126903,
  getSnapshot: _0x389716,
  hasPendingStoreRender: _0x71449a,
  markBusy: _0x4e41cf,
  renderViewport: _0x2caaad,
  renderNodes: _0x24491c,
  buildSelectionRelatedSets: _0xb593cc,
  normalizeSelectionRelatedHighlightColor: _0xb5f614,
  scheduleDeferredReconcile: _0x282dff,
  now = nowMs
} = {}) {
  const windowLike = getWindowLike();
  const isRendererRuntimeDiagnosticsEnabled2 = isRendererRuntimeDiagnosticsEnabled();
  let _0x16ea66 = null;
  let _0x22db26 = null;
  let _0x53bbcf = "";
  let _0x7956d4 = 0;
  let _0x32cec3 = null;
  let _0x383cac = null;
  let _0xc6f15d = 0;
  function _0x40c463() {
    if (_0x16ea66 !== null) {
      cancelFrame(_0x16ea66);
      _0x16ea66 = null;
    }
    _0x22db26 = null;
  }
  function _0x40fbb2(_0x23eaee, _0x35fde3, {
    allowIdleViewportOnly = false
  } = {}) {
    if (!_0x23eaee || !_0x35fde3) {
      return null;
    }
    const interactionRenderState = getInteractionRenderState();
    const viewportInteractionState = readViewportInteractionState({
      interactionState: interactionRenderState
    });
    const _0x24bced = viewportInteractionState.isViewportBusy ? viewportInteractionState : readViewportInteractionState({
      interactionState: interactionRenderState,
      panPreviewActive: true
    });
    if (!allowIdleViewportOnly && !_0x24bced.isPanning && !_0x24bced.isZooming && !_0x24bced.isViewportAnimating) {
      return null;
    }
    const _0x33ddb2 = typeof _0x23eaee._nodeCount === "number" ? _0x23eaee._nodeCount : Object.keys(_0x23eaee.nodes || {}).length;
    const isViewportAnimating = _0x24bced.isViewportAnimating || _0x24bced.isZooming && !_0x24bced.isPanning;
    const isZooming = _0x24bced.isZooming && !_0x24bced.isPanning && !_0x24bced.isViewportAnimating;
    const isPanning = _0x24bced.isPanning && !isViewportAnimating;
    const _0x5c0e20 = isPanning ? getDensePanPreviewBucket(_0x35fde3, _0x33ddb2) : null;
    let _0x458cc9 = false;
    if (_0x5c0e20 && _0x32cec3) {
      if ((_0x35fde3.zoom <= RENDERER_VIRTUALIZATION_CONFIG.veryDenseLowZoomThreshold || now() - _0x7956d4 < PAN_MEDIA_LOOKAHEAD_REFRESH_MS) && canReuseRendererViewportPreviewCoverage(_0x32cec3, {
        viewport: _0x35fde3,
        nodeCount: _0x33ddb2,
        snapshot: _0x23eaee
      })) {
        if (isRendererRuntimeDiagnosticsEnabled2) {
          recordRendererRuntimeDiagnostic({
            kind: "pan-preview-coverage-reuse",
            nodeCount: _0x33ddb2,
            viewport: {
              ..._0x35fde3
            }
          });
        }
        return {
          skipped: true,
          hasPendingStructuralOps: false,
          priorityMediaWork: false,
          nodeCount: _0x33ddb2
        };
      }
      _0x32cec3 = null;
      _0x458cc9 = true;
    } else if (!_0x5c0e20) {
      _0x32cec3 = null;
    }
    if (_0x5c0e20) {
      const _0x3f4fc9 = now();
      if (!_0x458cc9 && _0x5c0e20.key === _0x53bbcf && _0x3f4fc9 - _0x7956d4 < DENSE_PAN_PREVIEW_RECONCILE_INTERVAL_MS) {
        if (isRendererRuntimeDiagnosticsEnabled2) {
          recordRendererRuntimeDiagnostic({
            kind: "pan-preview-reconcile-skip",
            nodeCount: _0x33ddb2,
            bucketKey: _0x5c0e20.key
          });
        }
        return {
          skipped: true,
          hasPendingStructuralOps: false,
          nodeCount: _0x33ddb2
        };
      }
      _0x53bbcf = _0x5c0e20.key;
      _0x7956d4 = _0x3f4fc9;
    } else {
      _0x53bbcf = "";
      _0x7956d4 = 0;
    }
    _0x4e41cf?.();
    _0x2caaad?.(_0xe7957b, _0x35fde3, _0x23eaee.ui?.titleFollowsCanvasZoom === true);
    if (_0x126903?.style?.display === "none") {
      _0x126903.style.display = "";
    }
    const _0x498938 = typeof now === "function" ? now() : nowMs();
    const _0x43d197 = _0x498938 - _0xc6f15d;
    if (isZooming && _0x383cac && _0x43d197 >= 0 && _0x43d197 < DENSE_ZOOM_PREVIEW_RECONCILE_INTERVAL_MS && canReuseRendererViewportPreviewCoverage(_0x383cac, {
      viewport: _0x35fde3,
      nodeCount: _0x33ddb2,
      snapshot: _0x23eaee
    })) {
      if (isRendererRuntimeDiagnosticsEnabled2) {
        recordRendererRuntimeDiagnostic({
          kind: "zoom-preview-reconcile-skip",
          nodeCount: _0x33ddb2,
          elapsedMs: _0x43d197,
          viewport: {
            ..._0x35fde3
          }
        });
      }
      return {
        skipped: true,
        hasPendingStructuralOps: false,
        priorityMediaWork: false,
        nodeCount: _0x33ddb2
      };
    }
    if (!isZooming) {
      _0x383cac = null;
      _0xc6f15d = 0;
    }
    const _0x4f0a0b = _0x23eaee.ui?.selectionRelatedHighlightEnabled === false ? {
      relatedNodeIds: new Set(),
      relatedEdgeIds: new Set()
    } : _0xb593cc?.(_0x23eaee.selectedNodeIds, _0x23eaee.edges) || {
      relatedNodeIds: new Set(),
      relatedEdgeIds: new Set()
    };
    const _0x7e040 = _0xb5f614?.(_0x23eaee.ui?.selectionRelatedHighlightColor);
    const activeDragNodeIds = collectActiveDragNodeIds({
      dragContext: interactionRenderState,
      selectedNodeIds: _0x23eaee.selectedNodeIds,
      parentToChildren: _0x23eaee._parentToChildren
    });
    const _0x2a55f2 = omitNodeIds(_0x23eaee.nodes, activeDragNodeIds);
    const _0x2831b2 = false;
    const _0xad3d79 = false;
    const _0x2d324a = true;
    const _0x3e54a4 = isRendererRuntimeDiagnosticsEnabled2 ? nowMs() : 0;
    const _0x22ff35 = isRendererRuntimeDiagnosticsEnabled2 ? nowMs() : 0;
    const _0x2a4e9f = _0x24491c?.(_0xe7957b, _0x2a55f2, _0x23eaee.selectedNodeIds, _0x4f0a0b.relatedNodeIds, _0x7e040, _0x23eaee.connOverlay, _0x23eaee.pickConnectMode, _0x35fde3, _0x23eaee.edges, _0x23eaee._parentToChildren, _0x23eaee.ui && typeof _0x23eaee.ui.showVideoMeta === "boolean" ? _0x23eaee.ui.showVideoMeta : false, _0x23eaee, {
      deferParking: true,
      previewOnly: _0x2d324a,
      mode: isViewportAnimating ? "zoom-lod-preview" : "pan-preview",
      lockRasterParticipation: !isViewportAnimating,
      suspendNewMediaSrc: !_0xad3d79,
      viewportPriorityMediaOnly: _0xad3d79
    });
    if (isZooming) {
      _0x383cac = _0x2a4e9f?.previewCoverage || null;
      _0xc6f15d = _0x498938;
    }
    if (_0x5c0e20) {
      _0x32cec3 = _0x2a4e9f?.previewCoverage || null;
    }
    if (isRendererRuntimeDiagnosticsEnabled2) {
      const _0x123428 = nowMs();
      recordRendererRuntimeDiagnostic({
        kind: "pan-preview-reconcile",
        nodeCount: _0x33ddb2,
        previewOnly: _0x2d324a,
        priorityMediaWork: _0x2831b2,
        renderNodesMs: _0x123428 - _0x22ff35,
        durationMs: _0x123428 - _0x3e54a4,
        viewport: {
          ..._0x35fde3
        }
      });
    }
    const _0x39fd83 = _0x2a4e9f?.hasPendingStructuralOps === true;
    return {
      hasPendingStructuralOps: _0x39fd83,
      priorityMediaWork: _0x2831b2,
      nodeCount: _0x33ddb2
    };
  }
  function _0x699e46(_0x4fb092) {
    _0x22db26 = _0x4fb092 ? {
      ..._0x4fb092
    } : null;
    if (_0x16ea66 !== null) {
      return;
    }
    _0x16ea66 = requestFrame(() => {
      _0x16ea66 = null;
      if (_0x71449a?.()) {
        const _0x330008 = _0x22db26;
        _0x22db26 = null;
        if (_0x330008) {
          _0x699e46(_0x330008);
        }
        return;
      }
      const _0x4e6e34 = _0x389716?.();
      const _0xe37b9f = _0x22db26;
      _0x22db26 = null;
      if (!_0x4e6e34) {
        return;
      }
      const viewport = normalizeViewport(_0xe37b9f || getViewportPanPreview(), _0x4e6e34.viewport);
      const _0x20a1df = _0x40fbb2(_0x4e6e34, viewport);
      if (_0x20a1df?.hasPendingStructuralOps) {
        _0x699e46(viewport);
      } else if (_0x20a1df && _0x20a1df.skipped !== true) {
        _0x282dff?.(resolveViewportInteractionReconcileDelay({
          hasPriorityMediaWork: _0x20a1df.priorityMediaWork === true,
          fallbackDelayMs: getRendererStructuralReconcileDelayMs(_0x20a1df.nodeCount)
        }));
      }
    });
  }
  const _0xeb7b5b = _0x3fb8e5 => {
    const viewport2 = _0x3fb8e5?.detail?.viewport || getViewportPanPreview() || null;
    if (!viewport2) {
      return;
    }
    if (_0x71449a?.()) {
      _0x699e46(viewport2);
      return;
    }
    if (_0x16ea66 !== null) {
      cancelFrame(_0x16ea66);
      _0x16ea66 = null;
      _0x22db26 = null;
    }
    const _0x2ad7a9 = _0x389716?.();
    if (!_0x2ad7a9) {
      return;
    }
    const viewport = normalizeViewport(viewport2, _0x2ad7a9.viewport);
    const _0x15a7aa = _0x40fbb2(_0x2ad7a9, viewport);
    if (_0x15a7aa?.hasPendingStructuralOps) {
      _0x699e46(viewport);
    } else if (_0x15a7aa && _0x15a7aa.skipped !== true) {
      _0x282dff?.(resolveViewportInteractionReconcileDelay({
        hasPriorityMediaWork: _0x15a7aa.priorityMediaWork === true,
        fallbackDelayMs: getRendererStructuralReconcileDelayMs(_0x15a7aa.nodeCount)
      }));
    }
  };
  windowLike?.addEventListener?.(VIEWPORT_PAN_PREVIEW_FRAME_EVENT, _0xeb7b5b);
  return {
    reconcileViewportOnly(_0x1195dd, _0x23bd05) {
      return _0x40fbb2(_0x1195dd, _0x23bd05, {
        allowIdleViewportOnly: true
      });
    },
    dispose() {
      _0x40c463();
      _0x53bbcf = "";
      _0x7956d4 = 0;
      _0x32cec3 = null;
      _0x383cac = null;
      _0xc6f15d = 0;
      windowLike?.removeEventListener?.(VIEWPORT_PAN_PREVIEW_FRAME_EVENT, _0xeb7b5b);
    }
  };
}
