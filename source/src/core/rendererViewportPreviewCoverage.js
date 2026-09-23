import { queryRendererSpatialIndexIds, screenViewportToWorldBounds } from "./rendererSpatialIndex.js";
import { resolveRendererVirtualizationTier } from "./rendererVirtualization.js";
const BOUNDS_EPSILON = 0.000001;
export const RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG = Object.freeze({
  maxDirectVisibleNodeCount: 128,
  maxRasterAssistedVisibleNodeCount: 384,
  minRasterVisibleShare: 0.5,
  rasterAssistedImmediateCreateLimit: 16
});
function finiteNumber(_0x2eb80f, _0x31bafe = 0) {
  const _0x754c53 = Number(_0x2eb80f);
  if (Number.isFinite(_0x754c53)) {
    return _0x754c53;
  } else {
    return _0x31bafe;
  }
}
function finiteRevision(_0x4fd8bb) {
  const _0x176722 = Number(_0x4fd8bb);
  if (Number.isFinite(_0x176722)) {
    return _0x176722;
  } else {
    return null;
  }
}
function normalizeIds(_0x4deed) {
  if (!_0x4deed || typeof _0x4deed[Symbol.iterator] !== "function") {
    return "";
  }
  return Array.from(_0x4deed, _0x263883 => String(_0x263883 || "")).filter(Boolean).sort().join("");
}
function buildInteractionSignature(_0x1282a6 = {}) {
  const connOverlay = _0x1282a6.connOverlay || {};
  const pickConnectMode = _0x1282a6.pickConnectMode || {};
  return [normalizeIds(_0x1282a6.selectedNodeIds), connOverlay.active === true ? 1 : 0, connOverlay.srcId || "", connOverlay.hoverId || "", normalizeIds(connOverlay.invalidNodeIds), pickConnectMode.active === true ? 1 : 0, pickConnectMode.sourceNodeId || pickConnectMode.srcId || "", pickConnectMode.hoverNodeId || pickConnectMode.hoverId || "", _0x1282a6.ui?.showVideoMeta === true ? 1 : 0].join("");
}
function containsBounds(_0x4f653f, _0x4c58fb) {
  if (!_0x4f653f || !_0x4c58fb) {
    return false;
  }
  return finiteNumber(_0x4c58fb.minX, Number.NEGATIVE_INFINITY) >= finiteNumber(_0x4f653f.minX, Number.POSITIVE_INFINITY) - BOUNDS_EPSILON && finiteNumber(_0x4c58fb.minY, Number.NEGATIVE_INFINITY) >= finiteNumber(_0x4f653f.minY, Number.POSITIVE_INFINITY) - BOUNDS_EPSILON && finiteNumber(_0x4c58fb.maxX, Number.POSITIVE_INFINITY) <= finiteNumber(_0x4f653f.maxX, Number.NEGATIVE_INFINITY) + BOUNDS_EPSILON && finiteNumber(_0x4c58fb.maxY, Number.POSITIVE_INFINITY) <= finiteNumber(_0x4f653f.maxY, Number.NEGATIVE_INFINITY) + BOUNDS_EPSILON;
}
export function shouldPrepareRendererViewportPreviewCoverage({
  viewport: _0x165ac3,
  nodeCount = 0,
  visibleNodeCount = 0,
  rasterVisibleNodeCount = 0
} = {}) {
  const _0x1d6c95 = Math.max(0, Math.trunc(finiteNumber(nodeCount, 0)));
  const _0x100980 = Math.max(0, Math.trunc(finiteNumber(visibleNodeCount, 0)));
  if (resolveRendererVirtualizationTier({
    viewport: _0x165ac3,
    nodeCount: _0x1d6c95
  }) === "default") {
    return false;
  }
  if (_0x100980 <= RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.maxDirectVisibleNodeCount) {
    return true;
  }
  if (_0x100980 > RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.maxRasterAssistedVisibleNodeCount) {
    return false;
  }
  const _0x2e82b0 = Math.max(0, Math.trunc(finiteNumber(rasterVisibleNodeCount, 0)));
  return _0x2e82b0 / Math.max(1, _0x100980) >= RENDERER_VIEWPORT_PREVIEW_COVERAGE_CONFIG.minRasterVisibleShare;
}
export function createRendererViewportPreviewCoverage({
  viewport: _0x1e678f,
  containerWidth: _0x1dab5a,
  containerHeight: _0x605a84,
  padding = 0,
  nodeCount = 0,
  snapshot = {},
  spatialIndex = null,
  presentedNodeIds = null,
  ready = true
} = {}) {
  if (ready !== true) {
    return null;
  }
  const _0x16698f = Math.max(1, finiteNumber(_0x1dab5a, 1));
  const _0x21fccd = Math.max(1, finiteNumber(_0x605a84, 1));
  const _0x23f08f = Math.max(0, Math.trunc(finiteNumber(nodeCount, 0)));
  return {
    bounds: screenViewportToWorldBounds({
      viewport: _0x1e678f,
      containerWidth: _0x16698f,
      containerHeight: _0x21fccd,
      padding: padding
    }),
    containerWidth: _0x16698f,
    containerHeight: _0x21fccd,
    nodeCount: _0x23f08f,
    nodesRef: snapshot?.nodes || null,
    nodesRev: finiteRevision(snapshot?._nodesRev),
    nodeGeometryRev: finiteRevision(snapshot?._nodeGeometryRev),
    persistRev: finiteRevision(snapshot?._persistRev),
    interactionSignature: buildInteractionSignature(snapshot),
    spatialIndex: spatialIndex,
    presentedNodeIds: presentedNodeIds && typeof presentedNodeIds[Symbol.iterator] === "function" ? new Set(presentedNodeIds) : null,
    tier: resolveRendererVirtualizationTier({
      viewport: _0x1e678f,
      nodeCount: _0x23f08f
    })
  };
}
export function canReuseRendererViewportPreviewCoverage(_0x2ef779, {
  viewport: _0x2ec1c5,
  nodeCount = 0,
  snapshot = {}
} = {}) {
  if (!_0x2ef779?.bounds) {
    return false;
  }
  const _0x17ccde = Math.max(0, Math.trunc(finiteNumber(nodeCount, 0)));
  const rendererVirtualizationTier = resolveRendererVirtualizationTier({
    viewport: _0x2ec1c5,
    nodeCount: _0x17ccde
  });
  if (rendererVirtualizationTier === "default" || _0x2ef779.tier === "default") {
    return false;
  }
  if (Number(_0x2ef779.nodeCount) !== _0x17ccde) {
    return false;
  }
  if (_0x2ef779.nodesRef && _0x2ef779.nodesRef !== snapshot?.nodes) {
    return false;
  }
  if (Object.prototype.hasOwnProperty.call(_0x2ef779, "nodesRev") && _0x2ef779.nodesRev !== finiteRevision(snapshot?._nodesRev)) {
    return false;
  }
  if (Object.prototype.hasOwnProperty.call(_0x2ef779, "nodeGeometryRev") && _0x2ef779.nodeGeometryRev !== finiteRevision(snapshot?._nodeGeometryRev)) {
    return false;
  }
  if (Object.prototype.hasOwnProperty.call(_0x2ef779, "persistRev") && _0x2ef779.persistRev !== finiteRevision(snapshot?._persistRev)) {
    return false;
  }
  if (typeof _0x2ef779.interactionSignature === "string" && _0x2ef779.interactionSignature !== buildInteractionSignature(snapshot)) {
    return false;
  }
  const _0x2e1503 = screenViewportToWorldBounds({
    viewport: _0x2ec1c5,
    containerWidth: _0x2ef779.containerWidth,
    containerHeight: _0x2ef779.containerHeight,
    padding: 0
  });
  if (_0x2ef779.presentedNodeIds instanceof Set) {
    if (!_0x2ef779.spatialIndex) {
      return false;
    }
    const _0x343371 = queryRendererSpatialIndexIds(_0x2ef779.spatialIndex, _0x2e1503);
    for (const _0x21080b of _0x343371) {
      if (!_0x2ef779.presentedNodeIds.has(_0x21080b)) {
        return false;
      }
    }
    return true;
  }
  return containsBounds(_0x2ef779.bounds, _0x2e1503);
}
