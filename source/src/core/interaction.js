import AppStoreDefault, { graphStore as graphStore2, uiStore as uiStore2, workspaceStore as workspaceStore2 } from "./stores/appStore.js";
import { isNodeType } from "../modules/registry.js";
import { getShortcuts } from "../modules/shortcuts.js";
import { screenToWorld, isPointInRect, isRectIntersect, checkLineIntersection, checkBBoxIntersection, hitTestNode, findAvailablePosition, generateId, getViewportScreenCenter, getViewportScreenBounds } from "./math.js";
import { commit } from "../modules/history.js";
import { setClipboard, getClipboard, getClipboardGraph } from "../modules/clipboard.js";
import { captureEditableSelection, getEditableTextTarget, isEditableTextTargetInGroupedNode, showTextInputContextMenu, TEXT_CONTEXT_MENU_TARGET_SELECTOR } from "../modules/textInputContextMenu.js";
import { rafSampleLatest } from "../utils/dom.js";
import { createDragController } from "../modules/interaction/DragController.js";
import { createEdgeCuttingController } from "../modules/interaction/edgeCuttingController.js";
import { beginDragFpsSession, beginPanFpsSession, endDragFpsSession, endPanFpsSession, recordCanvasPanSample } from "../modules/perf/perfProbe.js";
import { createEdgeController, initConnectionHandles as initConnectionHandles2, initPickConnect as initPickConnect2, isValidConnection as isValidConnection2, addEdgeWithPolicies, setDragContextGetter } from "../modules/interaction/EdgeController.js";
import { createSelectionController } from "../modules/interaction/SelectionController.js";
import { createZoomController } from "../modules/interaction/ZoomController.js";
import { createWheelPanController } from "../modules/interaction/WheelPanController.js";
import { resolveAutoPanVelocity } from "../modules/interaction/viewportAutoPan.js";
import { createViewportPreviewCoordinator } from "../modules/interaction/viewportPreviewCoordinator.js";
import { createInteractionCommandAdapter } from "../modules/interaction/interactionCommandAdapter.js";
import { createCanvasContextMenuController } from "../modules/interaction/canvasContextMenuController.js";
import { removeContextMenus } from "../modules/interaction/contextMenuPresenter.js";
import { NODE_CREATION_UPLOAD_ITEM, PICKER_NODE_CREATION_SECTION_IDS, getNodeCreationMenuSections } from "../modules/nodeCreationMenuCatalog.js";
import { createNodeCreationMenuIcon } from "../modules/nodeCreationMenuIcons.js";
import { beginViewportPanPreview, cancelViewportPanPreview, flushViewportPanPreview, getViewportPanPreview, isViewportPanPreviewActive, updateViewportPanPreview } from "./viewportPanPreview.js";
import { syncRendererViewportMediaPreloadPause } from "./rendererViewportMediaPreloadPause.js";
import { PANORAMA_SCENE_DEFAULT_SIZE } from "../modules/panoramaSceneNode/sceneNode.js";
import { STORYBOARD_SCRIPT_DEFAULT_SIZE } from "./storyboardScriptFactory.js";
import { getAIGenerationDefaultSizeByType, getAIGenerationNodeSize, getNodeDefaultSize, handleFileDrop } from "../services/fileService.js";
import { buildAppCanvasNodeData } from "../modules/app/canvasNodeDataFactory.js";
import { openAppCanvasFilePicker } from "../modules/app/appCanvasDropImport.js";
import { t } from "../i18n/index.js";
const graphStore = AppStoreDefault?.graphStore || graphStore2 || AppStoreDefault;
const uiStore = AppStoreDefault?.uiStore || uiStore2 || AppStoreDefault;
const workspaceStore = AppStoreDefault?.workspaceStore || workspaceStore2 || AppStoreDefault;
const interactionCommandAdapter = createInteractionCommandAdapter({
  store: AppStoreDefault,
  graphStore: graphStore,
  uiStore: uiStore,
  commit: commit,
  buildNodeData: buildAppCanvasNodeData,
  getNodeDefaultSize: getNodeDefaultSize,
  getAIGenerationDefaultSizeByType: getAIGenerationDefaultSizeByType,
  getAIGenerationNodeSize: getAIGenerationNodeSize,
  connectNodes: addEdgeWithPolicies,
  clipboard: {
    getClipboard: getClipboard,
    getClipboardGraph: getClipboardGraph,
    setClipboard: setClipboard
  },
  focusNodes: _0x4faaf2 => window.v2FocusOnNodes?.(_0x4faaf2),
  translate: t,
  showToast: (..._0x18ec7c) => window.showToast?.(..._0x18ec7c),
  scheduleFrame: _0x4da98c => requestAnimationFrame(_0x4da98c),
  windowObject: typeof window !== "undefined" ? window : null
});
const canvasContextMenuController = createCanvasContextMenuController({
  store: AppStoreDefault,
  graphStore: graphStore,
  commandAdapter: interactionCommandAdapter,
  getShortcuts: getShortcuts,
  onUploadFile: ({
    screenX: _0x2138c3,
    screenY: _0xca39b4
  }) => {
    openCanvasUploadAt(_0x2138c3, _0xca39b4);
  },
  windowObject: typeof window !== "undefined" ? window : null,
  documentObject: typeof document !== "undefined" ? document : null
});
const EDGE_INTERACTION_LITE_CLASS = "is-edge-interaction-lite";
const EDGE_INTERACTION_LITE_MIN_ZOOM = 0.24;
const EDGE_INTERACTION_LITE_MAX_ZOOM = 0.48;
const EDGE_INTERACTION_LITE_MIN_EDGES = 3;
const PAN_ACTIVATION_DISTANCE_PX = 3;
function isDevModeOn() {
  return window.DEV_MODE === true || document.body?.classList?.contains("dev-mode");
}
function openCanvasUploadAt(_0x319b2e, _0x42af7c) {
  return openAppCanvasFilePicker({
    documentObject: document,
    projectId: window.currentProjectId || "default_v2_project",
    handleFileDrop: handleFileDrop,
    commit: commit,
    clientX: _0x319b2e,
    clientY: _0x42af7c,
    onUnsupported: () => {
      window.showToast?.(t("canvasInteraction.toasts.unsupportedUpload"), "warning");
    },
    onError: _0x3baa30 => {
      console.error("[Canvas] resource import failed:", _0x3baa30);
      window.showToast?.(t("previewUpload.uploadFailed"), "warning");
    }
  });
}
function _shouldUseEdgeInteractionLite(_0x4f9820) {
  const _0x329fe9 = Number(_0x4f9820?.viewport?.zoom) || 1;
  const _0x5db11c = Object.keys(_0x4f9820?.edges || {}).length;
  const _0x416398 = typeof window !== "undefined" ? window._edgeDomCache : null;
  return _0x329fe9 >= EDGE_INTERACTION_LITE_MIN_ZOOM && _0x329fe9 <= EDGE_INTERACTION_LITE_MAX_ZOOM && _0x5db11c >= EDGE_INTERACTION_LITE_MIN_EDGES && _0x416398 && _0x416398.size > 0;
}
function _setEdgeInteractionLite(_0x414d48) {
  if (typeof document === "undefined" || !document?.body?.classList) {
    return;
  }
  document.body.classList.toggle(EDGE_INTERACTION_LITE_CLASS, !!_0x414d48);
}
function getStateRaw() {
  return {
    ...graphStore.getStateRaw(),
    ...uiStore.getStateRaw(),
    ...workspaceStore.getStateRaw()
  };
}
function getState() {
  return {
    ...graphStore.getState(),
    ...uiStore.getState(),
    ...workspaceStore.getState()
  };
}
function nowMs() {
  if (typeof performance !== "undefined" && performance && typeof performance.now === "function") {
    return performance.now();
  } else {
    return Date.now();
  }
}
function getMountedNodeCountForPerf() {
  const _0x44a11a = typeof window !== "undefined" && typeof window.v2Renderer?.getMountedNodeCount === "function" ? window.v2Renderer.getMountedNodeCount() : 0;
  if (Number.isFinite(_0x44a11a)) {
    return _0x44a11a;
  } else {
    return 0;
  }
}
function markViewportInteractionBusyForRenderer() {
  try {
    window.v2Renderer?.markViewportInteractionBusy?.();
  } catch {}
}
function releaseViewportInteractionBusyForRenderer() {
  try {
    window.v2Renderer?.releaseViewportInteractionBusy?.();
  } catch {}
}
const VIEWPORT_MEDIA_PRELOAD_HOLD_MS = 900;
const VIEWPORT_MEDIA_PRELOAD_RESUME_AFTER_PAN_MS = 220;
let viewportMediaPreloadPauseHeld = false;
function holdViewportMediaPreloadsForPan() {
  viewportMediaPreloadPauseHeld = true;
  syncRendererViewportMediaPreloadPause(true, {
    autoResumeMs: VIEWPORT_MEDIA_PRELOAD_HOLD_MS
  });
}
function releaseViewportMediaPreloadsAfterPan() {
  if (!viewportMediaPreloadPauseHeld) {
    return;
  }
  viewportMediaPreloadPauseHeld = false;
  syncRendererViewportMediaPreloadPause(true, {
    autoResumeMs: VIEWPORT_MEDIA_PRELOAD_RESUME_AFTER_PAN_MS
  });
}
const edgeCuttingController = createEdgeCuttingController({
  graphStore: graphStore,
  getStateRaw: getStateRaw,
  commit: commit,
  checkBBoxIntersection: checkBBoxIntersection,
  checkLineIntersection: checkLineIntersection,
  getCutEdgeKeys: () => getShortcuts?.()?.["cut-edge"]?.keys
});
edgeCuttingController.install(typeof window !== "undefined" ? window : null);
function _createIdleDragContext() {
  return {
    isDragging: false,
    targetNodeId: null,
    lastWorldX: 0,
    lastWorldY: 0,
    pendingDx: 0,
    pendingDy: 0,
    hasMoved: false,
    wasSelectedOnDown: false,
    dragSource: null,
    titleDragPendingSelectNodeId: null,
    titleDragActivated: false,
    titleDragStartScreenX: 0,
    titleDragStartScreenY: 0,
    isPanning: false,
    panActivated: false,
    panStartX: 0,
    panStartY: 0,
    panStartViewportX: 0,
    panStartViewportY: 0,
    panStartZoom: 1,
    panStartPerf: 0,
    panMoveCount: 0,
    panMinimapPreviewCount: 0,
    assistPanActive: false,
    assistPanViewport: null,
    isConnecting: false,
    connectSourceId: null,
    isBoxSelecting: false,
    boxStartX: 0,
    boxStartY: 0,
    isDraggingCell: false,
    sourceCellIndex: -1,
    draggedCellData: null,
    ghostEl: null,
    sourceCellEl: null,
    lastHoverNodeId: null,
    lastHoverCellIndex: -1
  };
}
let dragContext = _createIdleDragContext();
function _clearStoryboardHighlight(_0x21a8c7) {
  if (!_0x21a8c7) {
    return;
  }
  window.v2Renderer?.highlightDropSlot?.(_0x21a8c7, {
    kind: "storyboard",
    index: -1
  });
}
function _resetDragContext() {
  if (dragContext?.isDragging) {
    endDragFpsSession("node-drag");
  }
  if (dragContext?.isPanning && dragContext?.panActivated) {
    endPanFpsSession("canvas-pan");
  }
  const lastHoverNodeId = dragContext?.lastHoverNodeId || null;
  if (lastHoverNodeId) {
    _clearStoryboardHighlight(lastHoverNodeId);
  }
  dragContext = _createIdleDragContext();
  document.body.classList.remove("is-panning", "is-dragging", "is-edge-interaction-lite", "is-dragging-heavy-edges");
  document.querySelectorAll(".is-ui-hidden").forEach(element_4bf8a4 => element_4bf8a4.classList.remove("is-ui-hidden"));
  document.querySelectorAll(".v2-node.is-dragging").forEach(element_305420 => element_305420.classList.remove("is-dragging"));
  stopAutoPan();
  _sampledPointerMove?.cancel?.();
  cancelPendingViewportUpdate();
  cancelViewportPanPreview();
  releaseViewportMediaPreloadsAfterPan();
}
function _resetCellDragContext() {
  const lastHoverNodeId = dragContext?.lastHoverNodeId || null;
  if (lastHoverNodeId) {
    _clearStoryboardHighlight(lastHoverNodeId);
  }
  if (dragContext?.sourceCellEl) {
    dragContext.sourceCellEl.classList.remove("is-drag-source");
  }
  dragContext?.ghostEl?.remove?.();
  dragContext = _createIdleDragContext();
  document.body.classList.remove("is-panning", "is-dragging", "is-edge-interaction-lite", "is-dragging-heavy-edges");
  stopAutoPan();
  _sampledPointerMove?.cancel?.();
  cancelPendingViewportUpdate();
  cancelViewportPanPreview();
  releaseViewportMediaPreloadsAfterPan();
}
function _deferCommit() {
  requestAnimationFrame(() => {
    setTimeout(() => commit(), 0);
  });
}
const dragController = createDragController({
  store: AppStoreDefault,
  isNodeType: isNodeType,
  getShortcuts: getShortcuts,
  hitTestNode: hitTestNode,
  screenToWorld: screenToWorld,
  generateId: generateId,
  cloneNodesWithEdges: cloneNodesWithEdges,
  commit: commit
});
const edgeController = createEdgeController();
const selectionController = createSelectionController({
  store: AppStoreDefault,
  screenToWorld: screenToWorld,
  isNodeType: isNodeType,
  isValidConnection: isValidConnection2
});
const wheelViewportPreview = createViewportPreviewCoordinator({
  beginPreview: beginViewportPanPreview,
  updatePreview(_0xecdd99) {
    updateViewportPanPreview(_0xecdd99.x, _0xecdd99.y, _0xecdd99.zoom);
  },
  flushPreview: flushViewportPanPreview,
  getPreview: getViewportPanPreview,
  isPreviewActive: isViewportPanPreviewActive
});
const zoomController = createZoomController({
  store: AppStoreDefault,
  viewportPreview: wheelViewportPreview
});
const wheelPanController = createWheelPanController({
  store: AppStoreDefault,
  viewportPreview: wheelViewportPreview
});
setDragContextGetter(() => dragContext);
let viewportRafId = null;
let pendingViewportUpdate = null;
let assistPanMirrorTimer = 0;
let pendingAssistPanMirrorViewport = null;
function syncSidePlusToLastPointer(_0x1983aa = {}) {
  const _0xa58d2c = typeof window !== "undefined" && typeof window._v2UpdateSidePlusNow === "function" ? window._v2UpdateSidePlusNow : typeof window !== "undefined" ? window._v2UpdateSidePlus : null;
  if (typeof _0xa58d2c === "function") {
    _0xa58d2c(lastMouseScreenX, lastMouseScreenY, _0x1983aa);
  }
}
let sidePlusPostPanSyncToken = 0;
function scheduleSidePlusSyncAfterPanPaint() {
  const _0x29d5fe = ++sidePlusPostPanSyncToken;
  requestAnimationFrame(() => {
    setTimeout(() => {
      if (_0x29d5fe !== sidePlusPostPanSyncToken) {
        return;
      }
      if (dragContext.isDragging || dragContext.isPanning || dragContext.isConnecting || dragContext.isBoxSelecting || dragContext.isDraggingCell) {
        return;
      }
      syncSidePlusToLastPointer();
    }, 0);
  });
}
function updateViewportBatched(_0xeed23c, _0x46ff93, _0x38fc05) {
  pendingViewportUpdate = {
    x: _0xeed23c,
    y: _0x46ff93,
    zoom: _0x38fc05
  };
  if (!viewportRafId) {
    viewportRafId = requestAnimationFrame(flushViewportUpdate);
  }
}
function flushViewportUpdate() {
  viewportRafId = null;
  if (pendingViewportUpdate) {
    const {
      x: x,
      y: y,
      zoom: zoom
    } = pendingViewportUpdate;
    pendingViewportUpdate = null;
    graphStore.updateViewport(x, y, zoom);
    syncSidePlusToLastPointer();
  }
}
function cancelPendingViewportUpdate() {
  if (viewportRafId) {
    cancelAnimationFrame(viewportRafId);
    viewportRafId = null;
  }
  pendingViewportUpdate = null;
}
function flushAssistPanStoreMirror() {
  assistPanMirrorTimer = 0;
  const _0x521b3a = pendingAssistPanMirrorViewport;
  pendingAssistPanMirrorViewport = null;
  if (!_0x521b3a || !dragContext?.assistPanActive) {
    return;
  }
  graphStore.updateViewport(_0x521b3a.x, _0x521b3a.y, _0x521b3a.zoom);
  syncSidePlusToLastPointer();
}
function scheduleAssistPanStoreMirror(_0x2b3ef7) {
  pendingAssistPanMirrorViewport = _0x2b3ef7 ? {
    ..._0x2b3ef7
  } : null;
  if (assistPanMirrorTimer) {
    return;
  }
  assistPanMirrorTimer = window.setTimeout(flushAssistPanStoreMirror, 32);
}
function cancelAssistPanStoreMirror() {
  if (assistPanMirrorTimer) {
    window.clearTimeout(assistPanMirrorTimer);
    assistPanMirrorTimer = 0;
  }
  pendingAssistPanMirrorViewport = null;
}
function _commitAssistPanPreview() {
  if (!dragContext?.assistPanActive) {
    return null;
  }
  releaseViewportMediaPreloadsAfterPan();
  const _0x8f4548 = flushViewportPanPreview();
  cancelAssistPanStoreMirror();
  dragContext.assistPanActive = false;
  dragContext.assistPanViewport = null;
  cancelPendingViewportUpdate();
  window._v2FlushMinimapViewportPreview?.(_0x8f4548);
  if (!_0x8f4548) {
    syncSidePlusToLastPointer();
    return null;
  }
  const _0x598e82 = () => {
    graphStore.updateViewport(_0x8f4548.x, _0x8f4548.y, _0x8f4548.zoom);
    graphStore.markViewportPersist?.();
  };
  if (typeof graphStore.batch === "function") {
    graphStore.batch(_0x598e82);
  } else {
    _0x598e82();
  }
  syncSidePlusToLastPointer();
  return _0x8f4548;
}
let autoPanReqId = null;
let autoPanState = {
  dx: 0,
  dy: 0
};
let lastMouseScreenX = 0;
let lastMouseScreenY = 0;
let _autoPanPendingDx = null;
let _autoPanPendingDy = null;
export function stopAutoPan() {
  if (autoPanReqId) {
    cancelAnimationFrame(autoPanReqId);
    autoPanReqId = null;
  }
}
function autoPanLoop() {
  if (!autoPanReqId) {
    return;
  }
  const {
    viewport: viewport
  } = getStateRaw();
  const {
    dx: dx,
    dy: dy
  } = resolveAutoPanVelocity({
    dx: _autoPanPendingDx,
    dy: _autoPanPendingDy
  }, autoPanState);
  if (dx !== autoPanState.dx || dy !== autoPanState.dy) {
    autoPanState.dx = dx;
    autoPanState.dy = dy;
  }
  _autoPanPendingDx = null;
  _autoPanPendingDy = null;
  const _0x12567c = viewport.x - autoPanState.dx;
  const _0x203c71 = viewport.y - autoPanState.dy;
  updateViewportBatched(_0x12567c, _0x203c71, viewport.zoom);
  if (dragContext.isDragging) {
    const stateRaw = getStateRaw();
    const {
      nodes: nodes
    } = stateRaw;
    const {
      x: x,
      y: y
    } = screenToWorld(lastMouseScreenX, lastMouseScreenY, {
      ...viewport,
      x: _0x12567c,
      y: _0x203c71
    });
    dragController.updateDraggingNodes(dragContext, lastMouseScreenX, lastMouseScreenY, x, y, x, y, stateRaw);
  }
  autoPanReqId = requestAnimationFrame(autoPanLoop);
}
function checkAutoPan(_0x1f1677, _0x468bda) {
  lastMouseScreenX = _0x1f1677;
  lastMouseScreenY = _0x468bda;
  if (!dragContext.isDragging && !dragContext.isBoxSelecting && !dragContext.isConnecting) {
    stopAutoPan();
    return;
  }
  const _0x52be5c = 60;
  const _0x4cf3c2 = 15;
  let _0x3e1197 = 0;
  let _0x3a922d = 0;
  const viewport = getStateRaw().viewport || {};
  const viewportScreenBounds = getViewportScreenBounds(viewport, window.innerWidth, window.innerHeight);
  if (_0x1f1677 < viewportScreenBounds.left + _0x52be5c) {
    _0x3e1197 = -_0x4cf3c2;
  } else if (_0x1f1677 > viewportScreenBounds.right - _0x52be5c) {
    _0x3e1197 = _0x4cf3c2;
  }
  if (_0x468bda < viewportScreenBounds.top + _0x52be5c) {
    _0x3a922d = -_0x4cf3c2;
  } else if (_0x468bda > viewportScreenBounds.bottom - _0x52be5c) {
    _0x3a922d = _0x4cf3c2;
  }
  if (_0x3e1197 !== 0 || _0x3a922d !== 0) {
    _autoPanPendingDx = _0x3e1197;
    _autoPanPendingDy = _0x3a922d;
    if (!autoPanReqId) {
      autoPanReqId = requestAnimationFrame(autoPanLoop);
    }
  } else {
    stopAutoPan();
  }
}
export function handlePointerDown(_0x17aedc, _0x51646d, _0x55e70c = false, _0x320507 = false, event_2ddc4e = null) {
  zoomController.settleWheelZoom();
  lastMouseScreenX = _0x17aedc;
  lastMouseScreenY = _0x51646d;
  const stateRaw = getStateRaw();
  const {
    viewport: viewport
  } = stateRaw;
  const {
    x: x,
    y: y
  } = screenToWorld(_0x17aedc, _0x51646d, viewport);
  const pickConnectMode = stateRaw.pickConnectMode;
  if (pickConnectMode && pickConnectMode.active) {
    if (event_2ddc4e?.button === 2) {
      event_2ddc4e.stopPropagation?.();
      event_2ddc4e.stopImmediatePropagation?.();
      return;
    }
    const target = event_2ddc4e && event_2ddc4e.target && event_2ddc4e.target.closest(".v2-node");
    if (target) {
      return;
    }
  }
  if (!_0x55e70c && dragController.tryStartTitleDrag(dragContext, event_2ddc4e, x, y)) {
    beginDragFpsSession("node-drag");
    return;
  }
  if (!_0x55e70c && edgeController.tryStartHandleConnect(dragContext, event_2ddc4e, x, y, viewport)) {
    return;
  }
  if (_0x55e70c) {
    dragContext.isPanning = true;
    dragContext.panActivated = false;
    dragContext.panStartX = _0x17aedc;
    dragContext.panStartY = _0x51646d;
    dragContext.panStartViewportX = viewport.x;
    dragContext.panStartViewportY = viewport.y;
    dragContext.panStartZoom = viewport.zoom;
    dragContext.panStartPerf = 0;
    dragContext.panMoveCount = 0;
    dragContext.panMinimapPreviewCount = 0;
    return;
  }
  if (dragController.tryStartNodeDrag(dragContext, _0x17aedc, _0x51646d, x, y, _0x320507, event_2ddc4e)) {
    if (dragContext.isDragging) {
      beginDragFpsSession("node-drag");
    }
    return;
  }
  if (!_0x55e70c && !event_2ddc4e?.ctrlKey) {
    selectionController.startBoxSelecting(dragContext, _0x17aedc, _0x51646d);
    return;
  }
}
function _activateCanvasPanIfNeeded(_0x3b15bd, _0x43fbfc) {
  if (!dragContext.isPanning) {
    return false;
  }
  if (dragContext.panActivated) {
    return true;
  }
  const _0x12be48 = _0x3b15bd - dragContext.panStartX;
  const _0x3833e6 = _0x43fbfc - dragContext.panStartY;
  if (Math.hypot(_0x12be48, _0x3833e6) < PAN_ACTIVATION_DISTANCE_PX) {
    return false;
  }
  const _0x5869e5 = {
    x: dragContext.panStartViewportX,
    y: dragContext.panStartViewportY,
    zoom: dragContext.panStartZoom
  };
  dragContext.panActivated = true;
  dragContext.panStartPerf = nowMs();
  dragContext.panMinimapPreviewCount = Number(window._v2GetMinimapPreviewFlushCount?.()) || 0;
  markViewportInteractionBusyForRenderer();
  holdViewportMediaPreloadsForPan();
  beginPanFpsSession("canvas-pan");
  beginViewportPanPreview(_0x5869e5);
  window._v2ScheduleMinimapViewportPreview?.(_0x5869e5, {
    force: true
  });
  document.body.classList.add("is-panning");
  _setEdgeInteractionLite(_shouldUseEdgeInteractionLite(getStateRaw()));
  return true;
}
function _handlePointerMoveImpl(_0x57d341, _0x18d124, _0x34abde = false, _0x5bccef = null) {
  const _0x911f5d = lastMouseScreenX;
  const _0x147fcc = lastMouseScreenY;
  lastMouseScreenX = _0x57d341;
  lastMouseScreenY = _0x18d124;
  if (dragContext.isPanning) {
    if (!_activateCanvasPanIfNeeded(_0x57d341, _0x18d124)) {
      return;
    }
    const _0x31698b = _0x57d341 - dragContext.panStartX;
    const _0x1b8347 = _0x18d124 - dragContext.panStartY;
    const _0x1a964f = {
      x: dragContext.panStartViewportX + _0x31698b,
      y: dragContext.panStartViewportY + _0x1b8347,
      zoom: dragContext.panStartZoom
    };
    dragContext.panMoveCount = (dragContext.panMoveCount || 0) + 1;
    updateViewportPanPreview(_0x1a964f.x, _0x1a964f.y, _0x1a964f.zoom);
    window._v2ScheduleMinimapViewportPreview?.(_0x1a964f);
    return;
  }
  if (dragContext.assistPanActive && !_0x34abde) {
    _commitAssistPanPreview();
  }
  let stateRaw = getStateRaw();
  let {
    viewport: viewport,
    nodes: nodes
  } = stateRaw;
  if ((dragContext.isDragging || dragContext.isConnecting) && _0x34abde) {
    stopAutoPan();
    if (!dragContext.assistPanActive) {
      flushViewportUpdate();
      stateRaw = getStateRaw();
      ({
        viewport: viewport,
        nodes: nodes
      } = stateRaw);
      const _0x50e6c3 = {
        ...viewport
      };
      dragContext.assistPanActive = true;
      dragContext.assistPanViewport = _0x50e6c3;
      holdViewportMediaPreloadsForPan();
      beginViewportPanPreview(_0x50e6c3);
      window._v2ScheduleMinimapViewportPreview?.(_0x50e6c3, {
        force: true
      });
    }
    const _0x34a533 = _0x57d341 - _0x911f5d;
    const _0x406441 = _0x18d124 - _0x147fcc;
    const assistPanViewport = dragContext.assistPanViewport || viewport;
    const _0x1730de = {
      ...assistPanViewport,
      x: assistPanViewport.x + _0x34a533,
      y: assistPanViewport.y + _0x406441,
      zoom: assistPanViewport.zoom
    };
    dragContext.assistPanViewport = _0x1730de;
    updateViewportPanPreview(_0x1730de.x, _0x1730de.y, _0x1730de.zoom);
    scheduleAssistPanStoreMirror(_0x1730de);
    window._v2ScheduleMinimapViewportPreview?.(_0x1730de);
    const {
      x: x,
      y: y
    } = screenToWorld(_0x57d341, _0x18d124, _0x1730de);
    if (dragContext.isConnecting) {
      edgeController.updateHandleConnect(dragContext, _0x57d341, _0x18d124, x, y, _0x1730de, nodes, stateRaw.connOverlay);
      return;
    }
    const _0x1d0684 = {
      ...stateRaw,
      viewport: _0x1730de
    };
    dragController.updateDraggingNodes(dragContext, _0x57d341, _0x18d124, x, y, x, y, _0x1d0684);
    return;
  }
  let {
    x: x,
    y: y
  } = screenToWorld(_0x57d341, _0x18d124, viewport);
  const _0x243147 = x;
  const _0x3fb546 = y;
  if (edgeCuttingController.handlePointerMove({
    e: _0x5bccef,
    worldX: x,
    worldY: y
  })) {
    return;
  }
  if (dragContext.isConnecting) {
    edgeController.updateHandleConnect(dragContext, _0x57d341, _0x18d124, x, y, viewport, nodes, stateRaw.connOverlay);
    return;
  }
  if (dragContext.isBoxSelecting) {
    selectionController.updateBoxSelecting(dragContext, _0x57d341, _0x18d124);
    return;
  }
  if (dragContext.isDraggingCell) {
    dragController.updateDraggingCell(dragContext, _0x57d341, _0x18d124, x, y, nodes);
    return;
  }
  if (!dragContext.isDragging) {
    return;
  }
  dragController.updateDraggingNodes(dragContext, _0x57d341, _0x18d124, x, y, _0x243147, _0x3fb546, stateRaw);
  checkAutoPan(_0x57d341, _0x18d124);
}
const _sampledPointerMove = rafSampleLatest(_handlePointerMoveImpl);
export function handlePointerMove(_0x34bf7b, _0x2286e5, _0x5b3dc6 = null) {
  const _0x1d747e = _0x5b3dc6?.__aiCanvasLeftDragHeld === true;
  if (_0x5b3dc6 && _0x5b3dc6.buttons === 0 && !_0x1d747e) {
    if (dragContext.isDragging || dragContext.isPanning || dragContext.isConnecting || dragContext.isBoxSelecting || dragContext.isDraggingCell) {
      handlePointerUp(_0x34bf7b, _0x2286e5);
      return;
    }
  }
  if (_0x1d747e && dragContext.assistPanActive) {
    _sampledPointerMove.cancel?.();
    _handlePointerMoveImpl(_0x34bf7b, _0x2286e5, false, _0x5b3dc6);
    return;
  }
  const _0x3bc7a4 = !!_0x5b3dc6 && (_0x5b3dc6.buttons & 4) !== 0;
  const isDragging = (dragContext.isDragging || dragContext.isConnecting) && (_0x3bc7a4 || window._spaceHeld === true);
  _sampledPointerMove(_0x34bf7b, _0x2286e5, isDragging, _0x5b3dc6);
}
export function handlePointerUp(_0x39ec3d = 0, _0x2ea9ec = 0, _0x49dc25 = false) {
  if (!dragContext.isDragging && !dragContext.isPanning && !dragContext.isConnecting && !dragContext.isBoxSelecting && !dragContext.isDraggingCell) {
    if (edgeCuttingController.hasActiveSession()) {
      edgeCuttingController.finishSession();
    }
    return;
  }
  let _0x23fe65 = false;
  const _0x5862be = !!dragContext.isPanning;
  const _0x117bd1 = !!dragContext.isDragging;
  const _0x3d0582 = _0x5862be && dragContext.panActivated === true;
  const panStartPerf = dragContext.panStartPerf || nowMs();
  const panMoveCount = dragContext.panMoveCount || 0;
  const panMinimapPreviewCount = dragContext.panMinimapPreviewCount || 0;
  stopAutoPan();
  if (_0x3d0582) {
    markViewportInteractionBusyForRenderer();
    const _0x201114 = flushViewportPanPreview();
    const _0x794029 = Number(window._v2FlushMinimapViewportPreview?.(_0x201114)) || Number(window._v2GetMinimapPreviewFlushCount?.()) || panMinimapPreviewCount;
    endPanFpsSession("canvas-pan");
    cancelPendingViewportUpdate();
    const _0x31a05d = () => {
      if (_0x201114) {
        graphStore.updateViewport(_0x201114.x, _0x201114.y, _0x201114.zoom);
      }
      graphStore.markViewportPersist();
    };
    if (typeof graphStore.batch === "function") {
      graphStore.batch(_0x31a05d);
    } else {
      _0x31a05d();
    }
    const stateRaw = typeof graphStore.getStateRaw === "function" && graphStore.getStateRaw() || getStateRaw();
    const viewport = _0x201114 || stateRaw?.viewport || {};
    recordCanvasPanSample({
      durationMs: nowMs() - panStartPerf,
      moveCount: panMoveCount,
      committed: !!_0x201114,
      nodeCount: Number.isFinite(stateRaw?._nodeCount) ? stateRaw._nodeCount : Object.keys(stateRaw?.nodes || {}).length,
      edgeCount: Object.keys(stateRaw?.edges || {}).length,
      mountedNodeCount: getMountedNodeCountForPerf(),
      minimapPreviewCount: Math.max(0, _0x794029 - panMinimapPreviewCount),
      finalX: viewport.x,
      finalY: viewport.y,
      finalZoom: viewport.zoom
    });
  } else if (dragContext.assistPanActive) {
    _commitAssistPanPreview();
  } else {
    flushViewportUpdate();
  }
  if (dragContext.isDraggingCell) {
    const _0x5e8feb = dragController.finishDraggingCell(dragContext, _0x39ec3d, _0x2ea9ec);
    _resetCellDragContext();
    if (_0x5e8feb.didAct) {
      _deferCommit();
    }
    return;
  }
  if (dragContext.isConnecting) {
    _0x23fe65 = edgeController.finishHandleConnect(dragContext, _0x39ec3d, _0x2ea9ec) || _0x23fe65;
  } else if (dragContext.isBoxSelecting) {
    const _0x4d1899 = selectionController.finishBoxSelecting(dragContext, _0x39ec3d, _0x2ea9ec);
    _0x23fe65 = _0x4d1899.didAct || _0x23fe65;
  } else if (dragContext.isDragging) {
    const _0x2add16 = dragController.finishDraggingNodes(dragContext, _0x39ec3d, _0x2ea9ec, _0x49dc25);
    if (_0x2add16.earlyCommit) {
      window._clearSnapGuideLines?.();
      _resetDragContext();
      releaseViewportMediaPreloadsAfterPan();
      return;
    }
    _0x23fe65 = _0x2add16.didAct || _0x23fe65;
  }
  window._clearSnapGuideLines?.();
  _resetDragContext();
  if (_0x117bd1) {
    const selectedNodeIds = getStateRaw()?.selectedNodeIds || [];
    window.v2Renderer?.flushSelection?.(selectedNodeIds, {
      settleInteraction: true
    });
  }
  if (_0x3d0582) {
    releaseViewportInteractionBusyForRenderer();
    releaseViewportMediaPreloadsAfterPan();
    scheduleSidePlusSyncAfterPanPaint();
  }
  if (_0x23fe65) {
    commit();
  }
}
export function handleWheel(_0x1a23c4, _0x4a081d, _0x12994, _0x188d2b) {
  zoomController.handleWheel(_0x1a23c4, _0x4a081d, _0x12994, _0x188d2b);
}
export function handleWheelPan(_0x340ba0, _0x4847ca, _0x29e9eb) {
  return wheelPanController.handleWheelPan(_0x340ba0, _0x4847ca, _0x29e9eb);
}
export function settleWheelZoom() {
  return zoomController.settleWheelZoom();
}
export function settleWheelPan() {
  return wheelPanController.settleWheelPan();
}
export function getDragContext() {
  return {
    ...dragContext
  };
}
export function getInteractionRenderState() {
  return {
    isDragging: !!dragContext.isDragging,
    isDraggingCell: !!dragContext.isDraggingCell,
    isCommittingDrag: dragContext.isCommittingDrag === true,
    isPanning: !!dragContext.isPanning && dragContext.panActivated === true,
    assistPanActive: !!dragContext.assistPanActive,
    targetNodeId: dragContext.targetNodeId || null,
    pendingDx: Number.isFinite(dragContext.pendingDx) ? dragContext.pendingDx : 0,
    pendingDy: Number.isFinite(dragContext.pendingDy) ? dragContext.pendingDy : 0,
    hasMoved: !!dragContext.hasMoved,
    wasSelectedOnDown: !!dragContext.wasSelectedOnDown
  };
}
export function handleDoubleClick(_0x21ded2, _0x5796ff) {
  const {
    viewport: viewport,
    nodes: nodes
  } = getStateRaw();
  const {
    x: x,
    y: y
  } = screenToWorld(_0x21ded2, _0x5796ff, viewport);
  for (const _0x461ec7 of Object.values(nodes)) {
    const isPointInRect2 = isPointInRect(x, y, _0x461ec7.x, _0x461ec7.y, _0x461ec7.width, _0x461ec7.height);
    if (isPointInRect2) {
      return;
    }
  }
  uiStore.showPicker(_0x21ded2, _0x5796ff, x, y);
}
export function handleContextMenu(_0x46d994, _0x1e997f) {
  return canvasContextMenuController.handleNodeContextMenu(_0x46d994, _0x1e997f);
}
export function cloneNodesWithEdges(_0x2a984b, _0x23bd40 = 16, _0x55152 = 16) {
  const response_2ed207 = interactionCommandAdapter.executeCanvasCommand("node.duplicate", {
    ids: _0x2a984b,
    dx: _0x23bd40,
    dy: _0x55152,
    edgePolicy: "all-touching"
  });
  if (response_2ed207.ok) {
    return response_2ed207.result?.idMap || {};
  } else {
    return {};
  }
}
export function executeCanvasCommand(_0x119242, _0x2e6b49 = {}) {
  return interactionCommandAdapter.executeCanvasCommand(_0x119242, _0x2e6b49);
}
export function executeCommand(_0x16e869, _0x2b6218 = {}) {
  if (interactionCommandAdapter.execute(_0x16e869, _0x2b6218)) {
    return;
  }
  console.warn("Unknown command: ", _0x16e869);
}
export function isValidConnection(_0x49e8b0, _0x52c37b) {
  return isValidConnection2(_0x49e8b0, _0x52c37b);
}
export function initConnectionHandles(_0x1b56e1) {
  return initConnectionHandles2(_0x1b56e1);
}
export function initPickConnect(_0x31ae29) {
  return initPickConnect2(_0x31ae29);
}
export function initCanvasContextMenu(element_44af15) {
  if (!element_44af15) {
    return;
  }
  element_44af15.addEventListener("contextmenu", _0x1117c1 => {
    if (!isEditableTextTargetInGroupedNode(_0x1117c1.target, getStateRaw().nodes)) {
      return;
    }
    _0x1117c1.__aiCanvasGroupedEditableContextMenu = true;
  }, {
    capture: true
  });
  function _0x1e4d99(_0x2e9922) {
    if (_0x2e9922 === "ai-text" || _0x2e9922 === "ai-image" || _0x2e9922 === "ai-video" || _0x2e9922 === "ai-audio") {
      return getAIGenerationDefaultSizeByType(_0x2e9922);
    }
    if (_0x2e9922 === "panorama-scene" || _0x2e9922 === "panorama-360") {
      return PANORAMA_SCENE_DEFAULT_SIZE;
    }
    if (_0x2e9922 === "storyboard-script") {
      return STORYBOARD_SCRIPT_DEFAULT_SIZE;
    }
    return getNodeDefaultSize(_0x2e9922);
  }
  function _0x476de1(_0x3c426c, _0x6540d3, _0x2312fb) {
    const _0x24e95c = _0x1e4d99(_0x3c426c.type);
    const _0x16e52d = _0x3c426c.type === "source-image" || _0x3c426c.type === "source-video" ? {
      needsAutoResize: true
    } : {};
    executeCommand("create_node", {
      type: _0x3c426c.type,
      x: _0x6540d3 - _0x24e95c.width / 2,
      y: _0x2312fb - _0x24e95c.height / 2,
      width: _0x24e95c.width,
      height: _0x24e95c.height,
      name: _0x3c426c.defaultName || _0x3c426c.label,
      extra: _0x16e52d
    });
  }
  function _0x49bce4(_0x49c629, _0x2468b0, _0x2d1b86 = false) {
    document.querySelector("#v2PickerOverlay")?.remove();
    removeContextMenus();
    const {
      viewport: viewport
    } = getStateRaw();
    let _0x5ac708;
    let _0x128411;
    if (_0x2d1b86) {
      const viewportScreenCenter = getViewportScreenCenter(viewport, window.innerWidth, window.innerHeight);
      const _0x4a54ee = screenToWorld(viewportScreenCenter.x, viewportScreenCenter.y, viewport);
      _0x5ac708 = _0x4a54ee.x;
      _0x128411 = _0x4a54ee.y;
    } else {
      const _0x5e8226 = screenToWorld(_0x49c629, _0x2468b0, viewport);
      _0x5ac708 = _0x5e8226.x;
      _0x128411 = _0x5e8226.y;
    }
    const element = document.createElement("div");
    element.id = "v2PickerOverlay";
    const viewportScreenBounds = getViewportScreenBounds(viewport, window.innerWidth, window.innerHeight);
    const _0x1fe502 = Math.min(440, Math.max(220, viewportScreenBounds.right - viewportScreenBounds.left - 24));
    const _0x1609c9 = Math.max(viewportScreenBounds.left + 12, Math.min(_0x49c629, viewportScreenBounds.right - _0x1fe502 - 12));
    const _0x491e5f = viewportScreenBounds.top + 12;
    const _0x5b4f99 = Math.max(_0x491e5f, Math.min(_0x2468b0, viewportScreenBounds.bottom - 500));
    const element2 = document.createElement("div");
    element2.className = "v2-node-picker v2-node-menu-compact";
    element2.style.left = _0x1609c9 + "px";
    element2.style.top = _0x5b4f99 + "px";
    element2.style.width = _0x1fe502 + "px";
    const _0x391f78 = _0x21fad6 => {
      const element3 = document.createElement("div");
      element3.className = "v2-menu-section";
      const element4 = document.createElement("div");
      element4.className = "v2-menu-rule";
      const element5 = document.createElement("span");
      element5.className = "v2-menu-title";
      element5.textContent = _0x21fad6;
      element3.appendChild(element5);
      element3.appendChild(element4);
      return element3;
    };
    const _0x53efed = (_0x2d7d99, _0x50936f) => {
      const element3 = document.createElement("button");
      element3.className = "v2-menu-row" + (_0x2d7d99.desc ? " has-desc" : "");
      const element4 = document.createElement("div");
      element4.className = "v2-menu-ico";
      element4.replaceChildren();
      if (_0x2d7d99.iconEl) {
        element4.appendChild(_0x2d7d99.iconEl.cloneNode(true));
      }
      element3.appendChild(element4);
      const element5 = document.createElement("div");
      element5.className = "v2-menu-txt-wrap";
      const element6 = document.createElement("span");
      element6.className = "v2-menu-lbl";
      element6.textContent = _0x2d7d99.label;
      if (_0x2d7d99.badge) {
        const element7 = document.createElement("span");
        element7.textContent = _0x2d7d99.badge;
        element7.className = "v2-badge-beta";
        element6.appendChild(element7);
      }
      element5.appendChild(element6);
      if (_0x2d7d99.desc) {
        const element7 = document.createElement("span");
        element7.className = "v2-menu-sub";
        element7.textContent = _0x2d7d99.desc;
        element5.appendChild(element7);
      }
      element3.appendChild(element5);
      element3.addEventListener("click", event_7cf219 => {
        event_7cf219.stopPropagation();
        _0x50936f(event_7cf219);
      });
      return element3;
    };
    const _0x6a2dee = "var(--white-50)";
    const _0x30deab = "http://www.w3.org/2000/svg";
    const _0x52c20c = (_0x308b92, _0x249e4a) => {
      const elementNS = document.createElementNS(_0x30deab, "svg");
      elementNS.setAttribute("width", "18");
      elementNS.setAttribute("height", "18");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", _0x308b92);
      elementNS.setAttribute("stroke-width", String(_0x249e4a));
      return elementNS;
    };
    const _0x22305f = _0x292993 => {
      const element_1dd4ee = _0x52c20c(_0x292993, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "rect");
      elementNS.setAttribute("x", "4");
      elementNS.setAttribute("y", "4");
      elementNS.setAttribute("width", "16");
      elementNS.setAttribute("height", "16");
      elementNS.setAttribute("rx", "2");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M8 9h8");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M8 13h6");
      const elementNS4 = document.createElementNS(_0x30deab, "path");
      elementNS4.setAttribute("d", "M15 20v-4h5");
      element_1dd4ee.appendChild(elementNS);
      element_1dd4ee.appendChild(elementNS2);
      element_1dd4ee.appendChild(elementNS3);
      element_1dd4ee.appendChild(elementNS4);
      return element_1dd4ee;
    };
    const _0xcecbbe = _0x4eb25c => {
      const element_2ed191 = _0x52c20c(_0x4eb25c, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "circle");
      elementNS.setAttribute("cx", "12");
      elementNS.setAttribute("cy", "12");
      elementNS.setAttribute("r", "8.5");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M3.5 12h17");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M12 3.5c2.4 2.6 3.5 5.4 3.5 8.5S14.4 17.9 12 20.5");
      const elementNS4 = document.createElementNS(_0x30deab, "path");
      elementNS4.setAttribute("d", "M12 3.5C9.6 6.1 8.5 8.9 8.5 12s1.1 5.9 3.5 8.5");
      const elementNS5 = document.createElementNS(_0x30deab, "path");
      elementNS5.setAttribute("d", "M6.1 6.1c3.4 1.8 8.4 1.8 11.8 0");
      const elementNS6 = document.createElementNS(_0x30deab, "path");
      elementNS6.setAttribute("d", "M6.1 17.9c3.4-1.8 8.4-1.8 11.8 0");
      element_2ed191.appendChild(elementNS);
      element_2ed191.appendChild(elementNS2);
      element_2ed191.appendChild(elementNS3);
      element_2ed191.appendChild(elementNS4);
      element_2ed191.appendChild(elementNS5);
      element_2ed191.appendChild(elementNS6);
      return element_2ed191;
    };
    const _0x497d1f = _0x72167b => {
      const element_37cb01 = _0x52c20c(_0x72167b, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "rect");
      elementNS.setAttribute("x", "3");
      elementNS.setAttribute("y", "4");
      elementNS.setAttribute("width", "18");
      elementNS.setAttribute("height", "16");
      elementNS.setAttribute("rx", "2");
      element_37cb01.appendChild(elementNS);
      ["9", "14"].forEach(_0x1703c1 => {
        const elementNS2 = document.createElementNS(_0x30deab, "line");
        elementNS2.setAttribute("x1", "3");
        elementNS2.setAttribute("y1", _0x1703c1);
        elementNS2.setAttribute("x2", "21");
        elementNS2.setAttribute("y2", _0x1703c1);
        element_37cb01.appendChild(elementNS2);
      });
      const elementNS2 = document.createElementNS(_0x30deab, "line");
      elementNS2.setAttribute("x1", "8");
      elementNS2.setAttribute("y1", "4");
      elementNS2.setAttribute("x2", "8");
      elementNS2.setAttribute("y2", "20");
      element_37cb01.appendChild(elementNS2);
      return element_37cb01;
    };
    const _0x2df71b = _0x7b1c1e => {
      const element_58dd72 = _0x52c20c(_0x7b1c1e, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "rect");
      elementNS.setAttribute("x", "3");
      elementNS.setAttribute("y", "3");
      elementNS.setAttribute("width", "18");
      elementNS.setAttribute("height", "18");
      elementNS.setAttribute("rx", "2");
      element_58dd72.appendChild(elementNS);
      ["9", "15"].forEach(_0x2d420f => {
        const elementNS2 = document.createElementNS(_0x30deab, "line");
        elementNS2.setAttribute("x1", "3");
        elementNS2.setAttribute("y1", _0x2d420f);
        elementNS2.setAttribute("x2", "21");
        elementNS2.setAttribute("y2", _0x2d420f);
        element_58dd72.appendChild(elementNS2);
        const elementNS3 = document.createElementNS(_0x30deab, "line");
        elementNS3.setAttribute("x1", _0x2d420f);
        elementNS3.setAttribute("y1", "3");
        elementNS3.setAttribute("x2", _0x2d420f);
        elementNS3.setAttribute("y2", "21");
        element_58dd72.appendChild(elementNS3);
      });
      return element_58dd72;
    };
    const _0x4a20f1 = () => {
      const element_4a0bf5 = _0x52c20c("var(--gold)", 1.8);
      const elementNS = document.createElementNS(_0x30deab, "path");
      elementNS.setAttribute("d", "M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z");
      element_4a0bf5.appendChild(elementNS);
      return element_4a0bf5;
    };
    const _0x4ad6de = () => {
      const element_4b3046 = _0x52c20c("var(--white-50)", 1.8);
      const elementNS = document.createElementNS(_0x30deab, "path");
      elementNS.setAttribute("d", "M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4");
      const elementNS2 = document.createElementNS(_0x30deab, "polyline");
      elementNS2.setAttribute("points", "17 8 12 3 7 8");
      const elementNS3 = document.createElementNS(_0x30deab, "line");
      elementNS3.setAttribute("x1", "12");
      elementNS3.setAttribute("y1", "3");
      elementNS3.setAttribute("x2", "12");
      elementNS3.setAttribute("y2", "15");
      element_4b3046.appendChild(elementNS);
      element_4b3046.appendChild(elementNS2);
      element_4b3046.appendChild(elementNS3);
      return element_4b3046;
    };
    const _0x367f1f = _0x47fa97 => {
      const element_2d372b = _0x52c20c(_0x47fa97, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "path");
      elementNS.setAttribute("d", "M6 3v12a3 3 0 0 0 3 3h12");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M3 6h12a3 3 0 0 1 3 3v12");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M3 3l18 18");
      element_2d372b.appendChild(elementNS);
      element_2d372b.appendChild(elementNS2);
      element_2d372b.appendChild(elementNS3);
      return element_2d372b;
    };
    const _0x45ad83 = _0x630633 => {
      const element_38fd60 = _0x52c20c(_0x630633, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "rect");
      elementNS.setAttribute("x", "3");
      elementNS.setAttribute("y", "4");
      elementNS.setAttribute("width", "18");
      elementNS.setAttribute("height", "16");
      elementNS.setAttribute("rx", "2");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M3 10h18");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M12 10v10");
      element_38fd60.appendChild(elementNS);
      element_38fd60.appendChild(elementNS2);
      element_38fd60.appendChild(elementNS3);
      return element_38fd60;
    };
    const _0x2a8a27 = _0xbc3161 => {
      const element_387d7c = _0x52c20c(_0xbc3161, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "rect");
      elementNS.setAttribute("x", "3");
      elementNS.setAttribute("y", "4");
      elementNS.setAttribute("width", "18");
      elementNS.setAttribute("height", "16");
      elementNS.setAttribute("rx", "2");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M7 8h10");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M7 15c2.2-3 4.6-3 6.8 0 1.1 1.5 2.2 1.5 3.2 0");
      const elementNS4 = document.createElementNS(_0x30deab, "path");
      elementNS4.setAttribute("d", "M14.5 11.5l2.5-2.5 2 2-2.5 2.5-2.7.7.7-2.7z");
      element_387d7c.appendChild(elementNS);
      element_387d7c.appendChild(elementNS2);
      element_387d7c.appendChild(elementNS3);
      element_387d7c.appendChild(elementNS4);
      return element_387d7c;
    };
    const _0x4edb8c = _0xc8dc06 => {
      const element_37914e = _0x52c20c(_0xc8dc06, 1.8);
      const elementNS = document.createElementNS(_0x30deab, "circle");
      elementNS.setAttribute("cx", "12");
      elementNS.setAttribute("cy", "12");
      elementNS.setAttribute("r", "9");
      const elementNS2 = document.createElementNS(_0x30deab, "path");
      elementNS2.setAttribute("d", "M3 12h18");
      const elementNS3 = document.createElementNS(_0x30deab, "path");
      elementNS3.setAttribute("d", "M12 3c2.3 2.5 3.5 5.5 3.5 9S14.3 18.5 12 21");
      const elementNS4 = document.createElementNS(_0x30deab, "path");
      elementNS4.setAttribute("d", "M12 3C9.7 5.5 8.5 8.5 8.5 12S9.7 18.5 12 21");
      element_37914e.appendChild(elementNS);
      element_37914e.appendChild(elementNS2);
      element_37914e.appendChild(elementNS3);
      element_37914e.appendChild(elementNS4);
      return element_37914e;
    };
    const _0x16c8b0 = {
      "ai-text": () => createNodeCreationMenuIcon("ai-text", {
        documentObject: document,
        stroke: _0x6a2dee
      }),
      "ai-image": () => createNodeCreationMenuIcon("ai-image", {
        documentObject: document,
        stroke: _0x6a2dee
      }),
      "ai-video": () => createNodeCreationMenuIcon("ai-video", {
        documentObject: document,
        stroke: _0x6a2dee
      }),
      "ai-audio": () => createNodeCreationMenuIcon("ai-audio", {
        documentObject: document,
        stroke: _0x6a2dee
      }),
      "comment-note": () => _0x22305f(_0x6a2dee),
      "panorama-scene": () => _0xcecbbe(_0x6a2dee),
      "panorama-360": () => _0xcecbbe(_0x6a2dee),
      storyboard: () => _0x2df71b(_0x6a2dee),
      "storyboard-script": () => _0x497d1f(_0x6a2dee),
      collage: () => _0x45ad83(_0x6a2dee),
      whiteboard: () => _0x2a8a27(_0x6a2dee),
      "web-preview": () => _0x4edb8c(_0x6a2dee),
      "media-clip": () => _0x367f1f(_0x6a2dee),
      debug: () => _0x4a20f1()
    };
    const nodeCreationMenuSections = getNodeCreationMenuSections(PICKER_NODE_CREATION_SECTION_IDS, {
      includeDevOnly: isDevModeOn()
    });
    const element3 = document.createElement("div");
    element3.className = "v2-node-picker-layout";
    const element4 = document.createElement("div");
    element4.className = "v2-node-picker-column v2-node-picker-column-primary";
    element4.dataset.nodePickerColumn = "primary";
    const element5 = document.createElement("div");
    element5.className = "v2-node-picker-column v2-node-picker-column-function";
    element5.dataset.nodePickerColumn = "function";
    element3.appendChild(element4);
    element3.appendChild(element5);
    element2.appendChild(element3);
    nodeCreationMenuSections.forEach(_0x3098d4 => {
      const element6 = document.createElement("section");
      element6.className = "v2-node-picker-section v2-node-menu-section";
      element6.dataset.nodePickerSection = _0x3098d4.id;
      element6.appendChild(_0x391f78(_0x3098d4.label));
      _0x3098d4.items.forEach(_0x368429 => {
        const _0x328c24 = _0x1e4d99(_0x368429.type);
        element6.appendChild(_0x53efed({
          key: _0x368429.type,
          label: _0x368429.label,
          w: _0x328c24.width,
          h: _0x328c24.height,
          badge: _0x368429.badge,
          desc: _0x368429.subtitle,
          iconEl: _0x16c8b0[_0x368429.type]?.()
        }, () => {
          element.remove();
          _0x476de1(_0x368429, _0x5ac708, _0x128411);
        }));
      });
      const element_5a7073 = _0x3098d4.id === "function" ? element5 : element4;
      element_5a7073.appendChild(element6);
    });
    const element6 = document.createElement("section");
    element6.className = "v2-node-picker-section v2-node-menu-section";
    element6.dataset.nodePickerSection = "resource";
    element6.appendChild(_0x391f78(t("canvasInteraction.contextMenu.addResource")));
    element6.appendChild(_0x53efed({
      label: NODE_CREATION_UPLOAD_ITEM.label,
      desc: NODE_CREATION_UPLOAD_ITEM.subtitle,
      iconBg: "var(--white-05)",
      iconEl: _0x4ad6de()
    }, () => {
      element.remove();
      openCanvasUploadAt(_0x49c629, _0x2468b0);
    }));
    element4.appendChild(element6);
    element.appendChild(element2);
    document.body.appendChild(element);
    const boundingClientRect = element2.getBoundingClientRect();
    const _0x114d31 = Math.max(_0x491e5f, viewportScreenBounds.bottom - boundingClientRect.height - 12);
    const float = Number.parseFloat(element2.style.top) || _0x2468b0;
    element2.style.top = Math.min(Math.max(_0x491e5f, float), _0x114d31) + "px";
    element.addEventListener("click", () => element.remove());
  }
  element_44af15.addEventListener("dblclick", event => {
    if (event.target.closest(".v2-node")) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x49bce4(event.clientX, event.clientY);
  });
  element_44af15.addEventListener("contextmenu", event => {
    if (event.defaultPrevented) {
      return;
    }
    const _0x24bc43 = event.target.closest(".v2-node");
    const _0x5afc7a = event.target.closest(".v2-canvas-stage");
    if (!_0x24bc43 && !_0x5afc7a) {
      return;
    }
    const editableTextTarget = getEditableTextTarget(event.target);
    if (!editableTextTarget && event.target.closest(TEXT_CONTEXT_MENU_TARGET_SELECTOR)) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const selection = window.getSelection();
    if (!_0x24bc43 && selection && !selection.isCollapsed) {
      try {
        selection.removeAllRanges();
      } catch {}
    }
    const _0x2d2cfa = selection ? selection.toString().trim() : "";
    let _0x53f1c2 = false;
    if (selection && _0x2d2cfa && selection.rangeCount > 0 && !selection.isCollapsed) {
      const target = event.target;
      for (let _0x51d924 = 0; _0x51d924 < selection.rangeCount; _0x51d924++) {
        const rangeAt = selection.getRangeAt(_0x51d924);
        try {
          if (rangeAt.intersectsNode(target)) {
            _0x53f1c2 = true;
            break;
          }
        } catch {}
      }
    }
    if (_0x2d2cfa && _0x53f1c2) {
      canvasContextMenuController.handleTextContextMenu(event.clientX, event.clientY, _0x2d2cfa, {
        anchorNodeId: _0x24bc43?.dataset?.nodeId || _0x24bc43?.id || null,
        pasteTarget: editableTextTarget,
        pasteSelection: editableTextTarget ? captureEditableSelection(editableTextTarget) : null
      });
      return;
    }
    if (editableTextTarget) {
      showTextInputContextMenu({
        target: editableTextTarget,
        screenX: event.clientX,
        screenY: event.clientY,
        snapshot: captureEditableSelection(editableTextTarget)
      });
      return;
    }
    if (_0x24bc43) {
      handleContextMenu(event.clientX, event.clientY);
      return;
    }
    canvasContextMenuController.showCanvasContextMenu(event.clientX, event.clientY);
  });
  initCanvasContextMenu._showPicker = _0x49bce4;
}
export function handleTextContextMenu(_0xdc3c33, _0x2127e1, _0x30047d, _0x367e6d = {}) {
  return canvasContextMenuController.handleTextContextMenu(_0xdc3c33, _0x2127e1, _0x30047d, _0x367e6d);
}
