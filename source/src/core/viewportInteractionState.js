export const VIEWPORT_INTERACTION_CLASSES = Object.freeze({
  panning: "is-panning",
  zooming: "is-zooming",
  viewportAnimating: "is-viewport-animating"
});
const BUSY_INTERACTION_FLAGS = Object.freeze(["isDragging", "isConnecting", "isBoxSelecting", "isDraggingCell"]);
function getDefaultDocument() {
  if (typeof document !== "undefined") {
    return document;
  } else {
    return globalThis.document;
  }
}
function readBodyClassState(_0x3045b2 = getDefaultDocument()) {
  const classList = _0x3045b2?.body?.classList;
  return {
    isPanning: Boolean(classList?.contains?.(VIEWPORT_INTERACTION_CLASSES.panning)),
    isZooming: Boolean(classList?.contains?.(VIEWPORT_INTERACTION_CLASSES.zooming)),
    isViewportAnimating: Boolean(classList?.contains?.(VIEWPORT_INTERACTION_CLASSES.viewportAnimating))
  };
}
export function readViewportInteractionState({
  documentRef = getDefaultDocument(),
  interactionState = null,
  panPreviewActive = false,
  pendingPanFreezeActive = false
} = {}) {
  const bodyClassState = readBodyClassState(documentRef);
  const _0x377c39 = Boolean(bodyClassState.isPanning || interactionState?.isPanning || interactionState?.assistPanActive || panPreviewActive || pendingPanFreezeActive);
  const _0xf39236 = Boolean(bodyClassState.isZooming);
  const _0x834773 = Boolean(bodyClassState.isViewportAnimating);
  return {
    isPanning: _0x377c39,
    isZooming: _0xf39236,
    isViewportAnimating: _0x834773,
    isViewportBusy: _0x377c39 || _0xf39236 || _0x834773
  };
}
export function isRendererInteractionBusy({
  documentRef = getDefaultDocument(),
  interactionState = null
} = {}) {
  if (BUSY_INTERACTION_FLAGS.some(_0x2f5846 => interactionState?.[_0x2f5846] === true)) {
    return true;
  }
  return readViewportInteractionState({
    documentRef: documentRef,
    interactionState: interactionState
  }).isViewportBusy;
}
