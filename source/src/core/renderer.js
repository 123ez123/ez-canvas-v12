import { isNodeType } from "../modules/registry.js";
import { createRendererPresentationSubscription } from "./rendererPresentationSubscription.js";
import { hasNodeTypeBetaBadge, normalizeNodeType } from "../modules/nodeMeta.js";
import { getInteractionRenderState } from "./interaction.js";
import { getViewportPanPreview } from "./viewportPanPreview.js";
import { createRendererPanPreviewReconciler } from "./rendererPanPreviewReconcile.js";
import { readViewportInteractionState } from "./viewportInteractionState.js";
import { isPerfProbeEnabled, recordEdgeRedrawSample, recordRenderFrameSample, recordRendererNodeLifecycleSample } from "../modules/perf/perfProbe.js";
import { buildVirtualizationCandidateSets, createRendererStructuralBudget, ensureRendererExactVisiblePreviewCandidates, getRendererStructuralReconcileDelayMs, isNodeInsideViewportPadding, RENDERER_VIRTUALIZATION_CONFIG, resolveRendererLowZoomMountLimit } from "./rendererVirtualization.js";
import { createRendererFramePlan } from "./rendererFramePlan.js";
import { clearRendererSpatialIndexCache, collectVirtualizedRenderNodes } from "./rendererSpatialIndex.js";
import { buildFullEdgeRenderSignature, clearCachedEdgeVisibilityIndex, getCachedEdgeGeometrySignature, getCachedEdgeVisibilityIndex, MANY_EDGES_THRESHOLD } from "./rendererEdgeVisibilityIndex.js";
import { createRendererEdgeLayer } from "./rendererEdgeLayer.js";
import { normalizeConnectionLineStyle } from "./edgePathGeometry.js";
import { installNodeResizeGeometryPreviewer } from "./rendererResizePreview.js";
import { buildGroupOutputMembershipSignature } from "../modules/groupDynamicOutput.js";
import { syncRendererBridge } from "./rendererBridge.js";
import { createPickConnectBannerEl, renderPickConnectBanner } from "./rendererOverlays.js";
import { createRendererSelectionOverlay } from "./rendererSelectionOverlay.js";
import { createRendererMediaPresentationCoordinator } from "./rendererMediaPresentationCoordinator.js";
import { createRendererInteractionGraceController } from "./rendererInteractionGrace.js";
import { createRendererVisibleAudioSurfaceHydrationPass } from "./rendererDeferredMedia.js";
import { cancelRendererFastPreviewMediaPreloads, createRendererFastPreviewLayer } from "./rendererFastPreviewLayer.js";
import { createRendererRasterPreviewCoordinator } from "./rendererRasterPreviewCoordinator.js";
import { createRendererFastPreviewContinuationController, createRendererFastPreviewLifecycleTracker, syncRendererFastPreviewAfterNodeRender } from "./rendererFastPreviewContinuation.js";
import { createFastPreviewReleaseScheduler } from "./rendererFastPreviewRelease.js";
import { createRendererSourceVideoSlotLifecycle } from "./rendererSourceVideoSlotLifecycle.js";
import { resolveRendererVideoMediaLeaseKey } from "./rendererVideoMediaResidency.js";
import { cancelCanvasVisibleMediaWarmupPreloads } from "./canvasMediaWarmup.js";
import { buildRendererVirtualizationSignature } from "./rendererVirtualizationSignature.js";
import { consumeRendererNodeDragCommitHint } from "./rendererCommitHints.js";
import { createHeavyMediaPreviewOnlyDecider, createHeavyMediaUpdateFrameBudget, getRendererStructuralBudgetOptions, resolveViewportInteractionReconcileDelay, shouldDeferDenseStructuralEdgeRender, shouldDeferHeavyMediaForInteractionGrace, shouldDeferHeavyMediaMount, shouldDeferHeavyMediaUpdate, shouldForceDeferActiveNodeDetails, shouldForceDeferRelatedVideoDetails, shouldHydratePriorityMediaDuringViewportInteraction, shouldHydrateVideoMediaImmediately, shouldKeepHiddenHeavyMediaUpdatePending, shouldPauseViewportMediaForInteractionGrace, shouldPrepareDenseStructuralEdgeFollowup, shouldQueueNodeDetailHydration, shouldUseDenseStructuralEdgeOnlyFollowup } from "./rendererInteractionRenderPolicy.js";
import { applyRendererLowZoomRealVideoCandidates, resolveRendererLowZoomRealVideoNodeIds, shouldDeferInitialVideoMediaOnMount, syncRendererPendingSourceVideoActivationIds } from "./rendererPriorityMediaWork.js";
import { applyRendererFullEligibleImageCandidates, collectFullEligibleVisibleImageNodeIds, prioritizeFullEligibleVisibleImageNodes, syncNodeMediaLodMode } from "./rendererNodeMediaLod.js";
import { createRendererNodeLifecycleStats, recordRendererLifecycleDuration, recordRendererLifecycleSkippedUpdate } from "./rendererNodeLifecyclePerf.js";
import { buildRendererNodeSignature } from "./rendererNodeSignature.js";
import { syncNodeResultClass } from "./rendererNodeResultState.js";
import { syncNodeMediaMetricsDataset } from "../modules/nodeMediaMetrics.js";
import { createRendererNodeRuntimeBridge } from "./rendererNodeRuntimeBridge.js";
import { disposePreparedRendererNodeRuntime, prepareRendererNodeRuntime } from "./rendererNodeRuntimeFactory.js";
import { createRendererNodeTimerController } from "./rendererNodeTimerController.js";
import { buildRendererDragTargetSet, buildSelectedNodeRankMap, clearRendererNodeLabelTooltip, formatRendererNodeLabelText, formatVideoMetaText, getRendererDefaultNodeLabel, getRendererGroupColorWithOpacity, getRendererNodeLabelKind, getRendererNodeZIndex, setRendererNodeLabelContent, shouldSkipInitialMediaNodeUpdate, syncRendererFastPreviewPresentationOwner, syncRendererNodeDragTransform, syncRendererNodePresentationZIndex } from "./rendererNodePresentation.js";
import { createRendererSelectionFastPath } from "./rendererSelectionFastPath.js";
import { clearRendererViewportMediaPreloadPause, syncRendererViewportMediaPreloadPause } from "./rendererViewportMediaPreloadPause.js";
import { renderViewport } from "./rendererViewportTransform.js";
import { createRendererViewportPreviewCoverage, RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG, shouldPrepareRendererViewportPreviewCoverage } from "./rendererViewportPreviewCoverage.js";
import { createRendererViewportJumpDetector } from "./rendererViewportJumpDetector.js";
import { createRendererMediaRuntimePreparer, shouldPrebuildRendererMediaRuntime } from "./rendererMediaRuntimePreparer.js";
import { installRendererRuntimeDiagnosticAccess, isRendererRuntimeDiagnosticsEnabled, recordRendererRuntimeDiagnostic } from "./rendererRuntimeDiagnostics.js";
import { resolveGenerationUiState } from "./generationTaskUiState.js";
import { getRendererPickerNodeTypes } from "./rendererPickerCatalog.js";
import { t } from "../i18n/index.js";
import { resolveCanvasVideoDisplayUrl, resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
export { buildRendererVirtualizationSignature };
export { formatVideoMetaText };
const _componentMap = new Map();
const _nodeRuntimeBridge = createRendererNodeRuntimeBridge({
  getInstance: _0x5c0b58 => _componentMap.get(_0x5c0b58)
});
const _nodeDataSnapshotMap = new Map();
const _sourceVideoSourceKeySnapshotMap = new Map();
const _pendingSourceVideoActivationIds = new Set();
let _sourceVideoActivationRev = null;
let _sourceVideoActivationNodesRef = null;
let _resetSelectionFastPath = null;
const _wrapperMap = new Map();
const _nodeTimerController = createRendererNodeTimerController({
  getWrapper: _0x5b5e5f => _wrapperMap.get(_0x5b5e5f)
});
const _mountedNodeIds = new Set();
const _parkedNodeIds = new Set();
const _parkedWrapperMap = new Map();
const _selectionOverlay = createRendererSelectionOverlay({
  getWrapper: _0x55ddb1 => _wrapperMap.get(_0x55ddb1) || _parkedWrapperMap.get(_0x55ddb1) || null,
  isMounted: _0x3ec61f => _mountedNodeIds.has(_0x3ec61f)
});
const _fastPreviewLifecycle = createRendererFastPreviewLifecycleTracker();
const _pendingNodeDataMap = new Map();
const _nodeTypeSnapshotMap = new Map();
const _nodePinReasons = new Map();
const MANIFEST_MODEL_NODE_TYPES = new Set(["ai-image", "ai-text", "ai-video", "ai-audio"]);
let _rendererRuntimeDiagnosticRenderState = {
  previewOnly: false,
  viewportBusy: false
};
const _rendererRuntimeDiagnosticsEnabled = isRendererRuntimeDiagnosticsEnabled();
installRendererRuntimeDiagnosticAccess(_0x138ff6 => {
  const _0x4334a5 = _componentMap.get(_0x138ff6);
  const _0x4375e8 = _wrapperMap.get(_0x138ff6);
  return {
    nodeId: _0x138ff6,
    mounted: _mountedNodeIds.has(_0x138ff6),
    parked: _parkedNodeIds.has(_0x138ff6),
    rendererMediaDeferred: _0x4334a5?._rendererMediaDeferred === true,
    pinReasons: Array.from(_nodePinReasons.get(_0x138ff6) || []),
    wrapperVideoCount: _0x4375e8?.querySelectorAll?.("video")?.length || 0,
    ..._rendererRuntimeDiagnosticRenderState
  };
});
const _rendererInteractionGrace = createRendererInteractionGraceController({
  delayMs: RENDERER_VIRTUALIZATION_CONFIG.parkAfterInteractionDelayMs,
  getDragContext: getInteractionRenderState
});
let _schedulePreparedMediaRuntimeCommit = null;
const _rendererMediaRuntimePreparer = createRendererMediaRuntimePreparer({
  isInteractionBusy: _rendererInteractionGrace.isBusy,
  onPrepared: ({
    nodeId: _0x45135c,
    durationMs: _0x2dd3e2
  }) => {
    if (_rendererRuntimeDiagnosticsEnabled) {
      recordRendererRuntimeDiagnostic({
        kind: "renderer-media-runtime-prepared",
        nodeId: _0x45135c,
        durationMs: _0x2dd3e2
      });
    }
    _schedulePreparedMediaRuntimeCommit?.();
  },
  onPrepareError: ({
    nodeId: _0x1b22b,
    error: _0x255832
  }) => {
    console.warn("[Renderer] media runtime prebuild failed:", _0x1b22b, _0x255832);
  }
});
const _sourceVideoSlotLifecycle = createRendererSourceVideoSlotLifecycle({
  getNode: _0x2de466 => _currentSnapshot?.nodes?.[_0x2de466],
  getWrapper: _0x308bea => _wrapperMap.get(_0x308bea),
  releasePreview: _0x3ba9d2 => _fastPreviewLayer.releaseNode(_0x3ba9d2),
  forgetScheduledRelease: _0x53cf86 => _fastPreviewRelease.forget(_0x53cf86)
});
const _fastPreviewLayer = createRendererFastPreviewLayer({
  getWrapper: _0x1beaa5 => _wrapperMap.get(_0x1beaa5),
  isMounted: _0x36b516 => _mountedNodeIds.has(_0x36b516),
  resolveMediaPresentationReady: _sourceVideoSlotLifecycle.resolveMediaPresentationReady,
  onPresentationOwnerChanged: ({
    active: _0x3a9717,
    wrapper: _0x126e71
  }) => {
    syncRendererFastPreviewPresentationOwner(_0x126e71, _0x3a9717);
  },
  onMediaPresented: () => {
    if (_rendererInteractionGrace.isBusy()) {
      return;
    }
    _schedulePreparedMediaRuntimeCommit?.();
  }
});
const _fastPreviewContinuation = createRendererFastPreviewContinuationController({
  sync: (..._0x28ccde) => _fastPreviewLayer.sync(..._0x28ccde)
});
const _fastPreviewRelease = createFastPreviewReleaseScheduler({
  getWrapper: _0xe95bc0 => _wrapperMap.get(_0xe95bc0),
  hasPreview: _0x298c9b => _fastPreviewLayer.hasNodePreview(_0x298c9b),
  isMounted: _0x3889c3 => _mountedNodeIds.has(_0x3889c3),
  isInteractionBusy: _rendererInteractionGrace.isBusy,
  resolveMediaPresentationReady: _sourceVideoSlotLifecycle.resolveMediaPresentationReady,
  releasePreview: _0x25a599 => _fastPreviewLayer.releaseNode(_0x25a599)
});
const _rasterPreviewCoordinator = createRendererRasterPreviewCoordinator({
  isDomMediaPresented: (_0x546764, _0x2859a7) => _fastPreviewLayer.isNodePresentationReady(_0x546764, _0x2859a7),
  onRasterHandoffFrame: _fastPreviewLayer.stageRasterHandoffFrame,
  onRasterMediaClaimed: _0xdfac54 => {
    _fastPreviewContinuation.excludeNodes(_0xdfac54);
    for (const _0x26b331 of _0xdfac54) {
      _fastPreviewLayer.removeNode(_0x26b331, {
        collect: false
      });
    }
  },
  onMediaPresented: () => {
    if (_rendererInteractionGrace.isBusy()) {
      return;
    }
    _schedulePreparedMediaRuntimeCommit?.();
  }
});
function _markRasterMediaInteractionBusy() {
  _rendererInteractionGrace.markBusy();
  _rasterPreviewCoordinator.setMediaLoadingBusy(true);
}
function _releaseRasterMediaInteractionBusy() {
  _rasterPreviewCoordinator.setMediaLoadingBusy(false);
  _schedulePreparedMediaRuntimeCommit?.();
}
const RENDERER_DEFERRED_MEDIA_HYDRATION_BATCH_SIZE = 2;
const RENDERER_VIDEO_MEDIA_RESIDENCY_PADDING = 120;
const RENDERER_INACTIVE_PRESENTED_MEDIA_LEASE_MS = 600;
const RENDERER_INACTIVE_PRESENTED_MEDIA_LEASE_LIMIT = 3;
const RENDERER_FULL_SURFACE_RELEASE_BATCH_SIZE = 12;
const RENDERER_FULL_SURFACE_RELEASE_FRAME_BUDGET_MS = 4;
const VISIBLE_VIDEO_STRUCTURAL_RECONCILE_DELAY_MS = 0;
const _mediaPresentation = createRendererMediaPresentationCoordinator({
  getNode: _0x4ce09f => _currentSnapshot?.nodes?.[_0x4ce09f],
  getComponent: _0x2afcd6 => _componentMap.get(_0x2afcd6),
  getWrapper: _0x2d945a => _wrapperMap.get(_0x2d945a),
  getParkedWrapper: _0x79fbb2 => _parkedWrapperMap.get(_0x79fbb2),
  getWrappers: () => _wrapperMap.values(),
  getParkedWrappers: () => _parkedWrapperMap.values(),
  isMounted: _0x3b21d2 => _mountedNodeIds.has(_0x3b21d2),
  isInteractionBusy: _rendererInteractionGrace.isBusy,
  isPinned: _0x995bc1 => _getNodePinSet(_0x995bc1, false)?.size > 0,
  isSelected: _0x2854b3 => {
    const selectedNodeIds = _currentSnapshot?.selectedNodeIds;
    if (Array.isArray(selectedNodeIds)) {
      return selectedNodeIds.includes(_0x2854b3);
    } else {
      return selectedNodeIds?.has?.(_0x2854b3) === true;
    }
  },
  preview: _fastPreviewLayer,
  previewRelease: _fastPreviewRelease,
  videoSlots: _sourceVideoSlotLifecycle,
  batchSize: RENDERER_DEFERRED_MEDIA_HYDRATION_BATCH_SIZE,
  presentedMediaLeaseMs: RENDERER_INACTIVE_PRESENTED_MEDIA_LEASE_MS,
  maxRetainedPresentedMedia: RENDERER_INACTIVE_PRESENTED_MEDIA_LEASE_LIMIT,
  onHydrateDiagnostic: _rendererRuntimeDiagnosticsEnabled ? _0x3596fc => recordRendererRuntimeDiagnostic({
    kind: "renderer-media-hydrate",
    ..._0x3596fc
  }) : null,
  onParkSuspendDiagnostic: _rendererRuntimeDiagnosticsEnabled ? _0x173f2c => recordRendererRuntimeDiagnostic({
    kind: "video-media-suspend",
    reason: "park",
    suspended: true,
    ..._0x173f2c
  }) : null
});
const {
  media: _rendererDeferredMedia,
  details: _nodeDetailHydration,
  residency: _videoMediaResidency,
  videoBackpressure: _videoHydrationBackpressure
} = _mediaPresentation;
const _viewportJumpDetector = createRendererViewportJumpDetector();
const _edgeLayer = createRendererEdgeLayer({
  getContainerSize: _getEdgeContainerSize,
  nowMs: _nowMs,
  recordRedrawSample: recordEdgeRedrawSample
});
const _edgeDomCache = _edgeLayer.getDomCache();
const _nodeToEdgeIds = new Map();
const _incomingEdgeIdsByTarget = new Map();
const FULL_ELIGIBLE_VISIBLE_IMAGE_RECONCILE_DELAY_MS = 0;
const FULL_ELIGIBLE_VISIBLE_IMAGE_SETTLED_BUDGET_DELAY_MS = 220;
const HIGH_ZOOM_STALE_WARMUP_PRELOAD_CANCEL_PRIORITY_LIMIT = 150;
const HIGH_ZOOM_STALE_FAST_PREVIEW_PRELOAD_CANCEL_PRIORITY_LIMIT = 80;
const HIGH_ZOOM_STALE_PRELOAD_CANCEL_THROTTLE_MS = 220;
const VIEWPORT_INTERACTION_PRELOAD_CANCEL_THROTTLE_MS = 180;
const VIEWPORT_INTERACTION_WARMUP_CANCEL_PRIORITY_LIMIT = 150;
const VIEWPORT_INTERACTION_FAST_PREVIEW_CANCEL_PRIORITY_LIMIT = 80;
let _lastHighZoomStalePreloadCancelAt = 0;
let _lastViewportInteractionPreloadCancelAt = 0;
let _lastViewportJumpAt = 0;
const SELECTION_RELATED_HIGHLIGHT_COLORS = Object.freeze(["white", "blue", "green", "cyan", "purple", "red", "yellow"]);
function cancelStaleLowPriorityPreloadsForHighZoom(_0x49d598) {
  if (_0x49d598 !== true) {
    return;
  }
  const _0xb27973 = typeof performance !== "undefined" && performance && typeof performance.now === "function" ? performance.now() : Date.now();
  if (_lastHighZoomStalePreloadCancelAt > 0 && _0xb27973 - _lastHighZoomStalePreloadCancelAt < HIGH_ZOOM_STALE_PRELOAD_CANCEL_THROTTLE_MS) {
    return;
  }
  _lastHighZoomStalePreloadCancelAt = _0xb27973;
  cancelCanvasVisibleMediaWarmupPreloads({
    includeActive: false,
    belowPriority: HIGH_ZOOM_STALE_WARMUP_PRELOAD_CANCEL_PRIORITY_LIMIT,
    reason: "high zoom viewport media priority"
  });
  cancelRendererFastPreviewMediaPreloads({
    includeActive: false,
    belowPriority: HIGH_ZOOM_STALE_FAST_PREVIEW_PRELOAD_CANCEL_PRIORITY_LIMIT,
    reason: "high zoom viewport media priority"
  });
}
function cancelQueuedViewportInteractionPreloads(_0x4ff0d5) {
  if (_0x4ff0d5 !== true) {
    return;
  }
  const _0x2d1e45 = typeof performance !== "undefined" && performance && typeof performance.now === "function" ? performance.now() : Date.now();
  if (_lastViewportInteractionPreloadCancelAt > 0 && _0x2d1e45 - _lastViewportInteractionPreloadCancelAt < VIEWPORT_INTERACTION_PRELOAD_CANCEL_THROTTLE_MS) {
    return;
  }
  _lastViewportInteractionPreloadCancelAt = _0x2d1e45;
  cancelCanvasVisibleMediaWarmupPreloads({
    includeActive: false,
    belowPriority: VIEWPORT_INTERACTION_WARMUP_CANCEL_PRIORITY_LIMIT,
    reason: "viewport interaction"
  });
  cancelRendererFastPreviewMediaPreloads({
    includeActive: false,
    belowPriority: VIEWPORT_INTERACTION_FAST_PREVIEW_CANCEL_PRIORITY_LIMIT,
    reason: "viewport interaction"
  });
}
function isViewportPriorityImageNode({
  node: _0x36bde2,
  nodeId: _0x33e660,
  mountCandidateIds: _0x5607dd,
  viewport: _0x51e152,
  containerW: _0x2d591e,
  containerH: _0x4f2bc5,
  isSelected: _0x502105,
  isSelectionRelated: _0x119cda
} = {}) {
  if (!_0x33e660 || !isNodeType(_0x36bde2, ["source-image", "ai-image"])) {
    return false;
  }
  if (!_0x5607dd?.has?.(_0x33e660)) {
    return false;
  }
  if (_0x502105 || _0x119cda) {
    return true;
  }
  return _isNodeVisible(_0x36bde2, _0x51e152, _0x2d591e, _0x4f2bc5);
}
function isRendererMediaRuntimeInteractionPriority({
  nodeId: _0x2ac779,
  isSelected: _0x1304fc,
  isSelectionRelated: _0x518052,
  dragTargets: _0x20474f,
  connOverlay: _0x1d5f76,
  pickMode: _0x11ee59
} = {}) {
  if (!_0x2ac779) {
    return false;
  }
  return !!_0x1304fc || !!_0x518052 || !!_0x20474f?.has?.(_0x2ac779) || _0x1d5f76?.srcId === _0x2ac779 || _0x1d5f76?.hoverId === _0x2ac779 || _0x11ee59?.sourceNodeId === _0x2ac779 || _0x11ee59?.hoverNodeId === _0x2ac779;
}
let _edgeIndexRev = -1;
let _edgeEntriesRev = -1;
let _edgeEntriesSource = null;
let _edgeEntriesCache = [];
let _cachedContainerWidth = null;
let _cachedContainerHeight = null;
let _lastFullEdgeRenderSignature = "";
let _edgeDomClearedSinceLastFull = false;
let _lastVirtualCandidateSignature = "";
let _lastVirtualCandidateResult = null;
let _containerSizeSourceEl = null;
let _containerResizeObserver = null;
let _containerResizeHandler = null;
let _currentSnapshot = null;
function _getNodePinSet(_0x20b10a, _0x44299f = false) {
  let _0x38ab39 = _nodePinReasons.get(_0x20b10a);
  if (!_0x38ab39 && _0x44299f) {
    _0x38ab39 = new Set();
    _nodePinReasons.set(_0x20b10a, _0x38ab39);
  }
  return _0x38ab39 || null;
}
function _getPinnedNodeIds() {
  const set = new Set();
  for (const [_0x55684f, _0x38342b] of _nodePinReasons.entries()) {
    if (_0x38342b && _0x38342b.size > 0) {
      set.add(_0x55684f);
    }
  }
  return set;
}
function _clearNodePin(_0x4c95ed) {
  _nodePinReasons.delete(_0x4c95ed);
}
function _clearAnchoredUiForNode(_0x1ec350) {
  if (!_0x1ec350) {
    return;
  }
  const _0x5d703f = _componentMap.get(_0x1ec350);
  if (_0x5d703f && typeof _0x5d703f.highlightCell === "function") {
    _0x5d703f.highlightCell(-1);
  }
}
function _resolveVideoMediaLeaseKey(_0x5ca464, _0x53070e) {
  const _0xf2fe03 = _sourceVideoSlotLifecycle.isManagedNode(_0x5ca464) ? _sourceVideoSlotLifecycle.read(_0x5ca464) : null;
  return resolveRendererVideoMediaLeaseKey(_0x53070e, _0xf2fe03);
}
function _parkNode(_0x29c821) {
  const _0xcdbb47 = _wrapperMap.get(_0x29c821);
  if (!_0xcdbb47) {
    return null;
  }
  if (_sourceVideoSlotLifecycle.isManagedNode(_0x29c821)) {
    _sourceVideoSlotLifecycle.syncVisibility(_0x29c821, "far");
    _sourceVideoSlotLifecycle.setResidency(_0x29c821, "parked");
  }
  _mediaPresentation.forgetHydration(_0x29c821);
  _nodeTimerController.hideNode(_0x29c821);
  if (_0xcdbb47.isConnected) {
    _0xcdbb47.remove();
  }
  const _0x8ae6f = _componentMap.get(_0x29c821);
  let _0x19ae29 = false;
  try {
    _0x19ae29 = _0x8ae6f?.hasPresentedRendererMedia?.() === true;
  } catch {}
  _videoMediaResidency.park(_0x29c821, {
    retainPresentedMedia: _0x19ae29,
    leaseKey: _resolveVideoMediaLeaseKey(_0x29c821, _currentSnapshot?.nodes?.[_0x29c821])
  });
  _mountedNodeIds.delete(_0x29c821);
  _parkedNodeIds.add(_0x29c821);
  _parkedWrapperMap.set(_0x29c821, _0xcdbb47);
  _fastPreviewLifecycle.record(_nodeTypeSnapshotMap.get(_0x29c821));
  _clearAnchoredUiForNode(_0x29c821);
  _nodeRuntimeBridge.unregister(_0x29c821);
  return _0xcdbb47;
}
function _mountNode(_0x81fe42, element_2f9cf4) {
  const _0x5eb4b1 = _wrapperMap.get(_0x81fe42);
  if (!_0x5eb4b1) {
    return null;
  }
  _videoMediaResidency.unpark(_0x81fe42);
  if (!_0x5eb4b1.isConnected) {
    element_2f9cf4.appendChild(_0x5eb4b1);
  }
  _parkedWrapperMap.delete(_0x81fe42);
  _parkedNodeIds.delete(_0x81fe42);
  _mountedNodeIds.add(_0x81fe42);
  _sourceVideoSlotLifecycle.setResidency(_0x81fe42, "mounted");
  _fastPreviewLifecycle.record(_nodeTypeSnapshotMap.get(_0x81fe42));
  _nodeRuntimeBridge.register(_0x81fe42);
  return _0x5eb4b1;
}
function _flushMountBatch(element_5f12ca, _0x29bc70) {
  if (!element_5f12ca || !_0x29bc70) {
    return;
  }
  if (_0x29bc70.childNodes && _0x29bc70.childNodes.length === 0) {
    return;
  }
  element_5f12ca.appendChild(_0x29bc70);
}
function _destroyNode(_0x4735ff) {
  _rendererMediaRuntimePreparer.forget(_0x4735ff);
  _mediaPresentation.forget(_0x4735ff);
  _nodeTimerController.hideNode(_0x4735ff);
  const _0x20b802 = _componentMap.get(_0x4735ff);
  try {
    if (_0x20b802 && typeof _0x20b802.unmount === "function") {
      _0x20b802.unmount();
    }
  } catch {}
  const _0x34efb4 = _wrapperMap.get(_0x4735ff) || _parkedWrapperMap.get(_0x4735ff);
  if (_0x34efb4 && _0x34efb4.isConnected) {
    _0x34efb4.remove();
  }
  _componentMap.delete(_0x4735ff);
  _nodeDataSnapshotMap.delete(_0x4735ff);
  _sourceVideoSourceKeySnapshotMap.delete(_0x4735ff);
  _pendingSourceVideoActivationIds.delete(_0x4735ff);
  _wrapperMap.delete(_0x4735ff);
  _mountedNodeIds.delete(_0x4735ff);
  _parkedNodeIds.delete(_0x4735ff);
  _parkedWrapperMap.delete(_0x4735ff);
  _pendingNodeDataMap.delete(_0x4735ff);
  _nodeTypeSnapshotMap.delete(_0x4735ff);
  _nodeRuntimeBridge.unregister(_0x4735ff);
  if (_sourceVideoSlotLifecycle.isManagedNode(_0x4735ff)) {
    _sourceVideoSlotLifecycle.forget(_0x4735ff);
  }
  _clearNodePin(_0x4735ff);
  _fastPreviewLayer.discardNode(_0x4735ff);
}
function _syncRendererBridge() {
  syncRendererBridge(typeof window === "undefined" ? null : window, {
    componentMap: _componentMap,
    wrapperMap: _wrapperMap,
    mountedNodeIds: _mountedNodeIds,
    nodeToEdgeIds: _nodeToEdgeIds,
    getEdgeLayerStats: _edgeLayer.getStats,
    hitTestEdgeAtScreenPoint: _edgeLayer.hitTestEdgeAtScreenPoint,
    prepareDynamicEdges: _edgeLayer.prepareDynamicEdges,
    setEdgeInteractionHighlight: _edgeLayer.setActiveEdge,
    setHoveredEdge: _edgeLayer.setHoveredEdge,
    markViewportInteractionBusy: _markRasterMediaInteractionBusy,
    releaseViewportInteractionBusy: _releaseRasterMediaInteractionBusy,
    captureRasterPreviewNode: _rasterPreviewCoordinator.captureNodeFrame,
    excludeRasterPreviewNode: _rasterPreviewCoordinator.excludeNode,
    syncFastPreviewDragProxy: _fastPreviewLayer.syncNodeDragPreview,
    releaseFastPreviewForPlayback(_0x399529) {
      if (!_0x399529) {
        return false;
      }
      if (_sourceVideoSlotLifecycle.isManagedNode(_0x399529)) {
        return false;
      }
      const _0x3ba665 = _fastPreviewLayer.releaseNode(_0x399529) === true;
      if (!_0x3ba665) {
        return false;
      }
      const _0x19a0e5 = _wrapperMap.get(_0x399529);
      if (_0x19a0e5?.dataset) {
        _0x19a0e5.dataset.fastPreviewReleasedForPlayback = "1";
      }
      _fastPreviewRelease.forget(_0x399529);
      return true;
    },
    prepareMediaSlotSource(_0x6d7867, _0x38eb06, _0x395b49 = {}) {
      return _sourceVideoSlotLifecycle.prepareSource(_0x6d7867, _0x38eb06, _0x395b49);
    },
    reportMediaSlotFrame: _sourceVideoSlotLifecycle.reportFrame,
    pinNode(_0x4e8abd, _0x24211d = "src/ui/") {
      if (!_0x4e8abd) {
        return;
      }
      const _0x3d6706 = _getNodePinSet(_0x4e8abd, true);
      _0x3d6706.add(String(_0x24211d || "src/ui/"));
      if (_rendererRuntimeDiagnosticsEnabled) {
        recordRendererRuntimeDiagnostic({
          kind: "renderer-node-pin",
          nodeId: _0x4e8abd,
          reason: String(_0x24211d || "src/ui/"),
          pinReasons: Array.from(_0x3d6706)
        });
      }
    },
    unpinNode(_0x2b4bf1, _0x481b98 = "src/ui/") {
      if (!_0x2b4bf1) {
        return;
      }
      const _0x1e819c = _getNodePinSet(_0x2b4bf1, false);
      if (!_0x1e819c) {
        return;
      }
      _0x1e819c.delete(String(_0x481b98 || "src/ui/"));
      if (_0x1e819c.size === 0) {
        _nodePinReasons.delete(_0x2b4bf1);
        _schedulePreparedMediaRuntimeCommit?.();
      }
      if (_rendererRuntimeDiagnosticsEnabled) {
        recordRendererRuntimeDiagnostic({
          kind: "renderer-node-unpin",
          nodeId: _0x2b4bf1,
          reason: String(_0x481b98 || "src/ui/"),
          pinReasons: Array.from(_0x1e819c)
        });
      }
    }
  });
}
function _rebuildEdgeIndex(_0x33a3d6) {
  _nodeToEdgeIds.clear();
  _incomingEdgeIdsByTarget.clear();
  for (const _0x5ade16 of _0x33a3d6 || []) {
    if (!_0x5ade16) {
      continue;
    }
    const sourceId = _0x5ade16.sourceId;
    const targetId = _0x5ade16.targetId;
    if (sourceId) {
      let _0x3571af = _nodeToEdgeIds.get(sourceId);
      if (!_0x3571af) {
        _0x3571af = new Set();
        _nodeToEdgeIds.set(sourceId, _0x3571af);
      }
      _0x3571af.add(_0x5ade16.id);
    }
    if (targetId) {
      let _0x1e11fc = _nodeToEdgeIds.get(targetId);
      if (!_0x1e11fc) {
        _0x1e11fc = new Set();
        _nodeToEdgeIds.set(targetId, _0x1e11fc);
      }
      _0x1e11fc.add(_0x5ade16.id);
      let _0x2bfe1b = _incomingEdgeIdsByTarget.get(targetId);
      if (!_0x2bfe1b) {
        _0x2bfe1b = [];
        _incomingEdgeIdsByTarget.set(targetId, _0x2bfe1b);
      }
      _0x2bfe1b.push(_0x5ade16.id);
    }
  }
}
function _ensureEdgeIndex(_0x3c52c7, _0x2896ce) {
  const _0x44c920 = typeof _0x2896ce === "number" ? _0x2896ce : 0;
  if (_0x44c920 === _edgeIndexRev) {
    return;
  }
  const _0x36abdb = _0x3c52c7 || {};
  const _0x3aaf6e = Object.values(_0x36abdb);
  _rebuildEdgeIndex(_0x3aaf6e);
  _edgeIndexRev = _0x44c920;
  _edgeEntriesCache = _0x3aaf6e;
  _edgeEntriesRev = _0x44c920;
  _edgeEntriesSource = _0x36abdb;
}
function _getEdgeEntries(_0x5b9f2a, _0x256994) {
  const _0xb0ed55 = typeof _0x256994 === "number";
  const _0x210d5f = _0xb0ed55 ? _0x256994 : 0;
  const _0x5e77f7 = _0xb0ed55 ? _0x210d5f === _edgeEntriesRev : _0x210d5f === _edgeEntriesRev && _0x5b9f2a === _edgeEntriesSource;
  if (_0x5e77f7) {
    return _edgeEntriesCache;
  }
  _edgeEntriesCache = Object.values(_0x5b9f2a || {});
  _edgeEntriesRev = _0x210d5f;
  _edgeEntriesSource = _0x5b9f2a || null;
  return _edgeEntriesCache;
}
function _buildSelectionRelatedSets(_0x4c6451, _0x4b4187) {
  const _0x359390 = _0x4c6451 instanceof Set ? _0x4c6451 : new Set(Array.isArray(_0x4c6451) ? _0x4c6451 : []);
  const set = new Set();
  const set2 = new Set();
  if (_0x359390.size === 0) {
    return {
      relatedNodeIds: set,
      relatedEdgeIds: set2
    };
  }
  for (const _0x3660cf of _0x359390) {
    const _0x19c8d5 = _nodeToEdgeIds.get(_0x3660cf);
    if (!_0x19c8d5) {
      continue;
    }
    for (const _0xd423dc of _0x19c8d5) {
      if (!_0xd423dc || set2.has(_0xd423dc)) {
        continue;
      }
      const _0x2ae7df = _0x4b4187?.[_0xd423dc];
      if (!_0x2ae7df?.id) {
        continue;
      }
      const sourceId = _0x2ae7df.sourceId;
      const targetId = _0x2ae7df.targetId;
      const _0x4417a8 = _0x359390.has(sourceId);
      const _0x785caa = _0x359390.has(targetId);
      if (!_0x4417a8 && !_0x785caa) {
        continue;
      }
      set2.add(_0x2ae7df.id);
      if (sourceId && !_0x4417a8) {
        set.add(sourceId);
      }
      if (targetId && !_0x785caa) {
        set.add(targetId);
      }
    }
  }
  return {
    relatedNodeIds: set,
    relatedEdgeIds: set2
  };
}
function _normalizeSelectionRelatedHighlightColor(_0x590e90) {
  const _0x449ae6 = String(_0x590e90 || "").trim();
  if (SELECTION_RELATED_HIGHLIGHT_COLORS.includes(_0x449ae6)) {
    return _0x449ae6;
  } else {
    return "white";
  }
}
function _syncContainerSizeCache(_0x37328f = _containerSizeSourceEl) {
  const _0x3e34ea = _0x37328f || _containerSizeSourceEl || null;
  const _0x3c44a2 = _0x3e34ea ? Number(_0x3e34ea.clientWidth) : Number(window.innerWidth);
  const _0x1eef6f = _0x3e34ea ? Number(_0x3e34ea.clientHeight) : Number(window.innerHeight);
  _cachedContainerWidth = Number.isFinite(_0x3c44a2) ? _0x3c44a2 : Number(window.innerWidth);
  _cachedContainerHeight = Number.isFinite(_0x1eef6f) ? _0x1eef6f : Number(window.innerHeight);
  return {
    width: _cachedContainerWidth,
    height: _cachedContainerHeight
  };
}
function _nowMs() {
  if (typeof performance !== "undefined" && typeof performance.now === "function") {
    return performance.now();
  } else {
    return Date.now();
  }
}
function _hasCachedContainerSize() {
  return Number.isFinite(_cachedContainerWidth) && Number.isFinite(_cachedContainerHeight);
}
function _getCachedContainerSize(_0x185de9 = _containerSizeSourceEl, _0x3e5f50 = {}) {
  const _0xd6a284 = _0x185de9 || _containerSizeSourceEl || null;
  const _0x3e2d1a = typeof ResizeObserver === "function" && !!_containerResizeObserver;
  const _0x105a60 = _0x3e5f50?.refresh === true || !_hasCachedContainerSize() || !_0x3e2d1a || _0xd6a284 && _containerSizeSourceEl && _0xd6a284 !== _containerSizeSourceEl;
  if (_0x105a60) {
    return _syncContainerSizeCache(_0xd6a284);
  }
  return {
    width: _cachedContainerWidth,
    height: _cachedContainerHeight
  };
}
function _getEdgeContainerSize(_0x4b6093) {
  const _0xb2ebdf = _nowMs();
  const _0x8d194b = _getCachedContainerSize(_containerSizeSourceEl || _0x4b6093);
  const _0xdbe174 = _nowMs();
  return {
    containerW: Number.isFinite(_0x8d194b.width) ? _0x8d194b.width : 0,
    containerH: Number.isFinite(_0x8d194b.height) ? _0x8d194b.height : 0,
    layoutReadMs: Math.max(0, _0xdbe174 - _0xb2ebdf)
  };
}
function _invalidateFullEdgeRenderSignature({
  clearedDom = false
} = {}) {
  _lastFullEdgeRenderSignature = "";
  if (clearedDom) {
    _edgeDomClearedSinceLastFull = true;
  }
}
function _notifyVirtualizationProbe(_0xd2d07b) {
  const _0x51106a = typeof window !== "undefined" ? window.__rendererVirtualizationProbe : null;
  if (!_0x51106a || typeof _0x51106a.onCandidateSignatureEvaluated !== "function") {
    return;
  }
  try {
    _0x51106a.onCandidateSignatureEvaluated(_0xd2d07b);
  } catch {}
}
function _collectMovedNodeIds(_0xa55c03, _0x2d1b84) {
  const set = new Set(_0xa55c03.selectedNodeIds || []);
  const targetNodeId = _0x2d1b84?.targetNodeId || null;
  if (targetNodeId) {
    set.add(targetNodeId);
  }
  const _parentToChildren = _0xa55c03._parentToChildren || {};
  const _0x44abe5 = Array.from(set);
  for (let _0x5754de = 0; _0x5754de < _0x44abe5.length; _0x5754de++) {
    const _0x2c3789 = _0x44abe5[_0x5754de];
    const _0x68515a = _parentToChildren[_0x2c3789];
    if (!_0x68515a || _0x68515a.size === 0) {
      continue;
    }
    for (const _0x41b89b of _0x68515a) {
      if (!set.has(_0x41b89b)) {
        set.add(_0x41b89b);
        _0x44abe5.push(_0x41b89b);
      }
    }
  }
  return set;
}
function _resolveDragRenderOffset(_0x13ce09, _0x5a7037) {
  if (!_0x5a7037?.isDragging) {
    return null;
  }
  const _0x4e769c = _collectMovedNodeIds(_0x13ce09, _0x5a7037);
  if (!_0x4e769c || _0x4e769c.size === 0) {
    return null;
  }
  return {
    movedNodeIds: _0x4e769c,
    dx: Number.isFinite(_0x5a7037.pendingDx) ? _0x5a7037.pendingDx : 0,
    dy: Number.isFinite(_0x5a7037.pendingDy) ? _0x5a7037.pendingDy : 0
  };
}
export function clearRendererCache() {
  _rendererMediaRuntimePreparer.clear();
  console.log("[Renderer] 执行全盘物理清盘...");
  const set = new Set([..._componentMap.keys(), ..._wrapperMap.keys(), ..._parkedWrapperMap.keys(), ..._mountedNodeIds, ..._parkedNodeIds]);
  for (const _0x280490 of set) {
    _destroyNode(_0x280490);
  }
  _clearRenderedEdgesFromDocument();
  _edgeLayer.reset();
  _selectionOverlay.reset();
  _nodeToEdgeIds.clear();
  _incomingEdgeIdsByTarget.clear();
  _edgeIndexRev = -1;
  _edgeEntriesRev = -1;
  _edgeEntriesSource = null;
  _edgeEntriesCache = [];
  clearCachedEdgeVisibilityIndex();
  _cachedContainerWidth = null;
  _cachedContainerHeight = null;
  _lastFullEdgeRenderSignature = "";
  _edgeDomClearedSinceLastFull = false;
  _lastVirtualCandidateSignature = "";
  _lastVirtualCandidateResult = null;
  _fastPreviewContinuation.reset();
  _fastPreviewLifecycle.reset();
  _sourceVideoSlotLifecycle.reset();
  _sourceVideoSourceKeySnapshotMap.clear();
  _pendingSourceVideoActivationIds.clear();
  _sourceVideoActivationRev = null;
  _sourceVideoActivationNodesRef = null;
  clearRendererSpatialIndexCache();
  _resetSelectionFastPath?.();
  _containerSizeSourceEl = null;
  _rendererInteractionGrace.reset();
  _viewportJumpDetector.reset();
  _lastViewportJumpAt = 0;
  clearRendererViewportMediaPreloadPause();
  _nodePinReasons.clear();
  _pendingNodeDataMap.clear();
  _nodeTypeSnapshotMap.clear();
  _mediaPresentation.clear();
  _fastPreviewLayer.clear();
  _rasterPreviewCoordinator.reset();
  _nodeTimerController.clear();
  _currentSnapshot = null;
}
export function refreshManifestModelNodeUis() {
  const _0x410294 = [];
  const _0x4637a5 = [];
  for (const [_0x3a9604, _0x47a3bc] of [..._componentMap.entries()]) {
    const _0x397700 = _currentSnapshot?.nodes?.[_0x3a9604];
    if (!_0x397700 || !MANIFEST_MODEL_NODE_TYPES.has(normalizeNodeType(_0x397700.type))) {
      continue;
    }
    if (typeof _0x47a3bc?.refreshModelRegistryUi === "function") {
      try {
        _0x47a3bc.refreshModelRegistryUi();
        _0x410294.push(_0x3a9604);
        continue;
      } catch (error_25873e) {
        console.warn("[Renderer] refresh model registry UI failed:", error_25873e);
      }
    }
    _destroyNode(_0x3a9604);
    _0x4637a5.push(_0x3a9604);
  }
  return {
    refreshedNodeIds: _0x410294,
    remountedNodeIds: _0x4637a5
  };
}
window._edgeDomCache = _edgeDomCache;
_syncRendererBridge();
function _isNodeVisible(_0x39248a, _0x3e9c56, _0x4e3db3, _0x50973d, _0x22e36e = 0, _0x148a4c = 0) {
  return isNodeInsideViewportPadding(_0x39248a, _0x3e9c56, _0x4e3db3, _0x50973d, 200, _0x22e36e, _0x148a4c);
}
function _renderCullingOnly(_0xd428da, _0x39d6f6, _0x223c6a, _0x3cd47b = {}) {
  const _0x338f16 = _0x3cd47b?.hideInvisible !== false;
  const {
    width: width,
    height: height
  } = _getCachedContainerSize(_0xd428da.parentElement || _0xd428da);
  for (const _0x141a5d of _mountedNodeIds) {
    const _0x23c892 = _0x39d6f6?.[_0x141a5d];
    if (!_0x23c892) {
      continue;
    }
    const element_469d95 = _wrapperMap.get(_0x141a5d);
    if (!element_469d95 || !element_469d95.isConnected || element_469d95.classList?.contains?.("is-dragging")) {
      continue;
    }
    const _0x5ce0f7 = _isNodeVisible(_0x23c892, _0x223c6a, width, height);
    if (!_0x5ce0f7) {
      if (!_0x338f16) {
        continue;
      }
      _nodeTimerController.hideNode(_0x141a5d);
      if (element_469d95.style.display !== "none") {
        element_469d95.style.display = "none";
      }
    } else {
      _nodeTimerController.trackNode(_0x141a5d, _0x23c892);
      if (element_469d95.style.display === "none") {
        element_469d95.style.display = "";
      }
    }
  }
}
export function initRenderer(element_380445, element_55c9c2, _0x35f72b) {
  element_55c9c2.style.transformOrigin = "0 0";
  element_55c9c2.style.position = "absolute";
  element_55c9c2.style.top = "0";
  element_55c9c2.style.left = "0";
  const element_a94483 = _createSvgLayer();
  element_55c9c2.prepend(element_a94483);
  const _0x22411a = element_a94483.querySelector("svg");
  _containerSizeSourceEl = element_55c9c2.parentElement || element_380445;
  _syncContainerSizeCache(_containerSizeSourceEl);
  if (typeof ResizeObserver === "function" && _containerSizeSourceEl) {
    _containerResizeObserver = new ResizeObserver(() => {
      _syncContainerSizeCache(_containerSizeSourceEl);
    });
    _containerResizeObserver.observe(_containerSizeSourceEl);
  }
  const _0x577aa0 = _createPickerEl();
  element_380445.appendChild(_0x577aa0);
  const pickConnectBannerEl = createPickConnectBannerEl();
  element_380445.appendChild(pickConnectBannerEl);
  _selectionOverlay.mount(element_55c9c2);
  const _0x55592e = _createSelectionRectEl();
  element_380445.appendChild(_0x55592e);
  _syncRendererBridge();
  const rendererPresentationSubscription = createRendererPresentationSubscription({
    onSnapshot: _0x243f35 => {
      _currentSnapshot = _0x243f35;
    },
    flushSelection: _0xde095c => rendererSelectionFastPath.flushSelectionOnlySnapshot(_0xde095c),
    render: _0x360c31 => {
      _nodeTimerController.syncSnapshot(_0x360c31);
      _0x7bbf0(_0x360c31);
    },
    onSuspend: () => {
      _0x22b723();
      rendererSelectionFastPath.reset();
      _rendererMediaRuntimePreparer.pause();
      _mediaPresentation.pause();
      _nodeTimerController.clear();
      cancelCanvasVisibleMediaWarmupPreloads();
    },
    onResume: () => {
      _mediaPresentation.resume();
      _rendererMediaRuntimePreparer.resume();
    }
  });
  let _0x5ae228 = -1;
  let _0x2027dc = -1;
  let _0x361f1c = -1;
  const _0x4dd7f2 = (_0x323d2e, _0x755fb5) => Number.isFinite(_0x323d2e?._nodeMembershipRev) ? _0x323d2e._nodeMembershipRev : _0x755fb5;
  let _0x2c7051 = 0;
  let _0x503d16 = null;
  let _0x7a591f = null;
  let _0x4c8dd7 = true;
  let _0x30c085 = false;
  let _0x11e1f8 = null;
  function _0x550e6d(_0x134187, _0x2611ca, _0xc70807, _0x509602) {
    if (!_0x134187 || !_0x2611ca) {
      return null;
    }
    const _0x5af818 = _0x134187.ui?.selectionRelatedHighlightEnabled === false ? {
      relatedNodeIds: new Set()
    } : _buildSelectionRelatedSets(_0x134187.selectedNodeIds, _0x134187.edges);
    return _renderNodes(element_55c9c2, _0x134187.nodes, _0x134187.selectedNodeIds, _0x5af818.relatedNodeIds, _normalizeSelectionRelatedHighlightColor(_0x134187.ui?.selectionRelatedHighlightColor), _0x134187.connOverlay, _0x134187.pickConnectMode, _0x2611ca, _0x134187.edges, _0x134187._parentToChildren, _0x134187.ui?.showVideoMeta === true, _0x134187, {
      deferParking: true,
      mode: _0xc70807,
      viewportPriorityMediaOnly: true,
      framePlan: _0x509602
    });
  }
  function _0x22b723() {
    if (_0x503d16 !== null) {
      clearTimeout(_0x503d16);
      _0x503d16 = null;
    }
    if (_0x7a591f !== null) {
      cancelAnimationFrame(_0x7a591f);
      _0x7a591f = null;
    }
  }
  function _0x367e32(_0x57c32e = RENDERER_VIRTUALIZATION_CONFIG.settleDelayMs, {
    bypassInteractionGrace = false,
    edgeOnlySnapshot = null
  } = {}) {
    _0x22b723();
    if (!rendererPresentationSubscription.isActive()) {
      return;
    }
    _0x4c8dd7 = edgeOnlySnapshot === null;
    _0x503d16 = setTimeout(() => {
      _0x503d16 = null;
      if (_0x7a591f !== null) {
        return;
      }
      _0x7a591f = requestAnimationFrame(() => {
        _0x7a591f = null;
        if (rendererPresentationSubscription.hasPendingFrame()) {
          _0x367e32(_0x57c32e, {
            bypassInteractionGrace: bypassInteractionGrace,
            edgeOnlySnapshot: edgeOnlySnapshot
          });
          return;
        }
        if (!_currentSnapshot) {
          return;
        }
        if (!bypassInteractionGrace && _rendererInteractionGrace.isBusy()) {
          _0x367e32(_0x57c32e, {
            bypassInteractionGrace: bypassInteractionGrace,
            edgeOnlySnapshot: edgeOnlySnapshot
          });
          return;
        }
        _0x7bbf0(_currentSnapshot, {
          skipNodesForDenseEdgeFollowup: edgeOnlySnapshot !== null && _currentSnapshot === edgeOnlySnapshot
        });
      });
    }, Math.max(0, _0x57c32e));
  }
  const _0xa572a3 = () => {
    if (_0x7a591f !== null && _0x4c8dd7) {
      return;
    }
    _0x367e32(0);
  };
  _schedulePreparedMediaRuntimeCommit = _0xa572a3;
  const rendererSelectionFastPath = createRendererSelectionFastPath({
    ensureEdgeIndex: _ensureEdgeIndex,
    buildSelectionRelatedSets: _buildSelectionRelatedSets,
    hasPendingRender: rendererPresentationSubscription.hasPendingFrame,
    cancelPendingRender: rendererPresentationSubscription.cancelPending,
    setCurrentSnapshot: _0x554764 => {
      _currentSnapshot = _0x554764;
      rendererPresentationSubscription.clearPendingSnapshot();
    },
    consumeViewport: _0x5cb0c6 => _viewportJumpDetector.consume(_0x5cb0c6),
    flushSelectionUpdate: (_0x3d0b0c, _0x557854) => _0x5b06b6(_0x3d0b0c, _0x557854),
    renderAffectedEdges: (_0x5acba9, _0x95599, _0x3d377b) => {
      if (_0x5acba9.size === 0 || _0x95599.ui?.connectionLinesVisible === false) {
        return;
      }
      _renderEdgesByIds(_0x22411a, _0x5acba9, _0x95599.edges || {}, _0x95599.nodes || {}, _0x95599.viewport, element_380445, null, _0x3d377b, {
        pathStyle: _0x95599.ui?.connectionLineStyle
      });
    },
    renderSelectionOverlays: _0xb8e64 => {
      _selectionOverlay.render(_0xb8e64);
    }
  });
  const _0x176880 = () => rendererSelectionFastPath.reset();
  _resetSelectionFastPath = _0x176880;
  const rendererPanPreviewReconciler = createRendererPanPreviewReconciler({
    canvasEl: element_55c9c2,
    svgWrapper: element_a94483,
    getSnapshot: () => _currentSnapshot,
    hasPendingStoreRender: rendererPresentationSubscription.hasPendingFrame,
    markBusy: _rendererInteractionGrace.markBusy,
    renderViewport: renderViewport,
    renderNodes: _renderNodes,
    buildSelectionRelatedSets: _buildSelectionRelatedSets,
    normalizeSelectionRelatedHighlightColor: _normalizeSelectionRelatedHighlightColor,
    scheduleDeferredReconcile: _0x367e32
  });
  installNodeResizeGeometryPreviewer(typeof window === "undefined" ? null : window, () => _currentSnapshot, _ensureEdgeIndex, _nodeToEdgeIds, (_0x242f8e, _0x309a39, _0x221eeb) => _renderEdgesByIds(_0x22411a, _0x242f8e, _0x221eeb.edges || {}, _0x309a39, _0x221eeb.viewport, element_380445, null, null, {
    pathStyle: _0x221eeb.ui?.connectionLineStyle
  }));
  function _0x56266e(_0x445cc8, _0x396a68 = "steady", _0x31a491, {
    skipNodes = false
  } = {}) {
    const _0xe10ebe = Number.isFinite(_0x31a491?.nodeCount) ? _0x31a491.nodeCount : typeof _0x445cc8._nodeCount === "number" ? _0x445cc8._nodeCount : Object.keys(_0x445cc8.nodes || {}).length;
    const _0x141f82 = _0x4dd7f2(_0x445cc8, _0xe10ebe);
    const _0x52f076 = typeof _0x445cc8._edgesRev === "number" ? _0x445cc8._edgesRev : 0;
    const _0x4be6f7 = Number.isFinite(_0x445cc8._nodeGeometryRev) ? _0x445cc8._nodeGeometryRev : Number.isFinite(_0x445cc8._persistRev) ? _0x445cc8._persistRev : _0xe10ebe;
    const _0x389b9b = _0x52f076 !== _0x361f1c;
    const _0x8c04f4 = _0xe10ebe !== _0x5ae228 || _0x141f82 !== _0x2027dc;
    const _0x3a940c = skipNodes || _0x11e1f8 === _0x445cc8 && _0x396a68 === "steady" && !_0x8c04f4 && !_0x389b9b;
    if (_0x11e1f8 !== null) {
      _0x11e1f8 = null;
    }
    if (_0x8c04f4 || _0x389b9b) {
      _0x5ae228 = _0xe10ebe;
      _0x2027dc = _0x141f82;
      _0x361f1c = _0x52f076;
      _cleanupNodes(element_55c9c2, _0x445cc8.nodes);
      _cleanupEdges(_0x22411a, _0x445cc8.edges);
    }
    _ensureEdgeIndex(_0x445cc8.edges, _0x52f076);
    const _0x2aa067 = _0x445cc8.ui?.selectionRelatedHighlightEnabled === false ? {
      relatedNodeIds: new Set(),
      relatedEdgeIds: new Set()
    } : _buildSelectionRelatedSets(_0x445cc8.selectedNodeIds, _0x445cc8.edges);
    const _0xe6d6a4 = _normalizeSelectionRelatedHighlightColor(_0x445cc8.ui?.selectionRelatedHighlightColor);
    const remainingMs = _rendererInteractionGrace.getRemainingMs();
    const shouldDeferHeavyMediaForInteractionGrace2 = shouldDeferHeavyMediaForInteractionGrace({
      remainingMs: remainingMs,
      viewport: _0x445cc8.viewport,
      nodeCount: _0xe10ebe,
      hasPriorityMediaWork: false
    });
    const _0x3873f5 = _0x31a491?.hasPriorityMediaWork?.({
      needed: shouldDeferHeavyMediaForInteractionGrace2
    }) === true;
    const shouldDeferHeavyMediaForInteractionGrace3 = shouldDeferHeavyMediaForInteractionGrace({
      remainingMs: remainingMs,
      viewport: _0x445cc8.viewport,
      nodeCount: _0xe10ebe,
      hasPriorityMediaWork: _0x3873f5
    });
    const edges = _0x445cc8.edges || {};
    const _0x410940 = _getEdgeEntries(edges, _0x52f076);
    const _0x1db837 = _0x410940.length;
    const _0x2b5577 = _0x445cc8.ui?.connectionLinesVisible !== false;
    const shouldDeferDenseStructuralEdgeRender2 = shouldDeferDenseStructuralEdgeRender({
      renderMode: _0x396a68,
      nodeStructureChanged: _0x8c04f4,
      edgesRevChanged: _0x389b9b,
      nodeCount: _0xe10ebe,
      edgeCount: _0x1db837,
      connectionLinesVisible: _0x2b5577
    });
    const _0x1635d4 = shouldDeferDenseStructuralEdgeRender2 || _0x30c085;
    if (shouldDeferDenseStructuralEdgeRender2) {
      _0x30c085 = true;
    } else {
      _0x30c085 &&= false;
    }
    const {
      hasPendingStructuralOps: hasPendingStructuralOps,
      deferredParkCount = 0,
      hasPendingVisibleVideoMounts = false,
      hasPendingFullEligibleVisibleImageMounts = false
    } = _0x3a940c ? {
      hasPendingStructuralOps: false,
      deferredParkCount: 0,
      hasPendingVisibleVideoMounts: false,
      hasPendingFullEligibleVisibleImageMounts: false
    } : _renderNodes(element_55c9c2, _0x445cc8.nodes, _0x445cc8.selectedNodeIds, _0x2aa067.relatedNodeIds, _0xe6d6a4, _0x445cc8.connOverlay, _0x445cc8.pickConnectMode, _0x445cc8.viewport, _0x445cc8.edges, _0x445cc8._parentToChildren, _0x445cc8.ui && typeof _0x445cc8.ui.showVideoMeta === "boolean" ? _0x445cc8.ui.showVideoMeta : false, _0x445cc8, {
      mode: _0x396a68,
      deferHeavyMediaMount: shouldDeferHeavyMediaForInteractionGrace3,
      deferParking: remainingMs > 0,
      fullImageSettleReady: _lastViewportJumpAt <= 0 || _nowMs() - _lastViewportJumpAt >= FULL_ELIGIBLE_VISIBLE_IMAGE_SETTLED_BUDGET_DELAY_MS,
      deferInitialRasterPlanning: shouldDeferDenseStructuralEdgeRender2,
      framePlan: _0x31a491
    });
    const documentElement = document.documentElement;
    const _0xaf6dce = _0x1db837 >= MANY_EDGES_THRESHOLD;
    if (_0xaf6dce) {
      if (!documentElement.classList.contains("has-many-edges")) {
        documentElement.classList.add("has-many-edges");
      }
    } else if (documentElement.classList.contains("has-many-edges")) {
      documentElement.classList.remove("has-many-edges");
    }
    const interactionRenderState = getInteractionRenderState();
    const _0x35239f = _resolveDragRenderOffset(_0x445cc8, interactionRenderState);
    const connectionLineStyle = normalizeConnectionLineStyle(_0x445cc8.ui?.connectionLineStyle);
    let _0xd7389e = null;
    let _0x10ffa1 = "";
    let _0x482a3d = null;
    function _0x441927() {
      if (!_0xaf6dce) {
        return "";
      }
      if (!_0x10ffa1) {
        _0x10ffa1 = getCachedEdgeGeometrySignature(_0x410940, _0x445cc8.nodes, {
          edgesRev: _0x52f076,
          geometryRev: _0x4be6f7
        });
      }
      return _0x10ffa1;
    }
    function _0x3def62() {
      if (!_0x2b5577 || !_0xaf6dce) {
        return null;
      }
      if (!_0x482a3d) {
        _0x482a3d = getCachedEdgeVisibilityIndex(_0x410940, _0x445cc8.nodes, {
          edgesRev: _0x52f076,
          geometryRev: _0x4be6f7,
          geometrySignature: _0x441927()
        });
      }
      return _0x482a3d;
    }
    function _0x41f70b(_0x1316c5 = false) {
      if (!_0xd7389e) {
        _0xd7389e = _getEdgeContainerSize(element_380445);
      }
      const fullEdgeRenderSignature = buildFullEdgeRenderSignature({
        edgeEntries: _0x410940,
        nodes: _0x445cc8.nodes,
        viewport: _0x445cc8.viewport,
        dragOffsetCtx: _0x35239f,
        relatedEdgeIds: _0x2aa067.relatedEdgeIds,
        containerW: _0xd7389e.containerW,
        containerH: _0xd7389e.containerH,
        edgesRev: _0x52f076,
        geometryRev: _0x4be6f7,
        geometrySignature: _0x441927(),
        edgePathStyle: connectionLineStyle
      });
      if (!_0x1316c5 && fullEdgeRenderSignature === _lastFullEdgeRenderSignature) {
        return null;
      }
      return {
        containerSize: _0xd7389e,
        renderSignature: fullEdgeRenderSignature,
        geometryRevisionKey: "edges:" + _0x52f076 + "|nodes:" + _0x4be6f7,
        pathStyle: connectionLineStyle
      };
    }
    if (_0x1635d4) {
      _invalidateFullEdgeRenderSignature();
      if (shouldPrepareDenseStructuralEdgeFollowup({
        deferDenseStructuralFrame: shouldDeferDenseStructuralEdgeRender2,
        deferDenseStructuralEdgeRender: _0x1635d4,
        connectionLinesVisible: _0x2b5577,
        isManyEdges: _0xaf6dce
      })) {
        _0x3def62();
      }
    } else if (!_0x2b5577) {
      _clearRenderedEdges(_0x22411a);
    } else if (_0x389b9b) {
      if (_0x389b9b) {
        _ensureEdgeIndex(_0x445cc8.edges, _0x52f076);
      }
      const _0x10eea6 = _0x41f70b(true);
      _renderEdges(_0x22411a, edges, _0x445cc8.nodes, _0x445cc8.viewport, element_380445, _0x35239f, _0x2aa067.relatedEdgeIds, _0x410940, "edges-rev-changed", {
        ..._0x10eea6,
        edgeVisibilityIndex: _0x3def62()
      });
    } else if (interactionRenderState.isDragging) {
      _ensureEdgeIndex(_0x445cc8.edges, _0x52f076);
      const movedNodeIds = _0x35239f?.movedNodeIds || _collectMovedNodeIds(_0x445cc8, interactionRenderState);
      const set = new Set();
      for (const _0x7f51d3 of movedNodeIds) {
        const _0x20d740 = _nodeToEdgeIds.get(_0x7f51d3);
        if (!_0x20d740) {
          continue;
        }
        for (const _0x47531d of _0x20d740) {
          set.add(_0x47531d);
        }
      }
      if (set.size > 0) {
        _renderEdgesByIds(_0x22411a, set, edges, _0x445cc8.nodes, _0x445cc8.viewport, element_380445, _0x35239f, _0x2aa067.relatedEdgeIds, {
          containerSize: _0xd7389e || null,
          pathStyle: connectionLineStyle
        });
      } else if (!movedNodeIds || movedNodeIds.size === 0) {
        const _0x4d73a3 = _0x41f70b(false);
        if (_0x4d73a3) {
          _renderEdges(_0x22411a, edges, _0x445cc8.nodes, _0x445cc8.viewport, element_380445, _0x35239f, _0x2aa067.relatedEdgeIds, _0x410940, "drag-related-edges-unavailable", {
            ..._0x4d73a3,
            edgeVisibilityIndex: _0x3def62()
          });
        }
      }
    } else {
      const _0x4c1edd = _0x41f70b(false);
      if (_0x4c1edd) {
        _renderEdges(_0x22411a, edges, _0x445cc8.nodes, _0x445cc8.viewport, element_380445, _0x35239f, _0x2aa067.relatedEdgeIds, _0x410940, "steady", {
          ..._0x4c1edd,
          edgeVisibilityIndex: _0x3def62()
        });
      }
    }
    _renderPicker(_0x577aa0, _0x445cc8.picker, _0x35f72b);
    _renderSelectionRect(_0x55592e, _0x445cc8.selectionBox);
    _selectionOverlay.render(_0x445cc8);
    renderPickConnectBanner(pickConnectBannerEl, _0x445cc8.pickConnectMode);
    if (_0x1635d4) {
      const shouldUseDenseStructuralEdgeOnlyFollowup2 = shouldUseDenseStructuralEdgeOnlyFollowup({
        deferDenseStructuralFrame: shouldDeferDenseStructuralEdgeRender2,
        deferDenseStructuralEdgeRender: _0x1635d4,
        hasPendingStructuralOps: hasPendingStructuralOps
      });
      _0x11e1f8 = shouldUseDenseStructuralEdgeOnlyFollowup2 ? _0x445cc8 : null;
      _0x367e32(0, {
        bypassInteractionGrace: true,
        edgeOnlySnapshot: shouldUseDenseStructuralEdgeOnlyFollowup2 ? _0x445cc8 : null
      });
    } else if (hasPendingStructuralOps) {
      const _0x136b0a = resolveRendererLowZoomMountLimit({
        viewport: _0x445cc8.viewport,
        nodeCount: _0xe10ebe
      }) > 0;
      _0x367e32(Math.min(getRendererStructuralReconcileDelayMs(_0xe10ebe), hasPendingVisibleVideoMounts ? VISIBLE_VIDEO_STRUCTURAL_RECONCILE_DELAY_MS : hasPendingFullEligibleVisibleImageMounts ? FULL_ELIGIBLE_VISIBLE_IMAGE_RECONCILE_DELAY_MS : _0x136b0a ? 360 : 96), {
        bypassInteractionGrace: hasPendingFullEligibleVisibleImageMounts === true
      });
    } else if (remainingMs > 0) {
      _0x367e32(remainingMs + 16);
    }
    rendererSelectionFastPath.rememberRenderedSnapshot(_0x445cc8);
  }
  function _0x7bbf0(_0x210db7, {
    skipNodesForDenseEdgeFollowup = false
  } = {}) {
    if (!_0x210db7 || !rendererPresentationSubscription.isActive()) {
      return;
    }
    const isPerfProbeEnabled2 = isPerfProbeEnabled();
    const _0x57ca11 = isPerfProbeEnabled2 && typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : 0;
    let _0x4518c6 = "steady";
    try {
      const interactionRenderState = getInteractionRenderState();
      const viewportPanPreview = getViewportPanPreview();
      const viewportInteractionState = readViewportInteractionState({
        interactionState: interactionRenderState
      });
      const _0x340af5 = viewportPanPreview && !viewportInteractionState.isViewportBusy ? readViewportInteractionState({
        interactionState: interactionRenderState,
        panPreviewActive: true
      }) : viewportInteractionState;
      const _0x3b9f77 = typeof _0x210db7._nodeCount === "number" ? _0x210db7._nodeCount : Object.keys(_0x210db7.nodes || {}).length;
      const _0x2370d7 = _0x4dd7f2(_0x210db7, _0x3b9f77);
      const _0x232fa4 = typeof _0x210db7._edgesRev === "number" ? _0x210db7._edgesRev : 0;
      const isDragging = (interactionRenderState.isDragging || interactionRenderState.isDraggingCell) && interactionRenderState.isCommittingDrag !== true;
      const _0x15c5d8 = _0x3b9f77 !== _0x5ae228 || _0x2370d7 !== _0x2027dc;
      const _0x3a5574 = isDragging && (_0x15c5d8 || _0x232fa4 !== _0x361f1c);
      const _0x7adb69 = !_0x340af5.isViewportBusy && _viewportJumpDetector.consume(_0x210db7.viewport);
      if (_0x340af5.isViewportBusy || isDragging || _0x7adb69) {
        _rendererMediaRuntimePreparer.pause();
      }
      const remainingMs = _rendererInteractionGrace.getRemainingMs();
      const viewport = _0x340af5.isViewportBusy ? viewportPanPreview || _0x210db7.viewport : _0x210db7.viewport;
      let _0x5f2094 = null;
      const _0x216015 = () => {
        _0x5f2094 ||= createRendererFramePlan({
          snapshot: _0x210db7,
          viewport: viewport,
          containerRect: _getCachedContainerSize(_containerSizeSourceEl),
          nodeCount: _0x3b9f77
        });
        return _0x5f2094;
      };
      const shouldPauseViewportMediaForInteractionGrace2 = _0x340af5.isViewportBusy !== true && _0x7adb69 !== true && shouldPauseViewportMediaForInteractionGrace({
        remainingMs: remainingMs,
        viewport: _0x210db7.viewport,
        nodeCount: _0x3b9f77,
        hasPriorityMediaWork: false
      });
      const _0x498f55 = shouldPauseViewportMediaForInteractionGrace2 ? _0x216015().hasPriorityMediaWork() : false;
      const isViewportBusy = _0x340af5.isViewportBusy || _0x7adb69 || shouldPauseViewportMediaForInteractionGrace({
        remainingMs: remainingMs,
        viewport: _0x210db7.viewport,
        nodeCount: _0x3b9f77,
        hasPriorityMediaWork: _0x498f55
      });
      syncRendererViewportMediaPreloadPause(isViewportBusy);
      cancelQueuedViewportInteractionPreloads(isViewportBusy);
      const shouldHydratePriorityMediaDuringViewportInteraction2 = shouldHydratePriorityMediaDuringViewportInteraction({
        interactionActive: _0x340af5.isViewportAnimating || _0x340af5.isPanning || _0x340af5.isZooming,
        hasPriorityMediaWork: _0x498f55
      });
      const viewportInteractionReconcileDelay = resolveViewportInteractionReconcileDelay({
        hasPriorityMediaWork: _0x498f55
      });
      renderViewport(element_55c9c2, viewport, _0x210db7.ui?.titleFollowsCanvasZoom === true);
      if (_0x340af5.isViewportAnimating) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = shouldHydratePriorityMediaDuringViewportInteraction2 ? "viewport-animating-priority-media" : "viewport-animating";
        if (element_a94483.style.display === "none") {
          element_a94483.style.display = "";
        }
        if (shouldHydratePriorityMediaDuringViewportInteraction2) {
          _0x550e6d(_0x210db7, viewport, _0x4518c6, _0x216015());
        }
        _0x367e32(viewportInteractionReconcileDelay);
        return;
      }
      if (_0x340af5.isPanning) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = "panning";
        const _0x3d6051 = performance.now();
        if (_0x3d6051 - _0x2c7051 > 80) {
          _0x2c7051 = _0x3d6051;
          _renderCullingOnly(element_55c9c2, _0x210db7.nodes, viewport);
        }
        if (element_a94483.style.display === "none") {
          element_a94483.style.display = "";
        }
        _0x367e32(viewportInteractionReconcileDelay);
        return;
      }
      if (isDragging && !_0x3a5574) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = "dragging";
        if (element_a94483.style.display === "none") {
          element_a94483.style.display = "";
        }
        _0x367e32();
        return;
      }
      if (_0x340af5.isZooming) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = shouldHydratePriorityMediaDuringViewportInteraction2 ? "zooming-priority-media" : "zooming";
        if (element_a94483.style.display === "none") {
          element_a94483.style.display = "";
        }
        if (shouldHydratePriorityMediaDuringViewportInteraction2) {
          _0x550e6d(_0x210db7, viewport, _0x4518c6, _0x216015());
        }
        _0x367e32(viewportInteractionReconcileDelay);
        return;
      }
      if (consumeRendererNodeDragCommitHint() && !_0x15c5d8 && _0x232fa4 === _0x361f1c) {
        _0x4518c6 = "drag-commit-deferred";
        _rendererInteractionGrace.markBusy();
        if (element_a94483.style.display === "none") {
          element_a94483.style.display = "";
        }
        _0x367e32(RENDERER_VIRTUALIZATION_CONFIG.dragCommitReconcileDelayMs);
        return;
      }
      if (_0x3a5574) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = "dragging-structural";
      } else if (_0x7adb69) {
        _rendererInteractionGrace.markBusy();
        _0x4518c6 = "viewport-jump";
        _lastViewportJumpAt = _nowMs();
        _0x22b723();
      } else {
        _0x22b723();
        _rendererInteractionGrace.markIdle();
      }
      if (element_a94483.style.display === "none") {
        element_a94483.style.display = "";
      }
      _0x56266e(_0x210db7, skipNodesForDenseEdgeFollowup ? "dense-edge-followup" : _0x4518c6, skipNodesForDenseEdgeFollowup ? null : _0x216015(), {
        skipNodes: skipNodesForDenseEdgeFollowup
      });
      if (!_0x3a5574) {
        _mediaPresentation.resume();
        _rendererMediaRuntimePreparer.resume();
      }
    } finally {
      if (isPerfProbeEnabled2 && typeof performance !== "undefined" && typeof performance.now === "function") {
        const _0x5f4709 = typeof _0x210db7._nodeCount === "number" ? _0x210db7._nodeCount : Object.keys(_0x210db7.nodes || {}).length;
        recordRenderFrameSample({
          mode: _0x4518c6,
          durationMs: performance.now() - _0x57ca11,
          nodeCount: _0x5f4709,
          edgeCount: Object.keys(_0x210db7.edges || {}).length,
          mountedNodeCount: _mountedNodeIds.size,
          parkedNodeCount: _parkedNodeIds.size,
          ..._fastPreviewLayer.getStats()
        });
      }
    }
  }
  function _0x5ca637(_0xdd1d4d) {
    if (!_0xdd1d4d || !rendererPresentationSubscription.isActive()) {
      return false;
    }
    const _0x310975 = _currentSnapshot;
    const _0x4d04a0 = _0x310975?.nodes?.[_0xdd1d4d];
    if (!_0x4d04a0) {
      return false;
    }
    const _0x1c25da = _componentMap.get(_0xdd1d4d);
    const _0x1f2bc0 = _wrapperMap.get(_0xdd1d4d);
    if (!_0x1c25da || typeof _0x1c25da.update !== "function") {
      return false;
    }
    if (!_mountedNodeIds.has(_0xdd1d4d) || !_0x1f2bc0?.isConnected) {
      return false;
    }
    const set = new Set(_0x310975.selectedNodeIds || []);
    const _0x570ab7 = set.has(_0xdd1d4d);
    const relatedNodeIds = _buildSelectionRelatedSets(set, _0x310975.edges || {}).relatedNodeIds;
    const _0x31d355 = !_0x570ab7 && relatedNodeIds.has(_0xdd1d4d);
    const _0x171e67 = _getIncomingEdgeSignature(_0xdd1d4d, _0x310975.edges || {}, _0x310975.nodes || {});
    const _0x3cfcad = syncNodeMediaLodMode(_0x1f2bc0, _0x4d04a0, _0x310975.viewport);
    const rendererNodeSignature = buildRendererNodeSignature({
      node: _0x4d04a0,
      inEdgeSig: _0x171e67,
      pickMode: _0x310975.pickConnectMode,
      isSelected: _0x570ab7,
      isSelectionRelated: _0x31d355,
      showVideoMeta: _0x310975.ui?.showVideoMeta === true,
      viewport: _0x310975.viewport,
      mediaLodMode: _0x3cfcad
    });
    _pendingNodeDataMap.delete(_0xdd1d4d);
    _nodeDataSnapshotMap.set(_0xdd1d4d, rendererNodeSignature);
    _0x1c25da.update(_0x4d04a0);
    return true;
  }
  function _0x514e69(_0x36a202) {
    const _0x25d061 = Array.isArray(_0x36a202) ? _0x36a202 : [_0x36a202];
    let _0x1450de = false;
    for (const _0x121f12 of new Set(_0x25d061.filter(Boolean))) {
      _0x1450de = _0x5ca637(_0x121f12) || _0x1450de;
    }
    return _0x1450de;
  }
  function _0x5f5c7a(_0x32ced0, _0x52c6de = {}) {
    if (!rendererPresentationSubscription.isActive()) {
      return false;
    }
    if (_0x52c6de?.settleInteraction === true) {
      const _0xd487f9 = _currentSnapshot;
      if (_0xd487f9 && _0xd487f9.ui?.connectionLinesVisible !== false) {
        const _0x123339 = _0xd487f9.ui?.selectionRelatedHighlightEnabled === false ? {
          relatedEdgeIds: new Set()
        } : _buildSelectionRelatedSets(_0xd487f9.selectedNodeIds || [], _0xd487f9.edges || {});
        const _0x7047c8 = _edgeLayer.settleDynamicEdges({
          svgEl: _0x22411a,
          edges: _0xd487f9.edges || {},
          nodes: _0xd487f9.nodes || {},
          viewport: _0xd487f9.viewport,
          containerEl: element_380445,
          relatedEdgeIds: _0x123339.relatedEdgeIds,
          options: {
            pathStyle: _0xd487f9.ui?.connectionLineStyle
          }
        });
        if (_0x7047c8.mutated) {
          _invalidateFullEdgeRenderSignature();
        }
      }
      return _0x5b06b6(_0x32ced0);
    }
    if (rendererSelectionFastPath.flushSelectionOnlySnapshot(_currentSnapshot, {
      allowPendingRaf: true,
      cancelPendingRaf: true
    })) {
      return true;
    }
    return _0x5b06b6(_0x32ced0);
  }
  function _0x5b06b6(_0x20e4b1, _0x29bea1 = {}) {
    if (!_0x20e4b1) {
      return false;
    }
    const _0x509320 = _currentSnapshot;
    const nodes = _0x509320?.nodes || {};
    if (!_0x509320 || !nodes) {
      return false;
    }
    const _0x215201 = Array.isArray(_0x20e4b1) ? _0x20e4b1 : [_0x20e4b1];
    const _0x4fece7 = Array.isArray(_0x509320.selectedNodeIds) ? _0x509320.selectedNodeIds : [];
    const set = new Set(_0x4fece7);
    const selectedNodeRankMap = buildSelectedNodeRankMap(_0x4fece7);
    const edges = _0x509320.edges || {};
    const _0x55aeb0 = typeof _0x509320._edgesRev === "number" ? _0x509320._edgesRev : 0;
    _ensureEdgeIndex(edges, _0x55aeb0);
    const _0x3575a6 = _0x509320.ui?.selectionRelatedHighlightEnabled === false ? {
      relatedNodeIds: new Set()
    } : _buildSelectionRelatedSets(set, edges);
    const relatedNodeIds = _0x3575a6.relatedNodeIds || new Set();
    const _0x3f0f27 = _normalizeSelectionRelatedHighlightColor(_0x509320.ui?.selectionRelatedHighlightColor);
    const viewport = _0x509320.viewport || {
      x: 0,
      y: 0,
      zoom: 1
    };
    const {
      width: width,
      height: height
    } = _getCachedContainerSize(element_55c9c2.parentElement || element_55c9c2);
    const interactionRenderState = getInteractionRenderState();
    const rendererDragTargetSet = buildRendererDragTargetSet({
      dragContext: interactionRenderState,
      selectedNodeSet: set,
      parentToChildren: _0x509320._parentToChildren || {}
    });
    const _0x3f931e = _0x509320.ui && typeof _0x509320.ui.showVideoMeta === "boolean" ? _0x509320.ui.showVideoMeta : false;
    let _0x369a66 = false;
    for (const _0x177554 of new Set(_0x215201.filter(Boolean))) {
      const _0x3802d1 = nodes[_0x177554];
      const _0x93e6e2 = _wrapperMap.get(_0x177554);
      if (!_0x3802d1 || !_mountedNodeIds.has(_0x177554) || !_0x93e6e2?.isConnected) {
        continue;
      }
      const _0x3176d5 = set.has(_0x177554);
      const _0x44c293 = !_0x3176d5 && relatedNodeIds.has(_0x177554);
      const _0x1f6d27 = _getIncomingEdgeSignature(_0x177554, edges, nodes);
      const _0x352cbd = syncNodeMediaLodMode(_0x93e6e2, _0x3802d1, viewport);
      const rendererNodeSignature = buildRendererNodeSignature({
        node: _0x3802d1,
        inEdgeSig: _0x1f6d27,
        pickMode: _0x509320.pickConnectMode,
        isSelected: _0x3176d5,
        isSelectionRelated: _0x44c293,
        showVideoMeta: _0x3f931e,
        viewport: viewport,
        mediaLodMode: _0x352cbd
      });
      _syncMountedNodePresentation({
        wrapperEl: _0x93e6e2,
        node: _0x3802d1,
        nodeId: _0x177554,
        selectedNodeSet: set,
        selectedNodeRankMap: selectedNodeRankMap,
        connOverlay: _0x509320.connOverlay,
        pickMode: _0x509320.pickConnectMode,
        viewport: viewport,
        containerW: width,
        containerH: height,
        dragContext: interactionRenderState,
        dragTargets: rendererDragTargetSet,
        showVideoMeta: _0x3f931e,
        relatedNodeIds: relatedNodeIds,
        relatedHighlightColor: _0x3f0f27,
        inEdgeSig: _0x1f6d27,
        signature: rendererNodeSignature,
        mediaLodMode: _0x352cbd,
        skipInstanceUpdate: _0x29bea1?.skipInstanceUpdate !== false
      });
      if (shouldHydrateVideoMediaImmediately({
        node: _0x3802d1,
        nodeId: _0x177554,
        isSelected: _0x3176d5,
        isSelectionRelated: _0x44c293,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x509320.connOverlay,
        pickMode: _0x509320.pickConnectMode
      })) {
        if (_componentMap.get(_0x177554)?._rendererMediaDeferred === true) {
          _videoHydrationBackpressure.markPriorityWork();
        }
        _rendererDeferredMedia.hydrateNow(_0x177554);
      }
      _0x369a66 = true;
    }
    return _0x369a66;
  }
  if (typeof window !== "undefined") {
    window.v2Renderer = window.v2Renderer || {};
    Object.assign(window.v2Renderer, {
      flushNode: _0x5ca637,
      flushNodes: _0x514e69,
      flushSelection: _0x5f5c7a
    });
  }
  rendererPresentationSubscription.connect(_0x35f72b);
  const _0x1daa46 = () => {
    rendererPresentationSubscription.dispose();
    rendererSelectionFastPath.reset();
    if (_resetSelectionFastPath === _0x176880) {
      _resetSelectionFastPath = null;
    }
    _0x22b723();
    rendererPanPreviewReconciler.dispose();
    _rendererMediaRuntimePreparer.clear();
    if (_schedulePreparedMediaRuntimeCommit === _0xa572a3) {
      _schedulePreparedMediaRuntimeCommit = null;
    }
    _fastPreviewContinuation.reset();
    if (_containerResizeObserver) {
      _containerResizeObserver.disconnect();
      _containerResizeObserver = null;
    }
    _containerResizeHandler = null;
    _containerSizeSourceEl = null;
    _mediaPresentation.clear();
    _sourceVideoSourceKeySnapshotMap.clear();
    _pendingSourceVideoActivationIds.clear();
    _sourceVideoActivationRev = null;
    _sourceVideoActivationNodesRef = null;
    _nodeTimerController.clear();
    _currentSnapshot = null;
    clearRendererViewportMediaPreloadPause();
    element_a94483?.remove?.();
    _0x577aa0?.remove?.();
    pickConnectBannerEl?.remove?.();
    _selectionOverlay.unmount();
    _0x55592e?.remove?.();
  };
  _0x1daa46.setPresentationActive = rendererPresentationSubscription.setActive;
  return _0x1daa46;
}
function _buildGroupOutputOrderSignature(_0x3a14c0, _0x3ca65c) {
  const _0x3ad6a2 = [];
  const _0x5e985c = Array.isArray(_0x3a14c0?.groupOutputSourceOrder) ? _0x3a14c0.groupOutputSourceOrder.map(_0x5d39a0 => String(_0x5d39a0 || "").trim()).join(">") : "";
  if (_0x5e985c) {
    _0x3ad6a2.push("global:" + _0x5e985c);
  }
  const _0x17a774 = String(_0x3ca65c || "").trim();
  const groupOutputSourceOrderByTarget = _0x3a14c0?.groupOutputSourceOrderByTarget;
  const _0x144b5a = _0x17a774 && groupOutputSourceOrderByTarget && typeof groupOutputSourceOrderByTarget === "object" && !Array.isArray(groupOutputSourceOrderByTarget) && Array.isArray(groupOutputSourceOrderByTarget[_0x17a774]) ? groupOutputSourceOrderByTarget[_0x17a774].map(_0x498150 => String(_0x498150 || "").trim()).join(">") : "";
  if (_0x144b5a) {
    _0x3ad6a2.push("target:" + _0x144b5a);
  }
  return _0x3ad6a2.join("|");
}
function _getIncomingEdgeSignature(_0x41fa36, _0xbf5de8, _0x182213) {
  const _0x1df0ac = [];
  const _0x395d7c = String(_0x182213?.[_0x41fa36]?.parentId || "").trim();
  const _0x437805 = [["direct", _0x41fa36]];
  if (_0x395d7c && isNodeType(_0x182213?.[_0x395d7c], "group")) {
    _0x437805.push(["shared:" + _0x395d7c, _0x395d7c]);
  }
  for (const [_0x50ed8d, _0xbf9c93] of _0x437805) {
    for (const _0x4208aa of _incomingEdgeIdsByTarget.get(_0xbf9c93) || []) {
      const _0x8024c = _0xbf5de8?.[_0x4208aa];
      if (!_0x8024c || _0x8024c.targetId !== _0xbf9c93) {
        continue;
      }
      const _0x288951 = _0x182213?.[_0x8024c.sourceId];
      const _0x32c620 = typeof _0x288951?._bizRev === "number" ? _0x288951._bizRev : 0;
      const _0x3be1ff = String(_0x8024c.refSlot || "");
      const _0x5f3d4c = _buildGroupOutputOrderSignature(_0x8024c, _0x41fa36);
      _0x1df0ac.push(_0x50ed8d + ":" + _0x8024c.id + ":" + _0x8024c.sourceId + ":" + _0x3be1ff + ":" + _0x32c620 + ":" + buildGroupOutputMembershipSignature(_0x288951, _0x182213) + ":" + _0x5f3d4c);
    }
  }
  return _0x1df0ac.join(",");
}
function _registerNodeRuntime(_0x16d9df) {
  if (!_0x16d9df?.nodeId || !_0x16d9df.wrapperEl || !_0x16d9df.instance) {
    return null;
  }
  const elementById = document.getElementById(_0x16d9df.nodeId);
  if (elementById && elementById !== _0x16d9df.wrapperEl && !_wrapperMap.has(_0x16d9df.nodeId)) {
    elementById.remove();
  }
  _componentMap.set(_0x16d9df.nodeId, _0x16d9df.instance);
  _wrapperMap.set(_0x16d9df.nodeId, _0x16d9df.wrapperEl);
  _nodeTypeSnapshotMap.set(_0x16d9df.nodeId, _0x16d9df.canonicalType);
  return _0x16d9df;
}
function _createNodeRuntime(_0x2df6f8, _0x1f18c6, _0x2e6873, _0x7cd220, _0x475774, _0x2e1038 = {}) {
  return _registerNodeRuntime(prepareRendererNodeRuntime({
    node: _0x2df6f8,
    selectedNodeSet: _0x1f18c6,
    selectedNodeRankMap: _0x2e6873,
    dragContext: _0x7cd220,
    dragTargets: _0x475774,
    options: _0x2e1038
  }));
}
function _ensureVideoMetaEl(element_561464, _0x4f9e1d) {
  if (!element_561464.__v2_video_meta_el) {
    const element = document.createElement("div");
    element.className = "node-video-meta";
    element.dataset.nodeId = _0x4f9e1d;
    element.dataset.visible = "0";
    element.textContent = "";
    element_561464.appendChild(element);
    element_561464.__v2_video_meta_el = element;
  }
}
function _buildNodePresentationStableKey({
  node: _0x505258,
  nodeId: _0x45e95d,
  signature: _0x1ff8e,
  visible: _0x2613f5,
  isSelected: _0x485eb3,
  isSelectionRelated: _0x285d38,
  relatedHighlightColor: _0x1944fb,
  connOverlay: _0x192cd1,
  pickMode: _0x3f3413,
  showVideoMeta: _0x5352fc,
  focused: _0x20c364
} = {}) {
  const _0x3d91c9 = _0x192cd1?.srcId === _0x45e95d ? "1" : "0";
  const _0x3f07d9 = _0x192cd1?.hoverId === _0x45e95d ? "1" : "0";
  const _0x4f5548 = _0x192cd1?.invalidNodeIds?.includes?.(_0x45e95d) ? "1" : "0";
  const _0x277e7 = _0x3f3413?.active && _0x3f3413.sourceNodeId === _0x45e95d ? "1" : "0";
  const _0x1842a5 = _0x3f3413?.active && _0x3f3413.hoverNodeId === _0x45e95d ? "1" : "0";
  const _0x137246 = _0x5352fc && isNodeType(_0x505258, ["source-video", "ai-video"]) ? [_0x505258?.videoFps || "", _0x505258?.videoFrameCount || "", _0x505258?.videoWidth || "", _0x505258?.videoHeight || ""].join(",") : "";
  return [_0x1ff8e || "", _0x2613f5 ? "1" : "0", _0x485eb3 ? "1" : "0", _0x285d38 ? "1" : "0", _0x1944fb || "", _0x3d91c9, _0x3f07d9, _0x4f5548, String(_0x192cd1?.side || ""), _0x277e7, _0x1842a5, String(_0x3f3413?.handleDirection || ""), _0x5352fc ? "1" : "0", _0x137246, _0x505258?.generationStartTime || "", _0x505258?.generationDuration ?? "", resolveGenerationUiState(_0x505258), _0x20c364 ? "1" : "0"].join("|");
}
function _syncMountedNodePresentation({
  wrapperEl: element_5dfd84,
  node: _0x31f349,
  nodeId: _0x30bbfe,
  selectedNodeSet: _0x44b9a1,
  selectedNodeRankMap: _0x4e12d3,
  connOverlay: _0x5af6f0,
  pickMode: _0x6e3f9,
  viewport: _0x709872,
  containerW: _0x4ad418,
  containerH: _0x3cb64f,
  dragContext: _0x4adfa7,
  dragTargets: _0x58f3a6,
  showVideoMeta: _0x308aa5,
  relatedNodeIds: _0x5a0e46,
  relatedHighlightColor: _0x4034fb,
  inEdgeSig: _0x12ae62,
  signature: _0x5a2344,
  mediaLodMode = null,
  skipInstanceUpdate = false,
  deferInstanceUpdate = false,
  mountedThisFrame = false,
  lifecycleStats = null,
  allowActiveDetailHydration = true
}) {
  let _0x51857a = false;
  let _0xac0b81 = false;
  const _0x46ff04 = _0x31f349.x + "," + _0x31f349.y + "," + _0x31f349.width + "," + _0x31f349.height;
  const _0x118456 = element_5dfd84._posKey !== _0x46ff04;
  const isDragging = _0x4adfa7?.isDragging && _0x58f3a6 && _0x58f3a6.has(_0x30bbfe);
  const _0x468ab1 = isDragging ? Number.isFinite(_0x4adfa7.pendingDx) ? _0x4adfa7.pendingDx : 0 : 0;
  const _0x57fd4a = isDragging ? Number.isFinite(_0x4adfa7.pendingDy) ? _0x4adfa7.pendingDy : 0 : 0;
  const _0x570e01 = _isNodeVisible(_0x31f349, _0x709872, _0x4ad418, _0x3cb64f, _0x468ab1, _0x57fd4a);
  const _0x3a3c65 = _componentMap.get(_0x30bbfe);
  if (mediaLodMode === null) {
    syncNodeMediaLodMode(element_5dfd84, _0x31f349, _0x709872);
  }
  if (_0x118456) {
    element_5dfd84._posKey = _0x46ff04;
    element_5dfd84.style.width = _0x31f349.width + "px";
    element_5dfd84.style.height = _0x31f349.height + "px";
  }
  syncRendererNodeDragTransform(element_5dfd84, _0x31f349, {
    active: isDragging,
    offsetX: _0x468ab1,
    offsetY: _0x57fd4a,
    positionChanged: _0x118456
  });
  if (isNodeType(_0x31f349, ["source-video", "ai-video"])) {
    _ensureVideoMetaEl(element_5dfd84, _0x30bbfe);
  }
  const _0x192cb9 = _0x4adfa7.isDragging === true && _0x58f3a6?.has?.(_0x30bbfe) === true;
  if (_0x192cb9) {
    element_5dfd84.classList.add("is-dragging");
  } else {
    element_5dfd84.classList.remove("is-dragging");
  }
  if (_0x192cb9 && (_0x4adfa7.hasMoved || !_0x4adfa7.wasSelectedOnDown)) {
    element_5dfd84.classList.add("is-ui-hidden");
  } else {
    element_5dfd84.classList.remove("is-ui-hidden");
  }
  const _0x2eb2bd = _0x44b9a1.has(_0x30bbfe);
  const _0x7c9a4b = !_0x2eb2bd && _0x5a0e46?.has(_0x30bbfe);
  if (!_0x570e01) {
    if (_0x3a3c65 && typeof _0x3a3c65.syncSelectionState === "function") {
      _0x3a3c65.syncSelectionState({
        selected: false,
        singleSelected: false,
        visible: false
      });
    }
    _nodeTimerController.hideNode(_0x30bbfe);
    if (element_5dfd84.style.display !== "none") {
      element_5dfd84.style.display = "none";
    }
    if (_0x3a3c65?.update && !skipInstanceUpdate && _0x5a2344 !== _nodeDataSnapshotMap.get(_0x30bbfe)) {
      const shouldKeepHiddenHeavyMediaUpdatePending2 = shouldKeepHiddenHeavyMediaUpdatePending({
        node: _0x31f349,
        nodeId: _0x30bbfe,
        isSelected: _0x2eb2bd,
        dragTargets: _0x58f3a6
      });
      if (deferInstanceUpdate || shouldKeepHiddenHeavyMediaUpdatePending2) {
        _pendingNodeDataMap.set(_0x30bbfe, {
          node: _0x31f349,
          signature: _0x5a2344
        });
        recordRendererLifecycleSkippedUpdate(lifecycleStats);
      } else {
        _nodeDataSnapshotMap.set(_0x30bbfe, _0x5a2344);
        const _0xaf634 = lifecycleStats ? _nowMs() : 0;
        _0x3a3c65.update(_0x31f349);
        _0xac0b81 = true;
        if (lifecycleStats) {
          recordRendererLifecycleDuration(lifecycleStats, "update", _0x31f349, _nowMs() - _0xaf634, "hidden");
        }
      }
    } else if (_0x3a3c65?.update && skipInstanceUpdate && _0x5a2344 !== _nodeDataSnapshotMap.get(_0x30bbfe)) {
      recordRendererLifecycleSkippedUpdate(lifecycleStats);
    }
    return {
      deferredUpdate: _0x51857a,
      didUpdate: _0xac0b81
    };
  }
  if (element_5dfd84.style.display === "none") {
    element_5dfd84.style.display = "";
  }
  const _0x519fb5 = typeof document !== "undefined" && !!document.activeElement && element_5dfd84.contains(document.activeElement);
  const _0x551352 = _buildNodePresentationStableKey({
    node: _0x31f349,
    nodeId: _0x30bbfe,
    signature: _0x5a2344,
    visible: _0x570e01,
    isSelected: _0x2eb2bd,
    isSelectionRelated: _0x7c9a4b,
    relatedHighlightColor: _0x4034fb,
    connOverlay: _0x5af6f0,
    pickMode: _0x6e3f9,
    showVideoMeta: _0x308aa5,
    focused: _0x519fb5
  });
  if (!mountedThisFrame && !isDragging && element_5dfd84.dataset?.detailStage !== "deferred" && _nodeDataSnapshotMap.get(_0x30bbfe) === _0x5a2344 && element_5dfd84._presentationStableKey === _0x551352) {
    return {
      deferredUpdate: false,
      didUpdate: false
    };
  }
  element_5dfd84._presentationStableKey = _0x551352;
  syncNodeMediaMetricsDataset(element_5dfd84, _0x31f349);
  const shouldForceDeferActiveNodeDetails2 = shouldForceDeferActiveNodeDetails({
    nodeId: _0x30bbfe,
    dragContext: _0x4adfa7,
    dragTargets: _0x58f3a6
  });
  const _0x54670c = element_5dfd84.classList.contains("selected");
  if (_0x2eb2bd !== _0x54670c) {
    if (_0x2eb2bd) {
      element_5dfd84.classList.add("selected", "v2-selected");
    } else {
      element_5dfd84.classList.remove("selected", "v2-selected");
      element_5dfd84.style.outline = "";
    }
  }
  if (_0x7c9a4b) {
    element_5dfd84.classList.add("selection-related");
    const _0x2dd984 = "selection-related-color-" + _normalizeSelectionRelatedHighlightColor(_0x4034fb);
    for (const _0x53b8bd of SELECTION_RELATED_HIGHLIGHT_COLORS) {
      const _0x1b379a = "selection-related-color-" + _0x53b8bd;
      if (_0x1b379a !== _0x2dd984) {
        element_5dfd84.classList.remove(_0x1b379a);
      }
    }
    element_5dfd84.classList.add(_0x2dd984);
  } else {
    element_5dfd84.classList.remove("selection-related");
    for (const _0x5d1fb9 of SELECTION_RELATED_HIGHLIGHT_COLORS) {
      element_5dfd84.classList.remove("selection-related-color-" + _0x5d1fb9);
    }
  }
  if (allowActiveDetailHydration !== false && !shouldForceDeferActiveNodeDetails2 && _nodeDetailHydration.isNodeDetailActive({
    node: _0x31f349,
    nodeId: _0x30bbfe,
    isSelected: _0x2eb2bd,
    connOverlay: _0x5af6f0,
    pickMode: _0x6e3f9,
    relatedNodeIds: _0x5a0e46
  })) {
    if (isNodeType(_0x31f349, ["source-video", "ai-video", "video"]) && element_5dfd84?.dataset?.detailStage === "deferred") {
      _videoHydrationBackpressure.markPriorityWork();
    }
    _nodeDetailHydration.hydrateNodeDetails(_0x30bbfe, element_5dfd84);
  }
  if (_0x3a3c65 && typeof _0x3a3c65.syncSelectionState === "function") {
    _0x3a3c65.syncSelectionState({
      selected: _0x2eb2bd,
      singleSelected: _0x44b9a1.size === 1,
      visible: true
    });
  }
  const rendererNodeZIndex = getRendererNodeZIndex(_0x31f349, _0x2eb2bd, _0x4e12d3?.get?.(_0x30bbfe) ?? -1, {
    isFocused: _0x519fb5
  });
  syncRendererNodePresentationZIndex(element_5dfd84, rendererNodeZIndex);
  if (isNodeType(_0x31f349, "group")) {
    const color = _0x31f349.color || "var(--indigo)";
    const rendererGroupColorWithOpacity = getRendererGroupColorWithOpacity(color, "60");
    const rendererGroupColorWithOpacity2 = getRendererGroupColorWithOpacity(color, "05");
    if (element_5dfd84.style.borderColor !== rendererGroupColorWithOpacity) {
      element_5dfd84.style.borderColor = rendererGroupColorWithOpacity;
    }
    if (element_5dfd84.style.backgroundColor !== rendererGroupColorWithOpacity2) {
      element_5dfd84.style.backgroundColor = rendererGroupColorWithOpacity2;
    }
    if (element_5dfd84.style.getPropertyValue("--current-group-color") !== color) {
      element_5dfd84.style.setProperty("--current-group-color", color);
    }
  }
  const __v2_name_el = element_5dfd84.__v2_name_el;
  const nodeType = normalizeNodeType(_0x31f349.type);
  const _0x241734 = __v2_name_el ? getRendererNodeLabelKind(nodeType) : "";
  if (__v2_name_el) {
    if (_0x241734) {
      if (__v2_name_el.dataset.labelKind !== _0x241734) {
        __v2_name_el.dataset.labelKind = _0x241734;
      }
    } else if ("labelKind" in __v2_name_el.dataset) {
      delete __v2_name_el.dataset.labelKind;
    }
  }
  if (__v2_name_el && __v2_name_el.contentEditable !== "true") {
    const rendererDefaultNodeLabel = getRendererDefaultNodeLabel(_0x31f349);
    const hasNodeTypeBetaBadge2 = hasNodeTypeBetaBadge(nodeType);
    const _0x3e8c21 = _0x31f349.name || rendererDefaultNodeLabel;
    const rendererNodeLabelText = formatRendererNodeLabelText(_0x3e8c21);
    __v2_name_el.dataset.fullName = _0x3e8c21;
    __v2_name_el.dataset.isBeta = hasNodeTypeBetaBadge2 ? "1" : "0";
    clearRendererNodeLabelTooltip(__v2_name_el);
    const _0x25cffd = __v2_name_el.querySelector(".node-label-icon");
    const _0x3a7ef6 = __v2_name_el.querySelector(".node-label-text");
    const _0x599f0d = rendererNodeLabelText || rendererDefaultNodeLabel;
    const labelKind = _0x25cffd?.dataset.labelKind || "";
    if (labelKind !== _0x241734 || _0x3a7ef6?.textContent !== _0x599f0d || (hasNodeTypeBetaBadge2 ? __v2_name_el.dataset.betaLabel !== _0x3e8c21 : "betaLabel" in __v2_name_el.dataset)) {
      setRendererNodeLabelContent(__v2_name_el, {
        labelKind: _0x241734,
        displayLabelText: rendererNodeLabelText,
        defaultName: rendererDefaultNodeLabel,
        isBeta: hasNodeTypeBetaBadge2,
        fullLabelText: _0x3e8c21
      });
    }
  }
  _nodeTimerController.renderNode(_0x30bbfe, _0x31f349, {
    selected: _0x2eb2bd
  });
  const __v2_video_meta_el = element_5dfd84.__v2_video_meta_el;
  if (__v2_video_meta_el) {
    if (!_0x308aa5) {
      if (__v2_video_meta_el.dataset.visible !== "0") {
        __v2_video_meta_el.dataset.visible = "0";
      }
    } else {
      const _0x1eea1b = Number(_0x31f349.videoFps);
      const _0x5d29c7 = Number(_0x31f349.videoFrameCount);
      const _0x21922b = Number(_0x31f349.videoWidth);
      const _0x4e4b43 = Number(_0x31f349.videoHeight);
      const isFinite = Number.isFinite(_0x1eea1b) && _0x1eea1b > 0 && Number.isFinite(_0x5d29c7) && _0x5d29c7 > 0;
      const _0x3a67d7 = isFinite ? "1" : "0";
      if (__v2_video_meta_el.dataset.visible !== _0x3a67d7) {
        __v2_video_meta_el.dataset.visible = _0x3a67d7;
      }
      if (!isFinite && typeof _0x3a3c65?.requestVideoMetaForNodeInfo === "function") {
        _0x3a3c65.requestVideoMetaForNodeInfo(_0x31f349);
      }
      if (isFinite) {
        const videoMetaText = formatVideoMetaText({
          fps: _0x1eea1b,
          frames: _0x5d29c7,
          width: _0x21922b,
          height: _0x4e4b43
        });
        if (__v2_video_meta_el.textContent !== videoMetaText) {
          __v2_video_meta_el.textContent = videoMetaText;
        }
      }
    }
  }
  if (_0x3a3c65?.update && _0x5a2344 !== _nodeDataSnapshotMap.get(_0x30bbfe)) {
    if (skipInstanceUpdate) {
      _nodeDataSnapshotMap.set(_0x30bbfe, _0x5a2344);
    } else if (deferInstanceUpdate) {
      _0x51857a = true;
      recordRendererLifecycleSkippedUpdate(lifecycleStats);
    } else {
      _nodeDataSnapshotMap.set(_0x30bbfe, _0x5a2344);
    }
    if (!skipInstanceUpdate && !deferInstanceUpdate) {
      const _0x3626a4 = lifecycleStats ? _nowMs() : 0;
      _0x3a3c65.update(_0x31f349);
      _0xac0b81 = true;
      if (lifecycleStats) {
        const _lastUpdatePerfBreakdown = _0x3a3c65?._lastUpdatePerfBreakdown || null;
        recordRendererLifecycleDuration(lifecycleStats, "update", _0x31f349, _nowMs() - _0x3626a4, "visible", {
          breakdown: _lastUpdatePerfBreakdown
        });
      }
    } else if (skipInstanceUpdate) {
      recordRendererLifecycleSkippedUpdate(lifecycleStats);
    }
  }
  const active = _0x6e3f9 && _0x6e3f9.active && _0x30bbfe === _0x6e3f9.sourceNodeId;
  const isNodeType2 = isNodeType(_0x31f349, "storyboard") && _0x31f349.isEditing;
  if (_0x5af6f0 && _0x5af6f0.srcId || active || isNodeType2) {
    if (_0x30bbfe === _0x5af6f0?.srcId || active || isNodeType2) {
      element_5dfd84.classList.add("conn-src");
      element_5dfd84.classList.remove("conn-invalid");
    } else if (_0x5af6f0?.invalidNodeIds?.includes(_0x30bbfe)) {
      element_5dfd84.classList.add("conn-invalid");
      element_5dfd84.classList.remove("conn-src");
    } else {
      element_5dfd84.classList.remove("conn-invalid", "conn-src");
    }
  } else {
    element_5dfd84.classList.remove("conn-invalid", "conn-src");
  }
  element_5dfd84.classList.toggle("is-source-highlighted", Boolean(active || isNodeType2));
  const active2 = _0x6e3f9 && _0x6e3f9.active && _0x6e3f9.hoverNodeId === _0x30bbfe;
  if (_0x5af6f0 && _0x5af6f0.hoverId === _0x30bbfe || active2) {
    if (!element_5dfd84.classList.contains("conn-hoverTarget")) {
      element_5dfd84.classList.add("conn-hoverTarget");
      const borderRadius = window.getComputedStyle(element_5dfd84).borderRadius;
      let float = parseFloat(borderRadius);
      if (isNaN(float) || float <= 0) {
        float = 16;
      }
      element_5dfd84.style.setProperty("--hover-br", float + 4 + "px");
    }
    let _0x3c1273 = false;
    if (_0x5af6f0 && _0x5af6f0.side === "left") {
      _0x3c1273 = true;
    } else if (active2 && _0x6e3f9 && _0x6e3f9.handleDirection === "left") {
      _0x3c1273 = true;
    }
    if (_0x3c1273) {
      element_5dfd84.classList.add("conn-hover-output");
      element_5dfd84.classList.remove("conn-hover-input");
    } else {
      element_5dfd84.classList.add("conn-hover-input");
      element_5dfd84.classList.remove("conn-hover-output");
    }
  } else if (element_5dfd84.classList.contains("conn-hoverTarget")) {
    element_5dfd84.classList.remove("conn-hoverTarget", "conn-hover-input", "conn-hover-output");
    element_5dfd84.style.removeProperty("--hover-br");
  }
  syncNodeResultClass(element_5dfd84, _0x31f349, isNodeType);
  return {
    deferredUpdate: _0x51857a,
    didUpdate: _0xac0b81
  };
}
function _renderNodesImpl(_0x3ac1be, _0x264a8a, _0x471ff2, _0x12ac37, _0x4ddf76, _0x355ed3, _0x48c533, _0x2182e0, _0x33bb1e, _0x455c59, _0x49191c, _0x1f624a = null, _0xa0db88 = {}) {
  const _0x4c48e4 = _0x48c533;
  const _0x13ba2e = _0x2182e0 || {
    x: 0,
    y: 0,
    zoom: 1
  };
  const _0x5f13f9 = _0x33bb1e || {};
  const _0x15af78 = _0x455c59 || {};
  const _0x56f922 = _0x49191c !== false;
  const _0x34bc94 = _0xa0db88?.deferParking === true;
  const interactionRenderState = getInteractionRenderState();
  const _0xea554e = _0x471ff2 instanceof Set ? _0x471ff2 : new Set(_0x471ff2 || []);
  const selectedNodeRankMap = buildSelectedNodeRankMap(_0x471ff2);
  const rendererDragTargetSet = buildRendererDragTargetSet({
    dragContext: interactionRenderState,
    selectedNodeSet: _0xea554e,
    parentToChildren: _0x15af78
  });
  const _0x2cdbf9 = _rendererRuntimeDiagnosticsEnabled ? _nowMs() : 0;
  const framePlan = _0xa0db88?.framePlan || null;
  const {
    width: width,
    height: height
  } = framePlan?.containerRect || _getCachedContainerSize(_0x3ac1be.parentElement || _0x3ac1be);
  const _0x16c98a = Number.isFinite(framePlan?.nodeCount) ? framePlan.nodeCount : Number.isFinite(_0x1f624a?._nodeCount) ? _0x1f624a._nodeCount : Object.keys(_0x264a8a || {}).length;
  const _0x597cc2 = Number.isFinite(_0x1f624a?._nodesRev) ? _0x1f624a._nodesRev : Number.isFinite(_0x1f624a?._persistRev) ? _0x1f624a._persistRev : _0x16c98a;
  const _0x3e4145 = Number.isFinite(_0x1f624a?._sourceVideoRev) ? _0x1f624a._sourceVideoRev : Number.isFinite(_0x1f624a?._persistRev) ? _0x1f624a._persistRev : null;
  const _0x3807cb = _0xa0db88?.deferInitialRasterPlanning === true;
  const _0x232271 = _getPinnedNodeIds();
  const rendererFramePlan = framePlan || createRendererFramePlan({
    snapshot: _0x1f624a,
    nodes: _0x264a8a,
    viewport: _0x13ba2e,
    containerRect: {
      width: width,
      height: height
    },
    nodeCount: _0x16c98a
  });
  const spatialIndex = rendererFramePlan.getSpatialIndex();
  const rendererVirtualizationSignature = buildRendererVirtualizationSignature({
    snapshotRev: _0x597cc2,
    nodeCount: _0x16c98a,
    viewport: _0x13ba2e,
    selectedNodeIds: _0x471ff2,
    connOverlay: _0x355ed3,
    pickConnectMode: _0x4c48e4,
    dragContext: interactionRenderState,
    pinnedNodeIds: _0x232271,
    containerW: width,
    containerH: height
  });
  let _0x5a3a61 = _lastVirtualCandidateResult;
  const _0x52e818 = rendererVirtualizationSignature === _lastVirtualCandidateSignature && !!_0x5a3a61;
  if (!_0x52e818) {
    _0x5a3a61 = buildVirtualizationCandidateSets({
      nodes: _0x264a8a,
      spatialIndex: spatialIndex,
      viewport: _0x13ba2e,
      containerWidth: width,
      containerHeight: height,
      selectedNodeIds: _0x471ff2,
      connOverlay: _0x355ed3,
      pickConnectMode: _0x4c48e4,
      dragContext: interactionRenderState,
      parentToChildren: _0x15af78,
      pinnedNodeIds: _0x232271,
      mountedNodeIds: _mountedNodeIds
    });
    _lastVirtualCandidateSignature = rendererVirtualizationSignature;
    _lastVirtualCandidateResult = _0x5a3a61;
  }
  _0x5a3a61 = ensureRendererExactVisiblePreviewCandidates({
    virtualizationResult: _0x5a3a61,
    nodes: _0x264a8a,
    spatialIndex: spatialIndex,
    viewport: _0x13ba2e,
    containerWidth: width,
    containerHeight: height,
    nodeCount: _0x16c98a
  });
  const _0x38fe0b = _0x3e4145 === null || _sourceVideoActivationNodesRef !== _0x264a8a || _sourceVideoActivationRev !== _0x3e4145;
  if (!_0x3807cb) {
    syncRendererPendingSourceVideoActivationIds({
      nodes: _0x264a8a,
      sourceKeysByNodeId: _sourceVideoSourceKeySnapshotMap,
      pendingNodeIds: _pendingSourceVideoActivationIds,
      scanNodes: _0x38fe0b,
      isPresented: (_0xaaa86c, _0x39c5fa) => {
        const _0x33f2c3 = _sourceVideoSlotLifecycle.read(_0xaaa86c);
        return _0x33f2c3.surface === "media" && _0x33f2c3.sourceKey === _0x39c5fa;
      }
    });
    if (_0x38fe0b) {
      _sourceVideoActivationRev = _0x3e4145;
      _sourceVideoActivationNodesRef = _0x264a8a;
    }
  }
  const rendererLowZoomRealVideoNodeIds = resolveRendererLowZoomRealVideoNodeIds({
    nodes: _0x264a8a,
    candidateNodeIds: _0x5a3a61.previewCandidateIds,
    selectedNodeIds: _0x471ff2,
    priorityNodeIds: _pendingSourceVideoActivationIds,
    viewport: _0x13ba2e,
    nodeCount: _0x16c98a,
    containerWidth: width,
    containerHeight: height
  });
  _0x5a3a61 = applyRendererLowZoomRealVideoCandidates(_0x5a3a61, rendererLowZoomRealVideoNodeIds);
  const _0x4d1b32 = _0x3807cb ? new Set() : collectFullEligibleVisibleImageNodeIds({
    nodes: _0x264a8a,
    candidateNodeIds: _0x5a3a61.previewCandidateIds,
    viewport: _0x13ba2e,
    isVisible: _0xa2fc25 => isNodeInsideViewportPadding(_0xa2fc25, _0x13ba2e, width, height, 0),
    getPreviousMode: _0x3d147e => String(_wrapperMap.get(_0x3d147e)?.dataset?.mediaLodMode || "").trim(),
    interactionBusy: _0xa0db88?.viewportBusy === true || _0xa0db88?.previewOnly === true || _rendererInteractionGrace.isBusy()
  });
  _0x5a3a61 = applyRendererFullEligibleImageCandidates(_0x5a3a61, _0x4d1b32);
  const scenePlan = rendererFramePlan.buildScenePlan({
    mountCandidateIds: _0x5a3a61.mountCandidateIds,
    previewCandidateIds: _0x5a3a61.previewCandidateIds,
    parkCandidateIds: _0x5a3a61.parkCandidateIds,
    selectedNodeIds: _0xea554e,
    activeNodeIds: rendererDragTargetSet,
    keepAliveNodeIds: _0x5a3a61.keepAliveNodeIds,
    mountedNodeIds: _mountedNodeIds,
    fullEligibleVisibleImageNodeIds: _0x4d1b32,
    includeParkIds: false,
    deferInitialPlanning: _0xa0db88?.deferInitialRasterPlanning === true
  });
  const _0x4c29c7 = rendererVirtualizationSignature + "|scene:" + scenePlan.surfaceSignature;
  const {
    plannedFullEligibleVisibleImageNodeIds: plannedFullEligibleVisibleImageNodeIds
  } = scenePlan;
  _0x5a3a61 = {
    ..._0x5a3a61,
    mountCandidateIds: scenePlan.fullSurfaceIds,
    previewCandidateIds: scenePlan.presentationSurfaceIds,
    parkCandidateIds: scenePlan.fullSurfaceReleaseIds,
    scenePlan: scenePlan
  };
  _notifyVirtualizationProbe({
    signature: rendererVirtualizationSignature,
    cacheHit: _0x52e818,
    snapshotRev: _0x597cc2,
    containerW: width,
    containerH: height,
    spatialIndex: !!spatialIndex,
    nodeCount: _0x16c98a,
    mountCandidateCount: _0x5a3a61.mountCandidateIds?.size || 0,
    previewCandidateCount: _0x5a3a61.previewCandidateIds?.size || 0,
    parkCandidateCount: _0x5a3a61.parkCandidateIds?.size || 0,
    keepAliveCount: _0x5a3a61.keepAliveNodeIds?.size || 0,
    scenePressure: scenePlan.pressure,
    sceneFullSurfaceBudget: scenePlan.fullSurfaceBudget,
    sceneFullSurfaceCount: scenePlan.fullSurfaceIds.size,
    sceneProxySurfaceCount: scenePlan.proxySurfaceIds.size
  });
  if (_rendererRuntimeDiagnosticsEnabled) {
    recordRendererRuntimeDiagnostic({
      kind: "renderer-virtualization",
      mode: _0xa0db88?.mode || "steady",
      cacheHit: _0x52e818,
      nodeCount: _0x16c98a,
      mountCandidateCount: _0x5a3a61.mountCandidateIds?.size || 0,
      previewCandidateCount: _0x5a3a61.previewCandidateIds?.size || 0,
      parkCandidateCount: _0x5a3a61.parkCandidateIds?.size || 0,
      fullEligibleVisibleImageCount: _0x4d1b32.size,
      plannedFullEligibleVisibleImageCount: plannedFullEligibleVisibleImageNodeIds.size,
      scenePressure: scenePlan.pressure,
      sceneFullSurfaceBudget: scenePlan.fullSurfaceBudget,
      sceneFullSurfaceCount: scenePlan.fullSurfaceIds.size,
      sceneProxySurfaceCount: scenePlan.proxySurfaceIds.size,
      fullImageSettleReady: _0xa0db88?.fullImageSettleReady === true,
      durationMs: _nowMs() - _0x2cdbf9,
      viewport: {
        ..._0x13ba2e
      }
    });
  }
  const {
    mountCandidateIds: mountCandidateIds
  } = _0x5a3a61;
  let {
    parkCandidateIds: parkCandidateIds
  } = _0x5a3a61;
  if (_0xa0db88?.viewportPriorityMediaOnly !== true) {
    _rendererMediaRuntimePreparer.prune(mountCandidateIds);
  }
  const previewCandidateIds = _0x5a3a61.previewCandidateIds || mountCandidateIds;
  const _0x2ebdd2 = _0x3807cb ? new Set() : collectFullEligibleVisibleImageNodeIds({
    nodes: _0x264a8a,
    candidateNodeIds: previewCandidateIds,
    viewport: _0x13ba2e,
    isVisible: () => true,
    getPreviousMode: _0x127ae6 => String(_wrapperMap.get(_0x127ae6)?.dataset?.mediaLodMode || "").trim(),
    interactionBusy: _0xa0db88?.viewportBusy === true || _0xa0db88?.previewOnly === true || _rendererInteractionGrace.isBusy()
  });
  const isBusy = _0xa0db88?.viewportBusy === true || _0xa0db88?.deferParking === true || _0xa0db88?.deferHeavyMediaMount === true || _rendererInteractionGrace.isBusy();
  const _0x3c2fd0 = isBusy || _0xa0db88?.previewOnly === true;
  const _0x31c630 = isBusy && resolveRendererLowZoomMountLimit({
    viewport: _0x13ba2e,
    nodeCount: _0x16c98a
  }) <= 0;
  const _0x38c987 = _rasterPreviewCoordinator.sync({
    canvasEl: _0x3ac1be,
    nodes: _0x264a8a,
    scenePlan: scenePlan,
    selectedNodeIds: _0xea554e,
    dragNodeIds: rendererDragTargetSet,
    connOverlay: _0x355ed3,
    pickConnectMode: _0x4c48e4,
    viewport: _0x13ba2e,
    viewportBusy: isBusy,
    containerWidth: width,
    containerHeight: height,
    mediaLoadingBusy: _0x3c2fd0,
    freezeRasterSurface: isBusy,
    lockRasterParticipation: _0xa0db88?.lockRasterParticipation === true,
    deferInitialPlanning: _0xa0db88?.deferInitialRasterPlanning === true,
    releaseFullSurface(_0x16bce6) {
      const element_47e2c1 = _wrapperMap.get(_0x16bce6);
      if (!element_47e2c1?.style || element_47e2c1.classList?.contains?.("is-dragging")) {
        return;
      }
      element_47e2c1.style.display = "none";
      _nodeTimerController.hideNode(_0x16bce6);
    }
  });
  const _0x424476 = _0xa0db88?.suspendNewMediaSrc === true || _0x38c987.freezeActive === true && _0x3c2fd0;
  parkCandidateIds = _0x38c987.releasableFullSurfaceIds;
  const {
    domPreviewCandidateIds: domPreviewCandidateIds,
    domPreviewMediaSourceOwnerIds: domPreviewMediaSourceOwnerIds
  } = _0x38c987;
  const _0x13f210 = [...scenePlan.exactVisibleGenerationBusyIds].filter(_0x162b6a => !scenePlan.fullSurfaceIds.has(_0x162b6a) || !_mountedNodeIds.has(_0x162b6a));
  const set = new Set([...domPreviewMediaSourceOwnerIds, ..._0x13f210]);
  if (isPerfProbeEnabled()) {
    _0x3ac1be.__aicanvasPerfRasterCoordinatorStats = {
      claimedRasterNodeIds: [..._0x38c987.rasterIds],
      domPreviewCandidateNodeIds: [...domPreviewCandidateIds],
      domPreviewMediaSourceOwnerNodeIds: [...domPreviewMediaSourceOwnerIds],
      freezeActive: _0x38c987.freezeActive === true,
      viewportBusyForPreview: isBusy,
      viewportBusyOption: _0xa0db88?.viewportBusy === true,
      deferParkingOption: _0xa0db88?.deferParking === true,
      deferHeavyMediaMountOption: _0xa0db88?.deferHeavyMediaMount === true,
      interactionGraceBusy: _rendererInteractionGrace.isBusy(),
      policy: {
        ...(_0x38c987.policy?.stats || {})
      }
    };
  }
  const _0x69b7fe = _0x4c29c7 + "|raster:" + _0x38c987.signature;
  const _0x410573 = scenePlan.exactVisibleGenerationBusyIds.size > 0 ? new Set([...domPreviewCandidateIds, ...scenePlan.exactVisibleGenerationBusyIds]) : domPreviewCandidateIds;
  cancelStaleLowPriorityPreloadsForHighZoom(_0x31c630);
  if (_0xa0db88?.previewOnly === true) {
    _fastPreviewContinuation.reset();
    const size = scenePlan.exactVisibleIds.size;
    let _0x52626c = 0;
    if (size > RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.maxDirectVisibleNodeCount && size <= RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.maxRasterAssistedVisibleNodeCount) {
      for (const _0x4d600d of scenePlan.exactVisibleIds) {
        if (_0x38c987.rasterIds.has(_0x4d600d)) {
          _0x52626c += 1;
        }
      }
    }
    const shouldPrepareRendererViewportPreviewCoverage2 = shouldPrepareRendererViewportPreviewCoverage({
      viewport: _0x13ba2e,
      nodeCount: _0x16c98a,
      visibleNodeCount: size,
      rasterVisibleNodeCount: _0x52626c
    });
    const _0x261e2f = shouldPrepareRendererViewportPreviewCoverage2 && size > RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.maxDirectVisibleNodeCount;
    _fastPreviewLayer.sync(_0x3ac1be, _0x264a8a, _0x410573, _0xea554e, {
      connOverlay: _0x355ed3,
      pickConnectMode: _0x4c48e4,
      nodeCount: _0x16c98a,
      viewport: _0x13ba2e,
      containerWidth: width,
      containerHeight: height,
      freezeRasterSurface: _0x38c987.freezeActive === true,
      previewOnly: true,
      deferVisibleMediaSrc: _0xa0db88?.deferInitialRasterPlanning === true,
      suppressNewMedia: _0x31c630,
      mediaSourceOwnerIds: domPreviewMediaSourceOwnerIds,
      requiredImmediateMediaSourceOwnerIds: set,
      requiredImmediateCreateLimit: _0x261e2f ? RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.rasterAssistedImmediateCreateLimit : undefined,
      viewportBusy: isBusy,
      dragContext: interactionRenderState,
      dragTargets: rendererDragTargetSet,
      suspendNewMediaSrc: _0x424476,
      fullEligibleVisibleImageNodeIds: _0x4d1b32,
      fullEligiblePreviewImageNodeIds: _0x2ebdd2
    });
    let _0x12ad15 = null;
    let _0x8fb089 = false;
    let _0x202fe0 = 0;
    let _0x262127 = [];
    if (shouldPrepareRendererViewportPreviewCoverage2) {
      const set2 = new Set();
      for (const _0x2a9c7f of scenePlan.presentationSurfaceIds) {
        const _0x1c9039 = _wrapperMap.get(_0x2a9c7f);
        const _0x499c18 = _mountedNodeIds.has(_0x2a9c7f) && _0x1c9039 && _0x1c9039.isConnected !== false && _0x1c9039.style?.display !== "none";
        if (_0x499c18 || _0x38c987.rasterIds.has(_0x2a9c7f) || _fastPreviewLayer.hasNodePreview(_0x2a9c7f)) {
          set2.add(_0x2a9c7f);
        }
      }
      _0x262127 = [...scenePlan.exactVisibleIds].filter(_0x3445d4 => !set2.has(_0x3445d4));
      _0x8fb089 = _0x262127.length === 0;
      _0x202fe0 = set2.size;
      _0x12ad15 = createRendererViewportPreviewCoverage({
        viewport: _0x13ba2e,
        containerWidth: width,
        containerHeight: height,
        padding: scenePlan.padding.preview,
        nodeCount: _0x16c98a,
        snapshot: _0x1f624a,
        spatialIndex: spatialIndex,
        presentedNodeIds: set2,
        ready: _0x8fb089
      });
    }
    if (isPerfProbeEnabled()) {
      _0x3ac1be.__aicanvasPerfViewportPreviewCoverageStats = {
        exactVisibleNodeCount: size,
        rasterVisibleNodeCount: _0x52626c,
        previewCoverageEligible: shouldPrepareRendererViewportPreviewCoverage2,
        previewCoverageReady: _0x8fb089,
        previewCoverageCreated: _0x12ad15 !== null,
        presentedNodeCount: _0x202fe0,
        missingExactVisibleNodeCount: _0x262127.length,
        missingExactVisibleNodeTypes: _0x262127.reduce((_0x3996b2, _0x2f75f0) => {
          const _0x32b57c = String(_0x264a8a?.[_0x2f75f0]?.type || "unknown");
          _0x3996b2[_0x32b57c] = Number(_0x3996b2[_0x32b57c] || 0) + 1;
          return _0x3996b2;
        }, {})
      };
    }
    return {
      hasPendingStructuralOps: false,
      deferredParkCount: 0,
      hasPendingVisibleVideoMounts: false,
      hasPendingFullEligibleVisibleImageMounts: false,
      previewCoverage: _0x12ad15
    };
  }
  const _0x5e62a1 = prioritizeFullEligibleVisibleImageNodes(collectVirtualizedRenderNodes({
    nodes: _0x264a8a,
    virtualizationResult: _0x5a3a61,
    spatialIndex: spatialIndex,
    mountedNodeIds: _mountedNodeIds,
    viewport: _0x13ba2e,
    containerWidth: width,
    containerHeight: height
  }), _0x4d1b32);
  const _0x20036b = Array.from(plannedFullEligibleVisibleImageNodeIds).filter(_0x38ec33 => !_mountedNodeIds.has(_0x38ec33)).length;
  const _0x25a6b6 = isPerfProbeEnabled() ? createRendererNodeLifecycleStats({
    mode: _0xa0db88?.mode || "steady",
    nodeCount: _0x16c98a,
    renderNodeCount: _0x5e62a1.length,
    mountCandidateCount: mountCandidateIds.size,
    parkCandidateCount: parkCandidateIds.size,
    viewportBusy: isBusy
  }) : null;
  const rendererStructuralBudget = createRendererStructuralBudget(getRendererStructuralBudgetOptions({
    viewportBusy: isBusy,
    cacheHit: _0x52e818,
    dragContext: interactionRenderState,
    fullEligibleVisibleImageCount: plannedFullEligibleVisibleImageNodeIds.size,
    fullImageSettleReady: _0xa0db88?.fullImageSettleReady === true,
    nodeCount: _0x16c98a,
    pendingFullEligibleVisibleImageCount: _0x20036b,
    renderMode: _0xa0db88?.mode || "steady",
    viewport: _0x13ba2e
  }));
  const rendererStructuralBudget2 = createRendererStructuralBudget({
    batchSize: RENDERER_FULL_SURFACE_RELEASE_BATCH_SIZE,
    frameBudgetMs: RENDERER_FULL_SURFACE_RELEASE_FRAME_BUDGET_MS
  });
  let _0x49d9fa = false;
  let _0x5e8f45 = 0;
  let _0x555853 = null;
  const heavyMediaUpdateFrameBudget = createHeavyMediaUpdateFrameBudget({
    nodeCount: _0x16c98a,
    now: _nowMs
  });
  let _0x38ab3c = false;
  let _0x1fd293 = false;
  let _0x553cd1 = false;
  let _0x2d22fd = false;
  let _0x30fc17 = false;
  const _0x12de28 = _0x16c98a >= RENDERER_VIRTUALIZATION_CONFIG.veryDenseNodeCount;
  const heavyMediaPreviewOnlyDecider = createHeavyMediaPreviewOnlyDecider({
    viewport: _0x13ba2e,
    nodeCount: _0x16c98a,
    lowZoomRealVideoNodeIds: rendererLowZoomRealVideoNodeIds,
    fullEligibleVisibleImageNodeIds: plannedFullEligibleVisibleImageNodeIds
  });
  const rendererVisibleAudioSurfaceHydrationPass = createRendererVisibleAudioSurfaceHydrationPass({
    viewport: _0x13ba2e,
    nodeCount: _0x16c98a,
    deferredMedia: _rendererDeferredMedia
  });
  for (const _0x443b18 of _0x5e62a1) {
    if (!_0x443b18?.id) {
      continue;
    }
    const id = _0x443b18.id;
    let _0x3d55be = _wrapperMap.get(id);
    let _0x482b30 = _componentMap.get(id);
    let _0x27f2f2 = false;
    const nodeType = normalizeNodeType(_0x443b18.type);
    const isNodeType2 = isNodeType(_0x443b18, "source-video");
    if (isNodeType2) {
      _sourceVideoSlotLifecycle.syncViewportVisibility(id, {
        isSelected: _0xea554e.has(id),
        isPreviewCandidate: previewCandidateIds.has(id),
        isVisible: _isNodeVisible(_0x443b18, _0x13ba2e, width, height)
      });
    }
    const _0x33cbcb = _nodeTypeSnapshotMap.get(id);
    if (_0x3d55be && _0x482b30 && _0x33cbcb && _0x33cbcb !== nodeType) {
      _destroyNode(id);
      _0x3d55be = null;
      _0x482b30 = null;
    }
    const _0x2d4bc5 = _mountedNodeIds.has(id) && !!_0x3d55be?.isConnected;
    const shouldRetainPresentedSurface = _sourceVideoSlotLifecycle.shouldRetainPresentedSurface(id);
    const _0x307bba = shouldRetainPresentedSurface || mountCandidateIds.has(id) || _0x2d4bc5 && !parkCandidateIds.has(id);
    let _0x1d1a88 = false;
    let _0x5410e0 = false;
    if (!_0x307bba) {
      if (_0x3d55be && _0x482b30) {
        const _0x4e433e = _pendingNodeDataMap.get(id);
        if (!_0x4e433e || _0x4e433e.node !== _0x443b18) {
          _pendingNodeDataMap.set(id, {
            node: _0x443b18,
            signature: null
          });
        }
      }
      if (_0x2d4bc5 && parkCandidateIds.has(id)) {
        if (_0x34bc94) {
          _0x5e8f45 += 1;
          continue;
        }
        if (rendererStructuralBudget2.hasBudget()) {
          const _0x5f272a = _0x25a6b6 ? _nowMs() : 0;
          _parkNode(id);
          if (_0x25a6b6) {
            recordRendererLifecycleDuration(_0x25a6b6, "park", _0x443b18, _nowMs() - _0x5f272a, "park");
          }
          rendererStructuralBudget2.consume();
        } else {
          _0x49d9fa = true;
        }
      }
      continue;
    }
    const _0x4ba91d = _0xea554e.has(id);
    const _0x59ecde = !_0x4ba91d && _0x12ac37?.has?.(id);
    const isNodeType3 = isNodeType(_0x443b18, ["source-video", "ai-video", "video"]);
    const _0x30066d = isNodeType3 && _isNodeVisible(_0x443b18, _0x13ba2e, width, height);
    if (isNodeType3) {
      const _0xe11d8a = rendererLowZoomRealVideoNodeIds.has(id) || resolveRendererLowZoomMountLimit({
        viewport: _0x13ba2e,
        nodeCount: _0x16c98a
      }) <= 0;
      _videoMediaResidency.sync(id, {
        withinResidency: _0xe11d8a && isNodeInsideViewportPadding(_0x443b18, _0x13ba2e, width, height, RENDERER_VIDEO_MEDIA_RESIDENCY_PADDING),
        leaseKey: _resolveVideoMediaLeaseKey(id, _0x443b18)
      });
    }
    const _0x54275a = _0x30066d && !!resolveCanvasVideoDisplayUrl(_0x443b18);
    if (_0xa0db88?.viewportPriorityMediaOnly === true && !_0x54275a) {
      continue;
    }
    const _0x2dd5b9 = rendererLowZoomRealVideoNodeIds.has(id);
    const shouldHydrateVideoMediaImmediately2 = shouldHydrateVideoMediaImmediately({
      node: _0x443b18,
      nodeId: id,
      isSelected: _0x4ba91d,
      isSelectionRelated: _0x59ecde,
      dragTargets: rendererDragTargetSet,
      connOverlay: _0x355ed3,
      pickMode: _0x4c48e4
    });
    const shouldForceDeferRelatedVideoDetails2 = shouldForceDeferRelatedVideoDetails({
      node: _0x443b18,
      nodeId: id,
      isSelected: _0x4ba91d,
      isSelectionRelated: _0x59ecde,
      dragTargets: rendererDragTargetSet,
      viewport: _0x13ba2e,
      mountCandidateCount: mountCandidateIds.size,
      nodeCount: _0x16c98a,
      options: _0xa0db88
    });
    const isViewportPriorityImageNode2 = isViewportPriorityImageNode({
      node: _0x443b18,
      nodeId: id,
      mountCandidateIds: mountCandidateIds,
      viewport: _0x13ba2e,
      containerW: width,
      containerH: height,
      isSelected: _0x4ba91d,
      isSelectionRelated: _0x59ecde
    });
    const _0x227ec9 = plannedFullEligibleVisibleImageNodeIds.has(id);
    if (!_0x482b30 || !_0x3d55be) {
      if (heavyMediaPreviewOnlyDecider({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        isVisibleVideoMediaNode: _0x30066d,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4,
        viewport: _0x13ba2e,
        nodeCount: _0x16c98a
      })) {
        continue;
      }
      if (!_0x227ec9 && shouldDeferHeavyMediaMount({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4,
        options: _0xa0db88
      })) {
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        continue;
      }
      if (!_0x227ec9 && heavyMediaUpdateFrameBudget.shouldDefer({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4
      })) {
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        if (_0x227ec9) {
          _0x1fd293 = true;
        }
        continue;
      }
      if (_0x12de28 && isNodeType3 && _0x553cd1 && !shouldHydrateVideoMediaImmediately2) {
        _0x49d9fa = true;
        _0x30fc17 = true;
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        continue;
      }
      const hasBudget = rendererStructuralBudget.hasBudget();
      if (!hasBudget && !shouldHydrateVideoMediaImmediately2) {
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        if (_0x227ec9) {
          _0x1fd293 = true;
        }
        continue;
      }
      const shouldDeferNodeDetails = _nodeDetailHydration.shouldDeferNodeDetails({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4,
        relatedNodeIds: _0x12ac37,
        viewport: _0x13ba2e,
        mountCandidateCount: mountCandidateIds.size,
        nodeCount: _0x16c98a,
        forceDeferActiveNodeDetails: shouldForceDeferActiveNodeDetails({
          nodeId: id,
          dragContext: interactionRenderState,
          dragTargets: rendererDragTargetSet
        }) || _0xa0db88?.viewportPriorityMediaOnly === true && isNodeType2 && !shouldHydrateVideoMediaImmediately2 || shouldForceDeferRelatedVideoDetails2
      });
      const _0x2e7af5 = false;
      const shouldDeferInitialVideoMediaOnMount2 = shouldDeferInitialVideoMediaOnMount({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        nodeCount: _0x16c98a,
        mountCandidateCount: mountCandidateIds.size
      });
      _0x27f2f2 = (shouldDeferNodeDetails || shouldDeferInitialVideoMediaOnMount2) && !_0x2e7af5;
      _0x5410e0 = _0x27f2f2 && (!shouldDeferNodeDetails || _0x30066d) && (!isNodeType3 || !resolveCanvasVideoPosterUrl(_0x443b18));
      const _0x24dd6e = {
        deferDetailsOnMount: shouldDeferNodeDetails,
        deferMediaOnMount: _0x27f2f2,
        eagerVideoPreviewOnMount: _0x2e7af5
      };
      const _0x5e9d43 = [shouldDeferNodeDetails ? "details-deferred" : "details-ready", _0x27f2f2 ? "media-deferred" : "media-ready", _0x2e7af5 ? "video-eager" : "video-lazy"].join("|");
      const hasPrepared = _rendererMediaRuntimePreparer.hasPrepared(id, _0x443b18, _0x5e9d43);
      const isRendererMediaRuntimeInteractionPriority2 = isRendererMediaRuntimeInteractionPriority({
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4
      });
      const shouldPrebuildRendererMediaRuntime2 = shouldPrebuildRendererMediaRuntime({
        node: _0x443b18,
        nodeCount: _0x16c98a,
        veryDenseNodeCount: RENDERER_VIRTUALIZATION_CONFIG.veryDenseNodeCount,
        hasExactVisiblePreview: domPreviewCandidateIds.has(id) && domPreviewMediaSourceOwnerIds.has(id),
        interactionBusy: isBusy,
        interactionPriority: isRendererMediaRuntimeInteractionPriority2,
        deferMediaOnMount: _0x27f2f2,
        eagerVideoPreviewOnMount: _0x2e7af5,
        viewportPriorityMediaOnly: _0xa0db88?.viewportPriorityMediaOnly === true,
        idlePreparationSupported: typeof requestIdleCallback === "function"
      });
      if (!hasPrepared && shouldPrebuildRendererMediaRuntime2) {
        _rendererMediaRuntimePreparer.enqueue({
          nodeId: id,
          version: _0x443b18,
          variant: _0x5e9d43,
          isValid: () => _currentSnapshot?.nodes?.[id] === _0x443b18 && !_componentMap.has(id),
          prepare: () => prepareRendererNodeRuntime({
            node: _0x443b18,
            selectedNodeSet: _0xea554e,
            selectedNodeRankMap: selectedNodeRankMap,
            dragContext: interactionRenderState,
            dragTargets: rendererDragTargetSet,
            options: {
              ..._0x24dd6e,
              prebuildOffscreen: true
            }
          }),
          dispose: disposePreparedRendererNodeRuntime
        });
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        if (_0x227ec9) {
          _0x1fd293 = true;
        }
        continue;
      }
      if (!hasPrepared && !shouldPrebuildRendererMediaRuntime2) {
        _rendererMediaRuntimePreparer.forget(id);
      }
      if (_0x30066d && !shouldHydrateVideoMediaImmediately2 && !_videoHydrationBackpressure.tryAcquire()) {
        _0x49d9fa = _0x30fc17 = _0x38ab3c = true;
        continue;
      }
      const _0x579422 = _0x25a6b6 ? _nowMs() : 0;
      const _0x2561f7 = hasPrepared ? _rendererMediaRuntimePreparer.take(id, _0x443b18, _0x5e9d43) : null;
      ({
        wrapperEl: _0x3d55be,
        instance: _0x482b30
      } = _0x2561f7 ? _registerNodeRuntime(_0x2561f7) : _createNodeRuntime(_0x443b18, _0xea554e, selectedNodeRankMap, interactionRenderState, rendererDragTargetSet, _0x24dd6e));
      if (_0x25a6b6) {
        recordRendererLifecycleDuration(_0x25a6b6, "create", _0x443b18, _nowMs() - _0x579422, _0x2561f7 ? "commit-prepared-runtime" : _0x27f2f2 ? "create-deferred-media" : "create");
      }
      if (!_0x555853) {
        _0x555853 = document.createDocumentFragment();
      }
      _mountNode(id, _0x555853);
      _0x1d1a88 = true;
      heavyMediaUpdateFrameBudget.consume(_0x443b18);
      if (shouldHydrateVideoMediaImmediately2) {
        _videoHydrationBackpressure.markPriorityWork();
      }
      if (isNodeType3) {
        _0x553cd1 = true;
      }
      if (hasBudget) {
        rendererStructuralBudget.consume();
      }
    } else if (!_0x2d4bc5) {
      if (!_0x227ec9 && heavyMediaUpdateFrameBudget.shouldDefer({
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4
      })) {
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        if (_0x227ec9) {
          _0x1fd293 = true;
        }
        continue;
      }
      if (_0x12de28 && isNodeType3 && _0x553cd1 && !shouldHydrateVideoMediaImmediately2) {
        _0x49d9fa = true;
        _0x30fc17 = true;
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        continue;
      }
      const hasBudget = rendererStructuralBudget.hasBudget();
      if (!hasBudget && !shouldHydrateVideoMediaImmediately2) {
        _0x49d9fa = true;
        if (isNodeType3) {
          _0x30fc17 = true;
        }
        if (_0x30066d) {
          _0x38ab3c = true;
        }
        if (_0x227ec9) {
          _0x1fd293 = true;
        }
        continue;
      }
      if (_0x30066d && !shouldHydrateVideoMediaImmediately2 && !_videoHydrationBackpressure.tryAcquire()) {
        _0x49d9fa = _0x30fc17 = _0x38ab3c = true;
        continue;
      }
      if (!_0x555853) {
        _0x555853 = document.createDocumentFragment();
      }
      const _0x5bccba = _0x25a6b6 ? _nowMs() : 0;
      _mountNode(id, _0x555853);
      if (_0x25a6b6) {
        recordRendererLifecycleDuration(_0x25a6b6, "remount", _0x443b18, _nowMs() - _0x5bccba, "remount");
      }
      _0x1d1a88 = true;
      heavyMediaUpdateFrameBudget.consume(_0x443b18);
      if (shouldHydrateVideoMediaImmediately2) {
        _videoHydrationBackpressure.markPriorityWork();
      }
      if (isNodeType3) {
        _0x553cd1 = true;
      }
      if (hasBudget) {
        rendererStructuralBudget.consume();
      }
    } else if (isViewportPriorityImageNode2 && _0x3d55be?.dataset?.detailStage === "deferred") {
      _nodeDetailHydration.hydrateNodeDetails(id, _0x3d55be);
      _rendererDeferredMedia.hydrateNow(id);
    }
    const shouldQueueNodeDetailHydration2 = shouldQueueNodeDetailHydration({
      wrapperEl: _0x3d55be,
      nodeId: id,
      isSelected: _0x4ba91d,
      isSelectionRelated: _0x59ecde,
      dragTargets: rendererDragTargetSet,
      connOverlay: _0x355ed3,
      pickMode: _0x4c48e4,
      viewportBusyForPreview: isBusy,
      mountCandidateCount: mountCandidateIds.size,
      nodeCount: _0x16c98a,
      options: _0xa0db88
    });
    const isNodeType4 = _0x16c98a >= 120 && isNodeType(_0x443b18, ["ai-video", "ai-audio"]) && !_0x4ba91d && (!_0x59ecde || shouldForceDeferRelatedVideoDetails2) && !rendererDragTargetSet?.has?.(id) && _0x355ed3?.srcId !== id && _0x355ed3?.hoverId !== id && _0x4c48e4?.sourceNodeId !== id && _0x4c48e4?.hoverNodeId !== id && _0x443b18?.isVideosExpanded !== true && _0x443b18?.isImagesExpanded !== true;
    if (_0x1d1a88 || _0x3d55be?.dataset?.detailStage === "deferred") {
      _nodeDetailHydration.syncNodeDetailMountStage({
        wrapperEl: _0x3d55be,
        node: _0x443b18,
        nodeId: id,
        isSelected: _0x4ba91d,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4,
        relatedNodeIds: _0x12ac37,
        viewport: _0x13ba2e,
        mountCandidateCount: mountCandidateIds.size,
        nodeCount: _0x16c98a,
        autoHydrate: !isNodeType4 && isNodeType(_0x443b18, ["source-video", "ai-video", "video", "source-audio", "ai-audio", "audio"]),
        deferHydrate: shouldQueueNodeDetailHydration2,
        forceDeferActiveNodeDetails: shouldForceDeferActiveNodeDetails({
          nodeId: id,
          dragContext: interactionRenderState,
          dragTargets: rendererDragTargetSet
        }) || _0xa0db88?.viewportPriorityMediaOnly === true && isNodeType2 && !shouldHydrateVideoMediaImmediately2 || shouldForceDeferRelatedVideoDetails2
      });
      if (_0x1d1a88 && isNodeType(_0x443b18, ["source-video", "ai-video", "video", "source-audio", "ai-audio", "audio"]) && !isNodeType4 && shouldQueueNodeDetailHydration({
        wrapperEl: _0x3d55be,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4,
        viewportBusyForPreview: isBusy,
        mountCandidateCount: mountCandidateIds.size,
        nodeCount: _0x16c98a,
        options: _0xa0db88
      })) {
        _nodeDetailHydration.enqueueNodeDetailHydration(id);
      }
    }
    const _0x41c4fc = _pendingNodeDataMap.get(id);
    const node = _0x41c4fc?.node || _0x443b18;
    const _0x1fef1d = _getIncomingEdgeSignature(id, _0x5f13f9, _0x264a8a);
    const _0x3fec83 = syncNodeMediaLodMode(_0x3d55be, node, _0x13ba2e, {
      interactionBusy: isBusy
    });
    const rendererNodeSignature = buildRendererNodeSignature({
      node: node,
      inEdgeSig: _0x1fef1d,
      pickMode: _0x4c48e4,
      isSelected: _0x4ba91d,
      isSelectionRelated: _0x59ecde,
      showVideoMeta: _0x56f922,
      viewport: _0x13ba2e,
      mediaLodMode: _0x3fec83
    });
    const shouldSkipInitialMediaNodeUpdate2 = shouldSkipInitialMediaNodeUpdate(node, _0x1d1a88);
    const _0x3a2ac3 = isNodeType3 && _isNodeVisible(node, _0x13ba2e, width, height) && (_0x2dd5b9 || shouldHydrateVideoMediaImmediately2 || resolveRendererLowZoomMountLimit({
      viewport: _0x13ba2e,
      nodeCount: _0x16c98a
    }) <= 0) && _0x482b30?.prepareRendererVisibleVideoPreview?.() === true;
    const _0x8ff071 = _syncMountedNodePresentation({
      wrapperEl: _0x3d55be,
      node: node,
      nodeId: id,
      selectedNodeSet: _0xea554e,
      selectedNodeRankMap: selectedNodeRankMap,
      connOverlay: _0x355ed3,
      pickMode: _0x4c48e4,
      viewport: _0x13ba2e,
      containerW: width,
      containerH: height,
      dragContext: interactionRenderState,
      dragTargets: rendererDragTargetSet,
      showVideoMeta: _0x56f922,
      relatedNodeIds: _0x12ac37,
      relatedHighlightColor: _0x4ddf76,
      inEdgeSig: _0x1fef1d,
      signature: rendererNodeSignature,
      mediaLodMode: _0x3fec83,
      skipInstanceUpdate: shouldSkipInitialMediaNodeUpdate2,
      deferInstanceUpdate: shouldDeferHeavyMediaUpdate({
        node: node,
        nodeId: id,
        viewportBusyForPreview: isBusy,
        nodeCount: _0x16c98a,
        skipInstanceUpdate: shouldSkipInitialMediaNodeUpdate2
      }) || !_0x1d1a88 && heavyMediaUpdateFrameBudget.shouldDefer({
        node: node,
        nodeId: id,
        isSelected: _0x4ba91d,
        isSelectionRelated: _0x59ecde,
        dragTargets: rendererDragTargetSet,
        connOverlay: _0x355ed3,
        pickMode: _0x4c48e4
      }),
      mountedThisFrame: _0x1d1a88,
      lifecycleStats: _0x25a6b6,
      allowActiveDetailHydration: !shouldQueueNodeDetailHydration2 && !isNodeType4
    });
    if (_0x8ff071?.deferredUpdate) {
      _0x49d9fa = true;
      if (isNodeType3) {
        _0x30fc17 = true;
      }
      if (_0x30066d) {
        _0x38ab3c = true;
      }
    }
    if (_0x8ff071?.didUpdate) {
      heavyMediaUpdateFrameBudget.consume(node);
      if (isNodeType3) {
        _0x2d22fd = true;
      }
    }
    if (_0x5410e0 || _0x3a2ac3) {
      _fastPreviewLayer.retainNode(id);
      if (_0x3a2ac3) {
        if (_0x1d1a88) {
          _rendererDeferredMedia.hydrateNow(id);
        } else {
          _rendererDeferredMedia.enqueue(id, {
            urgent: true
          });
        }
      } else {
        _rendererDeferredMedia.enqueue(id);
      }
    }
    const _0x3ab8ba = _isNodeVisible(node, _0x13ba2e, width, height);
    rendererVisibleAudioSurfaceHydrationPass({
      node: node,
      nodeId: id,
      isVisible: _0x3ab8ba,
      isSelected: _0x4ba91d,
      component: _0x482b30
    });
    if (_0x41c4fc) {
      _pendingNodeDataMap.delete(id);
    }
  }
  const _0x105d55 = _0x555853?.childNodes?.length || 0;
  const _0x1a470f = _0x25a6b6 && _0x105d55 > 0 ? _nowMs() : 0;
  _flushMountBatch(_0x3ac1be, _0x555853);
  if (_0x25a6b6 && _0x105d55 > 0) {
    const _0x419a93 = _nowMs() - _0x1a470f;
    _0x25a6b6.mountBatchCount += _0x105d55;
    _0x25a6b6.mountBatchFlushMs += _0x419a93;
    _0x25a6b6.mountBatchFlushMaxMs = Math.max(_0x25a6b6.mountBatchFlushMaxMs, _0x419a93);
  }
  syncRendererFastPreviewAfterNodeRender({
    continuation: _fastPreviewContinuation,
    layer: _fastPreviewLayer,
    canvasEl: _0x3ac1be,
    nodes: _0x264a8a,
    previewCandidateIds: _0x410573,
    selectedNodeSet: _0xea554e,
    candidateSignature: _0x69b7fe,
    hasPendingStructuralOps: _0x49d9fa,
    connOverlay: _0x355ed3,
    pickConnectMode: _0x4c48e4,
    nodeCount: _0x16c98a,
    viewport: _0x13ba2e,
    containerWidth: width,
    containerHeight: height,
    freezeRasterSurface: _0x38c987.freezeActive === true,
    deferVisibleMediaSrc: _0xa0db88?.deferInitialRasterPlanning === true,
    suppressNewMedia: _0x31c630,
    mediaSourceOwnerIds: domPreviewMediaSourceOwnerIds,
    requiredImmediateMediaSourceOwnerIds: set,
    viewportBusy: isBusy,
    dragContext: interactionRenderState,
    dragTargets: rendererDragTargetSet,
    suspendNewMediaSrc: _0x424476,
    fullEligibleVisibleImageNodeIds: _0x4d1b32,
    fullEligiblePreviewImageNodeIds: _0x2ebdd2,
    ..._fastPreviewLifecycle.getContinuationOptions(),
    mountedHeavyMediaThisFrame: _0x553cd1,
    updatedHeavyMediaThisFrame: _0x2d22fd,
    hasPendingStructuralVideoMounts: _0x30fc17
  });
  if (_0x25a6b6) {
    recordRendererNodeLifecycleSample(_0x25a6b6);
  }
  return {
    hasPendingStructuralOps: _0x49d9fa,
    deferredParkCount: _0x5e8f45,
    hasPendingVisibleVideoMounts: _0x38ab3c,
    hasPendingFullEligibleVisibleImageMounts: _0x1fd293
  };
}
function _renderNodes(..._0x3ba7a3) {
  if (!_rendererRuntimeDiagnosticsEnabled) {
    return _renderNodesImpl(..._0x3ba7a3);
  }
  const _0x1f9b02 = _nowMs();
  const _0x147e7f = _0x3ba7a3[12] || {};
  const _0x35b5fb = _0x3ba7a3[1] || {};
  const _0x2a576a = _0x3ba7a3[11] || null;
  const _0xc6718a = Number.isFinite(_0x147e7f?.framePlan?.nodeCount) ? _0x147e7f.framePlan.nodeCount : Number.isFinite(_0x2a576a?._nodeCount) ? _0x2a576a._nodeCount : Object.keys(_0x35b5fb).length;
  _rendererRuntimeDiagnosticRenderState = {
    previewOnly: _0x147e7f?.previewOnly === true,
    viewportBusy: _0x147e7f?.viewportBusy === true || _0x147e7f?.deferParking === true || _0x147e7f?.deferHeavyMediaMount === true || _rendererInteractionGrace.isBusy()
  };
  try {
    return _renderNodesImpl(..._0x3ba7a3);
  } finally {
    recordRendererRuntimeDiagnostic({
      kind: "render-nodes",
      mode: _0x147e7f?.mode || "steady",
      previewOnly: _0x147e7f?.previewOnly === true,
      nodeCount: _0xc6718a,
      durationMs: _nowMs() - _0x1f9b02
    });
  }
}
function _cleanupNodes(element_6754db, _0xd1eefc) {
  let _0xeb18d4 = false;
  const set = new Set(Object.keys(_0xd1eefc || {}));
  const set2 = new Set([..._componentMap.keys(), ..._wrapperMap.keys(), ..._parkedWrapperMap.keys(), ..._mountedNodeIds, ..._parkedNodeIds]);
  for (const _0x322b81 of set2) {
    if (!set.has(_0x322b81)) {
      _destroyNode(_0x322b81);
      _0xeb18d4 = true;
    }
  }
  element_6754db.querySelectorAll(".v2-node").forEach(_0x39a49c => {
    const id = _0x39a49c.id || _0x39a49c.dataset.nodeId;
    if (id && !set.has(id)) {
      _0x39a49c.remove();
      _0xeb18d4 = true;
    }
  });
  if (_0xeb18d4) {
    const elementById = document.getElementById("v2-side-plus-holder");
    if (elementById && elementById.children.length > 0) {
      elementById.replaceChildren();
    }
  }
}
function _createSvgLayer() {
  const element = document.createElement("div");
  element.id = "v2-edges-wrapper";
  element.style.position = "absolute";
  element.style.top = "0";
  element.style.left = "0";
  element.style.width = "100%";
  element.style.height = "100%";
  element.style.pointerEvents = "none";
  element.style.zIndex = "5";
  const elementNS = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  elementNS.id = "v2-edges";
  elementNS.style.overflow = "visible";
  elementNS.style.pointerEvents = "none";
  element.appendChild(elementNS);
  return element;
}
function _renderEdgesByIds(_0x96cdaa, _0x1bae14, _0x3e8f4e, _0x4f93f7, _0x574b8f, _0x50204c, _0x51532c = null, _0x363c43 = null, _0xddb06e = {}) {
  const _0x288236 = _edgeLayer.renderPartial({
    svgEl: _0x96cdaa,
    edgeIds: _0x1bae14,
    edges: _0x3e8f4e,
    nodes: _0x4f93f7,
    viewport: _0x574b8f,
    containerEl: _0x50204c,
    dragOffsetCtx: _0x51532c,
    relatedEdgeIds: _0x363c43,
    options: _0xddb06e
  });
  if (_0x288236.mutated) {
    _invalidateFullEdgeRenderSignature();
  }
}
function _renderEdges(_0x2f3842, _0x3acae9, _0x5b270a, _0x32fc35, _0x14daab, _0xbf4010 = null, _0x339db7 = null, _0x1e24b3 = null, _0x5d45d1 = "steady", _0x387070 = {}) {
  _edgeLayer.renderFull({
    svgEl: _0x2f3842,
    edges: _0x3acae9,
    nodes: _0x5b270a,
    viewport: _0x32fc35,
    containerEl: _0x14daab,
    dragOffsetCtx: _0xbf4010,
    relatedEdgeIds: _0x339db7,
    edgeEntries: _0x1e24b3,
    reason: _0x5d45d1,
    options: {
      ..._0x387070,
      clearedDom: _edgeDomClearedSinceLastFull === true
    }
  });
  if (_0x387070?.renderSignature) {
    _lastFullEdgeRenderSignature = _0x387070.renderSignature;
  }
  _edgeDomClearedSinceLastFull = false;
}
function _clearRenderedEdges(_0x101e1b) {
  const _0x262eb1 = _edgeLayer.clearRenderedEdges(_0x101e1b);
  if (_0x262eb1 > 0) {
    _invalidateFullEdgeRenderSignature({
      clearedDom: true
    });
  }
}
function _clearRenderedEdgesFromDocument() {
  if (typeof document === "undefined") {
    _edgeLayer.reset();
    return;
  }
  const _0x5ea98b = document.getElementById?.("v2-edges");
  _clearRenderedEdges(_0x5ea98b);
  document.getElementById?.("v2-draft-edge")?.remove?.();
  document.querySelectorAll?.(".v2-edge-thumbnail").forEach(_0x4b16e4 => _0x4b16e4.remove());
  document.querySelectorAll?.("[id^=\"v2-thumb-\"]").forEach(_0x22f8de => _0x22f8de.remove());
}
function _cleanupEdges(_0x24948d, _0x35f621) {
  const _0x499175 = _edgeLayer.cleanupEdges(_0x24948d, _0x35f621);
  document.querySelectorAll(".v2-edge-thumbnail").forEach(_0x5e4aa3 => _0x5e4aa3.remove());
  document.querySelectorAll("[id^=\"v2-thumb-\"]").forEach(_0x3a69d2 => _0x3a69d2.remove());
  if (_0x499175 > 0) {
    _invalidateFullEdgeRenderSignature({
      clearedDom: true
    });
  }
}
function _createPickerEl() {
  const element = document.createElement("div");
  element.id = "v2-picker";
  element.dataset.uiStop = "1";
  Object.assign(element.style, {
    position: "fixed",
    display: "none",
    flexDirection: "column",
    gap: "4px",
    background: "var(--preset-menu-bg)",
    border: "1px solid var(--preset-menu-border)",
    borderRadius: "var(--radius-18)",
    padding: "8px",
    minWidth: "160px",
    boxShadow: "var(--preset-menu-shadow)",
    backdropFilter: "blur(var(--preset-menu-blur))",
    zIndex: "1000",
    fontFamily: "inherit"
  });
  return element;
}
function _renderPicker(element_237afc, _0x43891a, _0x508ecd) {
  if (!_0x43891a.visible) {
    element_237afc.style.display = "none";
    element_237afc.replaceChildren();
    return;
  }
  element_237afc.style.display = "flex";
  element_237afc.style.left = _0x43891a.screenX + "px";
  element_237afc.style.top = _0x43891a.screenY + "px";
  if (element_237afc.children.length > 0) {
    return;
  }
  const element = document.createElement("div");
  element.textContent = t("coreUi.renderer.picker.addNode");
  Object.assign(element.style, {
    fontSize: "11px",
    color: "var(--text-muted)",
    padding: "2px 4px 6px",
    borderBottom: "1px solid var(--white-08)",
    marginBottom: "4px",
    userSelect: "none"
  });
  element_237afc.appendChild(element);
  const rendererPickerNodeTypes = getRendererPickerNodeTypes();
  for (const {
    type: type,
    label: label,
    defaultLabel: defaultLabel,
    width: width,
    height: height
  } of rendererPickerNodeTypes) {
    const element2 = document.createElement("button");
    element2.textContent = label;
    element2.dataset.nodeType = type;
    element2.dataset.defaultLabel = defaultLabel;
    element2.dataset.width = String(width);
    element2.dataset.height = String(height);
    Object.assign(element2.style, {
      background: "var(--blue-10)",
      border: "1px solid var(--blue-25)",
      borderRadius: "6px",
      color: "var(--blue)",
      fontSize: "13px",
      padding: "7px 12px",
      cursor: "pointer",
      textAlign: "left",
      transition: "background 0.15s"
    });
    element_237afc.appendChild(element2);
  }
}
function _createSelectionRectEl() {
  const element = document.createElement("div");
  element.id = "v2-selection-rect";
  Object.assign(element.style, {
    position: "absolute",
    border: "1px dashed var(--white-50)",
    backgroundColor: "var(--white-02)",
    pointerEvents: "none",
    display: "none",
    zIndex: "1000"
  });
  return element;
}
function _renderSelectionRect(_0xd44924, _0x3b81b2) {
  if (!_0x3b81b2 || !_0x3b81b2.active) {
    _0xd44924.style.display = "none";
    return;
  }
  _0xd44924.style.display = "block";
  const _0xbd5b0d = Math.min(_0x3b81b2.x1, _0x3b81b2.x2);
  const _0x18d11f = Math.min(_0x3b81b2.y1, _0x3b81b2.y2);
  const _0x7cae60 = Math.abs(_0x3b81b2.x2 - _0x3b81b2.x1);
  const _0x532975 = Math.abs(_0x3b81b2.y2 - _0x3b81b2.y1);
  _0xd44924.style.left = _0xbd5b0d + "px";
  _0xd44924.style.top = _0x18d11f + "px";
  _0xd44924.style.width = _0x7cae60 + "px";
  _0xd44924.style.height = _0x532975 + "px";
}
