const BACKGROUND_NODE_LIMIT = 520;
const MEDIA_LIMIT = 520;
const LOW_ZOOM_THRESHOLD = 0.45;
const LOW_ZOOM_MEDIA_LIMIT = 128;
const VERY_LOW_ZOOM_THRESHOLD = 0.32;
const VERY_LOW_ZOOM_MEDIA_LIMIT = 96;
const BUSY_LOW_ZOOM_MEDIA_LIMIT = 32;
const REFERENCE_VIEWPORT_AREA = 1382400;
const SCALED_MEDIA_LIMIT_MAX = 240;
const MEDIUM_PREFETCH_MIN = 180;
const MEDIUM_PREFETCH_MAX = 260;
const MEDIUM_PREFETCH_MEDIA_LIMIT = 32;
const NON_MEDIA_LIMIT = 48;
const LOW_PRIORITY_IMMEDIATE_SRC_LIMIT = 24;
const LOW_PRIORITY_LARGE_IMMEDIATE_SRC_LIMIT = 12;
const NORMAL_IMMEDIATE_SRC_LIMIT = 32;
const NODE_CREATE_IMMEDIATE_LIMIT = 8;
const REQUIRED_NODE_CREATE_IMMEDIATE_LIMIT = 16;
const POOLED_NODE_CREATE_IMMEDIATE_LIMIT = 32;
const NODE_CREATE_BATCH_SIZE = 8;
const LARGE_CANDIDATE_COUNT = 180;
const HUGE_CANDIDATE_COUNT = 360;
const LARGE_NODE_CREATE_IMMEDIATE_LIMIT = 8;
const HUGE_NODE_CREATE_IMMEDIATE_LIMIT = 8;
const LARGE_NODE_CREATE_BATCH_SIZE = 8;
const HUGE_NODE_CREATE_BATCH_SIZE = 8;
const BUSY_IMMEDIATE_SRC_LIMIT = 16;
const BUSY_MOTION_AHEAD_MEDIA_LIMIT = 6;
const VIDEO_IMMEDIATE_SRC_LIMIT = 16;
const LARGE_VIDEO_IMMEDIATE_SRC_LIMIT = 10;
const HUGE_VIDEO_IMMEDIATE_SRC_LIMIT = 8;
const BUSY_VIDEO_IMMEDIATE_SRC_LIMIT = 2;
const DENSE_INITIAL_IMMEDIATE_SRC_LIMIT = 2;
const DENSE_INITIAL_VIDEO_IMMEDIATE_SRC_LIMIT = 1;
const MOTION_LOOKAHEAD_FACTOR = 1.5;
const MOTION_AHEAD_PADDING = 320;
const VIDEO_EDGE_PREFETCH_PADDING = 240;
const LOW_ZOOM_EDGE_PREFETCH_MIN_ZOOM = 0.38;
const LOW_ZOOM_EDGE_PREFETCH_PADDING = 720;
function normalizeViewport(_0x18fd8a = {}) {
  const _0x565468 = Number(_0x18fd8a?.zoom);
  return {
    x: Number.isFinite(Number(_0x18fd8a?.x)) ? Number(_0x18fd8a.x) : 0,
    y: Number.isFinite(Number(_0x18fd8a?.y)) ? Number(_0x18fd8a.y) : 0,
    zoom: Number.isFinite(_0x565468) && _0x565468 > 0 ? _0x565468 : 1
  };
}
function resolveRequiredImmediateCreateLimit(_0x4e65ae = {}) {
  const _0x330a5a = Math.trunc(Number(_0x4e65ae.requiredImmediateCreateLimit));
  if (!Number.isFinite(_0x330a5a)) {
    return NODE_CREATE_IMMEDIATE_LIMIT;
  }
  const _0x49fde5 = Math.max(NODE_CREATE_IMMEDIATE_LIMIT, Math.min(_0x330a5a, REQUIRED_NODE_CREATE_IMMEDIATE_LIMIT));
  const _0x427cb6 = Math.max(0, Math.trunc(Number(_0x4e65ae.availablePreviewNodePoolSize) || 0));
  return Math.min(POOLED_NODE_CREATE_IMMEDIATE_LIMIT, _0x49fde5 + _0x427cb6);
}
function getViewportContainerSize(_0x2c967a = {}) {
  return {
    width: Math.max(1, Number(_0x2c967a.containerWidth ?? _0x2c967a.containerW) || (typeof window !== "undefined" ? Number(window.innerWidth) : 0) || 1600),
    height: Math.max(1, Number(_0x2c967a.containerHeight ?? _0x2c967a.containerH) || (typeof window !== "undefined" ? Number(window.innerHeight) : 0) || 900)
  };
}
function getViewportWorldRect(_0x4b50f8 = {}) {
  const viewport = normalizeViewport(_0x4b50f8.viewport);
  const {
    width: width,
    height: height
  } = getViewportContainerSize(_0x4b50f8);
  return {
    left: (0 - viewport.x) / viewport.zoom,
    top: (0 - viewport.y) / viewport.zoom,
    right: (width - viewport.x) / viewport.zoom,
    bottom: (height - viewport.y) / viewport.zoom
  };
}
function getViewportWorldCenter(_0x5876c7 = {}) {
  const viewport = normalizeViewport(_0x5876c7.viewport);
  const {
    width: width,
    height: height
  } = getViewportContainerSize(_0x5876c7);
  return {
    x: ((0 - viewport.x) / viewport.zoom + (width - viewport.x) / viewport.zoom) / 2,
    y: ((0 - viewport.y) / viewport.zoom + (height - viewport.y) / viewport.zoom) / 2
  };
}
function getPreviewDistanceSq(node, _0x28db05) {
  if (!node || !_0x28db05) {
    return 0;
  }
  const _0x5f27ef = node.x + node.width / 2 - _0x28db05.x;
  const _0x345f1b = node.y + node.height / 2 - _0x28db05.y;
  return _0x5f27ef * _0x5f27ef + _0x345f1b * _0x345f1b;
}
function getMotionAdjustedPreviewDistanceSq(_0x59dd01, _0x1df08e, _0x539245 = {}) {
  const center = _0x1df08e || _0x539245?.previewMotion?.center;
  if (!_0x59dd01 || !center) {
    return getPreviewDistanceSq(_0x59dd01, center);
  }
  const previewMotion = _0x539245?.previewMotion;
  if (!previewMotion?.active) {
    return getPreviewDistanceSq(_0x59dd01, center);
  }
  const _0x5e85ab = {
    x: center.x + previewMotion.dx * MOTION_LOOKAHEAD_FACTOR,
    y: center.y + previewMotion.dy * MOTION_LOOKAHEAD_FACTOR
  };
  return getPreviewDistanceSq(_0x59dd01, _0x5e85ab);
}
function getPreviewViewportDistanceSq(node, _0x17ea4 = {}) {
  if (!node) {
    return 0;
  }
  const viewportWorldRect = getViewportWorldRect(_0x17ea4);
  const _0x38d425 = Number(node.x) || 0;
  const _0xddf667 = Number(node.y) || 0;
  const _0xd7a087 = _0x38d425 + Math.max(1, Number(node.width) || 0);
  const _0x2e1cf5 = _0xddf667 + Math.max(1, Number(node.height) || 0);
  const _0xde62d9 = _0xd7a087 < viewportWorldRect.left ? viewportWorldRect.left - _0xd7a087 : _0x38d425 > viewportWorldRect.right ? _0x38d425 - viewportWorldRect.right : 0;
  const _0x574def = _0x2e1cf5 < viewportWorldRect.top ? viewportWorldRect.top - _0x2e1cf5 : _0xddf667 > viewportWorldRect.bottom ? _0xddf667 - viewportWorldRect.bottom : 0;
  return _0xde62d9 * _0xde62d9 + _0x574def * _0x574def;
}
function getMotionAheadViewportOptions(_0x1ae960 = {}) {
  const previewMotion = _0x1ae960?.previewMotion;
  if (!previewMotion?.active) {
    return null;
  }
  const viewport = normalizeViewport(_0x1ae960.viewport);
  return {
    ..._0x1ae960,
    viewport: {
      ...viewport,
      x: viewport.x - previewMotion.dx * viewport.zoom * MOTION_LOOKAHEAD_FACTOR,
      y: viewport.y - previewMotion.dy * viewport.zoom * MOTION_LOOKAHEAD_FACTOR
    }
  };
}
function getPreviewMediaPriorityDistanceSq(_0xa76994, _0x35eff2, _0x385294 = {}) {
  if (isRendererFastPreviewGeometryVisible(_0xa76994, _0x385294)) {
    return getMotionAdjustedPreviewDistanceSq(_0xa76994, _0x35eff2 || getViewportWorldCenter(_0x385294), _0x385294);
  }
  const _0x3a9032 = Number(_0x385294?.viewport?.zoom);
  const isFinite = _0x385294?.viewportBusy === true || Number.isFinite(_0x3a9032) && _0x3a9032 <= LOW_ZOOM_THRESHOLD;
  if (!isFinite) {
    return getMotionAdjustedPreviewDistanceSq(_0xa76994, _0x35eff2, _0x385294);
  }
  const motionAheadViewportOptions = getMotionAheadViewportOptions(_0x385294);
  return getPreviewViewportDistanceSq(_0xa76994, motionAheadViewportOptions || _0x385294);
}
export function isRendererFastPreviewGeometryVisible(node, _0x2a7c0e = {}, _0x4849c8 = 0) {
  if (!node) {
    return false;
  }
  const viewport = normalizeViewport(_0x2a7c0e.viewport);
  const {
    width: width,
    height: height
  } = getViewportContainerSize(_0x2a7c0e);
  const _0x220232 = node.x * viewport.zoom + viewport.x;
  const _0x452137 = node.y * viewport.zoom + viewport.y;
  const _0x4d3e6d = node.width * viewport.zoom;
  const _0x255cfc = node.height * viewport.zoom;
  const _0x31064c = Math.max(0, Number(_0x4849c8) || 0);
  return _0x220232 + _0x4d3e6d > -_0x31064c && _0x220232 < width + _0x31064c && _0x452137 + _0x255cfc > -_0x31064c && _0x452137 < height + _0x31064c;
}
function isGeometryMotionAhead(_0x3cad76, _0x4563fa = {}) {
  const motionAheadViewportOptions = getMotionAheadViewportOptions(_0x4563fa);
  return !!motionAheadViewportOptions && !!isRendererFastPreviewGeometryVisible(_0x3cad76, motionAheadViewportOptions, MOTION_AHEAD_PADDING);
}
function isGeometryInMotionDirection(node, _0x172c0b = {}) {
  const previewMotion = _0x172c0b?.previewMotion;
  if (!node || !previewMotion?.active) {
    return false;
  }
  const viewportWorldRect = getViewportWorldRect(_0x172c0b);
  const _0x1cdac0 = (Number(node.x) || 0) + Math.max(1, Number(node.width) || 0) / 2;
  const _0x34684d = (Number(node.y) || 0) + Math.max(1, Number(node.height) || 0) / 2;
  if (Math.abs(previewMotion.dx) >= Math.abs(previewMotion.dy)) {
    if (previewMotion.dx >= 0) {
      return _0x1cdac0 > viewportWorldRect.right;
    } else {
      return _0x1cdac0 < viewportWorldRect.left;
    }
  }
  if (previewMotion.dy >= 0) {
    return _0x34684d > viewportWorldRect.bottom;
  } else {
    return _0x34684d < viewportWorldRect.top;
  }
}
function isGeometryAtMotionFront(_0x4bea34, _0xdd9d71 = {}) {
  return isGeometryInMotionDirection(_0x4bea34, _0xdd9d71) && isRendererFastPreviewGeometryVisible(_0x4bea34, _0xdd9d71, MOTION_AHEAD_PADDING);
}
export function selectRendererMotionAheadMediaIds(_0x54ea79, _0x2125cf = {}) {
  return new Set(_0x54ea79.filter(_0xa2b44 => !isRendererFastPreviewGeometryVisible(_0xa2b44.geometry, _0x2125cf) && isRendererFastPreviewMediaReadable(_0xa2b44.geometry, _0x2125cf) && isGeometryAtMotionFront(_0xa2b44.geometry, _0x2125cf)).sort((_0xfb14a1, _0x371d6c) => getPreviewViewportDistanceSq(_0xfb14a1.geometry, _0x2125cf) - getPreviewViewportDistanceSq(_0x371d6c.geometry, _0x2125cf)).slice(0, BUSY_MOTION_AHEAD_MEDIA_LIMIT).map(_0x43b03c => _0x43b03c.nodeId));
}
export function isRendererFastPreviewMediaReadable(node, _0x5c540c = {}) {
  return Math.max(Number(node?.width) || 0, Number(node?.height) || 0) * normalizeViewport(_0x5c540c.viewport).zoom >= 64;
}
function isGeometryAtVideoPrefetchEdge(_0x13e8cd, _0x1d1423 = {}) {
  if (_0x1d1423?.viewportBusy === true) {
    return false;
  }
  return isRendererFastPreviewGeometryVisible(_0x13e8cd, _0x1d1423, VIDEO_EDGE_PREFETCH_PADDING);
}
function isGeometryNearViewport(_0x2966bf, _0x900398 = {}) {
  const _0x7387e6 = Number(_0x900398?.viewport?.zoom);
  if (!Number.isFinite(_0x7387e6) || _0x7387e6 < LOW_ZOOM_EDGE_PREFETCH_MIN_ZOOM || _0x7387e6 > LOW_ZOOM_THRESHOLD) {
    return false;
  }
  return isRendererFastPreviewGeometryVisible(_0x2966bf, _0x900398, LOW_ZOOM_EDGE_PREFETCH_PADDING);
}
function resolveImmediateCreateLimit(_0x17dbb9) {
  if (_0x17dbb9 >= HUGE_CANDIDATE_COUNT) {
    return HUGE_NODE_CREATE_IMMEDIATE_LIMIT;
  }
  if (_0x17dbb9 >= LARGE_CANDIDATE_COUNT) {
    return LARGE_NODE_CREATE_IMMEDIATE_LIMIT;
  }
  return NODE_CREATE_IMMEDIATE_LIMIT;
}
function resolveCreateBatchSize(_0x4ff4f7) {
  if (_0x4ff4f7 >= HUGE_CANDIDATE_COUNT) {
    return HUGE_NODE_CREATE_BATCH_SIZE;
  }
  if (_0x4ff4f7 >= LARGE_CANDIDATE_COUNT) {
    return LARGE_NODE_CREATE_BATCH_SIZE;
  }
  return NODE_CREATE_BATCH_SIZE;
}
function getCandidateUserRank(_0x444b06 = {}) {
  if (_0x444b06.selected || _0x444b06.retained || _0x444b06.continuationPending) {
    return 0;
  }
  if (_0x444b06.visible || _0x444b06.motionFront || _0x444b06.motionAhead) {
    return 1;
  }
  if (_0x444b06.mounted) {
    return 2;
  }
  return 3;
}
function hasCandidateMedia(_0x27bb60 = {}) {
  return _0x27bb60.hasMediaHint === true || Array.isArray(_0x27bb60.sources) && _0x27bb60.sources.length > 0;
}
export function resolveRendererFastPreviewMediaQueuePriority(_0x3a1fe9 = {}, _0x596d38 = {}) {
  const center = _0x596d38?.previewMotion?.center || getViewportWorldCenter(_0x596d38);
  return {
    userRank: getCandidateUserRank(_0x3a1fe9),
    distanceSq: getPreviewMediaPriorityDistanceSq(_0x3a1fe9.geometry, center, _0x596d38),
    order: Number(_0x3a1fe9.order || 0)
  };
}
function shouldPrioritizeMediaOrder(_0xa62d95, _0x525f4a = {}) {
  if (!Array.isArray(_0xa62d95) || _0xa62d95.length === 0) {
    return false;
  }
  const _0x4c3751 = _0xa62d95.filter(_0x171b0e => hasCandidateMedia(_0x171b0e)).length;
  if (_0x4c3751 === 0) {
    return false;
  }
  const _0x50844d = Number(_0x525f4a?.viewport?.zoom);
  const _0x521543 = _0xa62d95.some(_0x5d6045 => _0x5d6045.visible && hasCandidateMedia(_0x5d6045));
  const _0x223ef6 = _0xa62d95.some(_0x1fa816 => !_0x1fa816.visible && hasCandidateMedia(_0x1fa816));
  if (_0x4c3751 > NORMAL_IMMEDIATE_SRC_LIMIT && _0x521543 && _0x223ef6) {
    return true;
  }
  return _0x525f4a.viewportBusy === true || Number.isFinite(_0x50844d) && _0x50844d <= LOW_ZOOM_THRESHOLD;
}
function buildCandidatePriority(_0x2b9397, _0x51d271, _0x54751b) {
  return {
    candidate: _0x2b9397,
    userRank: getCandidateUserRank(_0x2b9397),
    mediaRank: hasCandidateMedia(_0x2b9397) ? 0 : 1,
    distanceSq: getPreviewMediaPriorityDistanceSq(_0x2b9397.geometry, _0x51d271, _0x54751b),
    order: _0x2b9397.order
  };
}
function compareCandidatePriorities(_0x295af2, _0xb78989) {
  if (_0x295af2.userRank !== _0xb78989.userRank) {
    return _0x295af2.userRank - _0xb78989.userRank;
  }
  if (_0x295af2.mediaRank !== _0xb78989.mediaRank) {
    return _0x295af2.mediaRank - _0xb78989.mediaRank;
  }
  if (_0x295af2.distanceSq !== _0xb78989.distanceSq) {
    return _0x295af2.distanceSq - _0xb78989.distanceSq;
  }
  return _0x295af2.order - _0xb78989.order;
}
function orderCandidates(_0x615c95, _0x1e16bc = {}) {
  const _0x2aaa66 = _0x615c95.length > resolveImmediateCreateLimit(_0x615c95.length);
  const shouldPrioritizeMediaOrder2 = shouldPrioritizeMediaOrder(_0x615c95, _0x1e16bc);
  if (!_0x2aaa66 && !shouldPrioritizeMediaOrder2) {
    return _0x615c95;
  }
  const center = _0x1e16bc?.previewMotion?.center || getViewportWorldCenter(_0x1e16bc);
  return _0x615c95.map(_0x4f9b40 => buildCandidatePriority(_0x4f9b40, center, _0x1e16bc)).sort(compareCandidatePriorities).map(({
    candidate: _0x53a776
  }) => _0x53a776);
}
function resolveImmediateMediaSrcLimit(_0x23edce, _0x3b562a, _0x46ea7b = {}) {
  if (_0x46ea7b.deferVisibleMediaSrc === true) {
    return DENSE_INITIAL_IMMEDIATE_SRC_LIMIT;
  }
  if (_0x46ea7b.viewportBusy === true) {
    return BUSY_IMMEDIATE_SRC_LIMIT;
  }
  if (_0x23edce?.lowPriority) {
    if (_0x3b562a >= LARGE_CANDIDATE_COUNT) {
      return LOW_PRIORITY_LARGE_IMMEDIATE_SRC_LIMIT;
    }
    return LOW_PRIORITY_IMMEDIATE_SRC_LIMIT;
  }
  return NORMAL_IMMEDIATE_SRC_LIMIT;
}
function resolveImmediateVideoMediaSrcLimit(_0x43b2a7, _0x1d7076 = {}) {
  if (_0x1d7076.deferVisibleMediaSrc === true) {
    return DENSE_INITIAL_VIDEO_IMMEDIATE_SRC_LIMIT;
  }
  if (_0x1d7076.viewportBusy === true) {
    return BUSY_VIDEO_IMMEDIATE_SRC_LIMIT;
  }
  if (_0x43b2a7 >= HUGE_CANDIDATE_COUNT) {
    return HUGE_VIDEO_IMMEDIATE_SRC_LIMIT;
  }
  if (_0x43b2a7 >= LARGE_CANDIDATE_COUNT) {
    return LARGE_VIDEO_IMMEDIATE_SRC_LIMIT;
  }
  return VIDEO_IMMEDIATE_SRC_LIMIT;
}
function resolveMediaLimit({
  candidateCount: _0xf1b43d,
  isLowZoom: _0x142cf5,
  isVeryLowZoom: _0x49f926,
  options: _0x4940f6,
  suppressNewMedia: _0x3e813f
}) {
  if (_0x3e813f) {
    return 0;
  }
  if (!_0x142cf5) {
    return MEDIA_LIMIT;
  }
  if (_0x4940f6?.viewportBusy === true) {
    return BUSY_LOW_ZOOM_MEDIA_LIMIT;
  }
  const _0x220462 = _0x49f926 ? VERY_LOW_ZOOM_MEDIA_LIMIT : LOW_ZOOM_MEDIA_LIMIT;
  const _0x18a7a5 = Number(_0xf1b43d) || 0;
  const _0x5c6abe = Math.max(1, Number(_0x4940f6.containerWidth ?? _0x4940f6.containerW) || 0);
  const _0x53cfc7 = Math.max(1, Number(_0x4940f6.containerHeight ?? _0x4940f6.containerH) || 0);
  const _0x49a8a3 = _0x5c6abe * _0x53cfc7;
  const _0x2fecae = Number.isFinite(_0x49a8a3) && _0x49a8a3 > 1 ? Math.max(1, _0x49a8a3 / REFERENCE_VIEWPORT_AREA) : 1;
  if (!_0x49f926 && _0x18a7a5 >= MEDIUM_PREFETCH_MIN && _0x18a7a5 <= MEDIUM_PREFETCH_MAX) {
    return Math.min(SCALED_MEDIA_LIMIT_MAX, Math.ceil(MEDIUM_PREFETCH_MEDIA_LIMIT * _0x2fecae), _0x18a7a5);
  }
  if (!Number.isFinite(_0x49a8a3) || _0x49a8a3 <= 1) {
    return _0x220462;
  }
  return Math.min(SCALED_MEDIA_LIMIT_MAX, Math.max(_0x220462, Math.ceil(_0x220462 * _0x2fecae)));
}
function resolveMediaPlan(_0x3c3844, _0x5897af = {}) {
  const _0x47f6e = Number(_0x5897af?.viewport?.zoom);
  const isFinite = Number.isFinite(_0x47f6e) && _0x47f6e <= LOW_ZOOM_THRESHOLD;
  const isFinite2 = Number.isFinite(_0x47f6e) && _0x47f6e <= VERY_LOW_ZOOM_THRESHOLD;
  const _0xb95fac = _0x5897af?.mediaSourceOwnerIds != null && typeof _0x5897af.mediaSourceOwnerIds?.[Symbol.iterator] === "function" ? new Set(Array.from(_0x5897af.mediaSourceOwnerIds, _0x50fc4f => String(_0x50fc4f || "")).filter(Boolean)) : null;
  const _0x17f155 = _0x5897af?.suppressNewMedia === true;
  const mediaLimit = resolveMediaLimit({
    candidateCount: _0x3c3844.length,
    isLowZoom: isFinite,
    isVeryLowZoom: isFinite2,
    options: _0x5897af,
    suppressNewMedia: _0x17f155
  });
  const _0x1f70c3 = _0x3c3844.filter(_0xc8e3d5 => hasCandidateMedia(_0xc8e3d5) && (_0xb95fac === null || _0xb95fac.has(_0xc8e3d5.nodeId) || _0xc8e3d5.fullEligibleVisible || _0xc8e3d5.visible || _0xc8e3d5.motionFront));
  if (!_0x17f155 && _0x1f70c3.length <= mediaLimit) {
    return {
      nodeIdsWithMedia: new Set(_0x1f70c3.map(_0x50ff36 => _0x50ff36.nodeId)),
      explicitMediaSourceOwnerIds: _0xb95fac,
      lowPriority: isFinite,
      prefetchAhead: false
    };
  }
  const center = _0x5897af?.previewMotion?.center;
  const set = new Set(_0x1f70c3.filter(_0x4cf9aa => _0x4cf9aa.fullEligibleVisible || _0x4cf9aa.fullEligibleMotionAhead || _0x4cf9aa.visible || _0x4cf9aa.kind === "video" && _0x4cf9aa.motionFront || _0x4cf9aa.selected || _0x4cf9aa.retained || _0x4cf9aa.mounted).map(_0x28751c => _0x28751c.nodeId));
  if (isFinite && _0x5897af?.viewportBusy === true) {
    _0x1f70c3.filter(_0x1eda56 => !set.has(_0x1eda56.nodeId) && !_0x1eda56.visible && _0x1eda56.motionFront).map(_0x587e77 => ({
      ..._0x587e77,
      distanceSq: getPreviewViewportDistanceSq(_0x587e77.geometry, _0x5897af)
    })).sort((_0x2af9db, _0x12a7e8) => {
      if (_0x2af9db.distanceSq !== _0x12a7e8.distanceSq) {
        return _0x2af9db.distanceSq - _0x12a7e8.distanceSq;
      }
      return _0x2af9db.order - _0x12a7e8.order;
    }).slice(0, BUSY_MOTION_AHEAD_MEDIA_LIMIT).forEach(_0x3c50f3 => set.add(_0x3c50f3.nodeId));
  }
  const _0xd54bbd = isFinite && _0x5897af?.viewportBusy === true && set.size > 0;
  const _0x198f2f = _0xd54bbd ? 0 : Math.max(0, mediaLimit - set.size);
  const _0x1341a6 = _0x1f70c3.filter(_0x5dc16e => !set.has(_0x5dc16e.nodeId)).map(_0x2d867e => ({
    ..._0x2d867e,
    priorityRank: _0x2d867e.mounted ? 0 : 1,
    distanceSq: getPreviewMediaPriorityDistanceSq(_0x2d867e.geometry, center, _0x5897af)
  })).sort((_0x127a84, _0x582f83) => {
    if (_0x127a84.priorityRank !== _0x582f83.priorityRank) {
      return _0x127a84.priorityRank - _0x582f83.priorityRank;
    }
    if (_0x127a84.distanceSq !== _0x582f83.distanceSq) {
      return _0x127a84.distanceSq - _0x582f83.distanceSq;
    }
    return _0x127a84.order - _0x582f83.order;
  }).slice(0, _0x198f2f);
  return {
    nodeIdsWithMedia: new Set([...set, ..._0x1341a6.map(_0x946ffa => _0x946ffa.nodeId)]),
    explicitMediaSourceOwnerIds: _0xb95fac,
    lowPriority: isFinite,
    prefetchAhead: false
  };
}
function isRequiredCandidate(_0x433bd4) {
  return !!_0x433bd4.fullEligibleVisible || !!_0x433bd4.fullEligibleMotionAhead || !!_0x433bd4.motionFront || !!_0x433bd4.visible || !!_0x433bd4.selected || !!_0x433bd4.retained || !!_0x433bd4.continuationPending || !!_0x433bd4.mounted;
}
function isRequiredImmediateCandidate(_0xe0a62c) {
  return !!_0xe0a62c.fullEligibleVisible || !!_0xe0a62c.fullEligibleMotionAhead || !!_0xe0a62c.motionFront || !!_0xe0a62c.visible || !!_0xe0a62c.selected || !!_0xe0a62c.retained || !!_0xe0a62c.continuationPending;
}
function classifyCandidates(_0x216c59, _0x2d871c) {
  const _0x1e0c57 = [];
  const _0x183d73 = [];
  let _0x3524ea = NON_MEDIA_LIMIT;
  let _0x3d4e31 = 0;
  for (const _0x1ad4b8 of _0x216c59) {
    if (!_0x1ad4b8) {
      continue;
    }
    const geometry = _0x1ad4b8.geometry;
    const isGeometryMotionAhead2 = isGeometryMotionAhead(geometry, _0x2d871c);
    const isGeometryAtMotionFront2 = isGeometryAtMotionFront(geometry, _0x2d871c) || _0x1ad4b8.kind === "video" && isGeometryAtVideoPrefetchEdge(geometry, _0x2d871c);
    const _0x2d926d = _0x1ad4b8;
    _0x2d926d.fullEligibleMotionAhead = _0x1ad4b8.fullEligiblePreview && isGeometryMotionAhead2;
    _0x2d926d.motionAhead = isGeometryMotionAhead2;
    _0x2d926d.motionFront = isGeometryAtMotionFront2;
    _0x2d926d.nearViewport = isGeometryNearViewport(geometry, _0x2d871c);
    _0x2d926d.visible = isRendererFastPreviewGeometryVisible(geometry, _0x2d871c);
    _0x2d926d.order = _0x3d4e31;
    _0x3d4e31 += 1;
    if (isRequiredCandidate(_0x2d926d)) {
      _0x1e0c57.push(_0x2d926d);
    } else if (_0x183d73.length < BACKGROUND_NODE_LIMIT) {
      if (_0x1ad4b8.kind !== "image" && _0x1ad4b8.kind !== "video") {
        if (_0x3524ea <= 0) {
          continue;
        }
        _0x3524ea -= 1;
      }
      _0x183d73.push(_0x2d926d);
    }
  }
  const _0x452371 = Math.max(0, BACKGROUND_NODE_LIMIT - _0x1e0c57.length);
  return [..._0x1e0c57, ..._0x183d73.slice(0, _0x452371)];
}
export function planRendererFastPreviewAdmission({
  candidateSeeds = [],
  existingPreviewNodeIds = null,
  options = {}
} = {}) {
  const _0x49db92 = orderCandidates(classifyCandidates(Array.isArray(candidateSeeds) ? candidateSeeds : Array.from(candidateSeeds), options), options);
  const mediaPlan = resolveMediaPlan(_0x49db92, options);
  const _0x5c6fd7 = _0x3dacc6 => existingPreviewNodeIds?.has?.(_0x3dacc6) === true;
  const _0x2c56d0 = _0x49db92.reduce((_0x5ac929, _0x52a11c) => !_0x5c6fd7(_0x52a11c.nodeId) && isRequiredImmediateCandidate(_0x52a11c) ? _0x5ac929 + 1 : _0x5ac929, 0);
  let _0x14d735 = Math.max(resolveImmediateCreateLimit(_0x49db92.length), Math.min(_0x2c56d0, resolveRequiredImmediateCreateLimit(options)));
  const _0x219ef3 = [];
  const _0x5b0b73 = [];
  for (const _0x36bccb of _0x49db92) {
    const _0x18b001 = _0x5c6fd7(_0x36bccb.nodeId);
    if (!_0x18b001 && _0x14d735 <= 0) {
      _0x5b0b73.push(_0x36bccb);
      continue;
    }
    if (!_0x18b001) {
      _0x14d735 -= 1;
    }
    _0x219ef3.push(_0x36bccb);
  }
  const _0x5bf457 = options.deferVisibleMediaSrc === true;
  return {
    candidates: _0x49db92,
    createBatchSize: resolveCreateBatchSize(_0x49db92.length),
    deferredCandidates: _0x5b0b73,
    immediateCandidates: _0x219ef3,
    immediateMediaSrcLimit: resolveImmediateMediaSrcLimit(mediaPlan, _0x49db92.length, options),
    immediateVideoMediaSrcLimit: resolveImmediateVideoMediaSrcLimit(_0x49db92.length, options),
    mediaSrcBatchLimit: _0x5bf457 ? DENSE_INITIAL_IMMEDIATE_SRC_LIMIT : null,
    videoMediaSrcBatchLimit: _0x5bf457 ? DENSE_INITIAL_VIDEO_IMMEDIATE_SRC_LIMIT : null,
    liveIds: new Set(_0x49db92.map(_0x50eb3a => _0x50eb3a.nodeId)),
    mediaPlan: mediaPlan,
    visibleMediaCandidateCount: _0x49db92.filter(_0x4a27ed => (_0x4a27ed.fullEligibleVisible || _0x4a27ed.visible) && hasCandidateMedia(_0x4a27ed)).length
  };
}
