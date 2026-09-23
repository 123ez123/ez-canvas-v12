function toPositiveFinite(_0x27f2f0) {
  const _0x4c2740 = Number(_0x27f2f0);
  if (Number.isFinite(_0x4c2740) && _0x4c2740 > 0) {
    return _0x4c2740;
  } else {
    return 0;
  }
}
function normalizeRect(node) {
  if (!node) {
    return null;
  }
  const _0x1b9d77 = Number(node.left);
  const _0x11bfcf = Number(node.top);
  const _0xc75587 = toPositiveFinite(node.width);
  const _0x2569b5 = toPositiveFinite(node.height);
  if (!Number.isFinite(_0x1b9d77) || !Number.isFinite(_0x11bfcf) || !_0xc75587 || !_0x2569b5) {
    return null;
  }
  return {
    left: _0x1b9d77,
    top: _0x11bfcf,
    width: _0xc75587,
    height: _0x2569b5
  };
}
function buildVideoProjection(_0x32c785) {
  const rect = normalizeRect(_0x32c785?.rect);
  const _0x3346af = toPositiveFinite(_0x32c785?.elementWidth);
  const _0x4d0285 = toPositiveFinite(_0x32c785?.elementHeight);
  const _0x3b2bdd = toPositiveFinite(_0x32c785?.mediaWidth);
  const _0x39d697 = toPositiveFinite(_0x32c785?.mediaHeight);
  if (!rect || !_0x3346af || !_0x4d0285 || !_0x3b2bdd || !_0x39d697) {
    return null;
  }
  const _0x341846 = _0x32c785?.objectFit === "cover" ? "cover" : "contain";
  const _0x2cc4dd = _0x341846 === "cover" ? Math.max(_0x3346af / _0x3b2bdd, _0x4d0285 / _0x39d697) : Math.min(_0x3346af / _0x3b2bdd, _0x4d0285 / _0x39d697);
  const _0x31a33c = rect.width / _0x3346af;
  const _0x3f9e4d = rect.height / _0x4d0285;
  if (!Number.isFinite(_0x2cc4dd) || _0x2cc4dd <= 0 || !Number.isFinite(_0x31a33c) || _0x31a33c <= 0 || !Number.isFinite(_0x3f9e4d) || _0x3f9e4d <= 0) {
    return null;
  }
  const _0x1d6c08 = _0x3b2bdd * _0x2cc4dd;
  const _0xf4a36b = _0x39d697 * _0x2cc4dd;
  return Object.freeze({
    rect: rect,
    ew: _0x3346af,
    eh: _0x4d0285,
    vw: _0x3b2bdd,
    vh: _0x39d697,
    fit: _0x341846,
    scale: _0x2cc4dd,
    dw: _0x1d6c08,
    dh: _0xf4a36b,
    ox: (_0x3346af - _0x1d6c08) / 2,
    oy: (_0x4d0285 - _0xf4a36b) / 2,
    sx: _0x31a33c,
    sy: _0x3f9e4d
  });
}
function buildLayerProjection(node) {
  const rect = normalizeRect(node?.rect);
  const _0x476bb3 = toPositiveFinite(node?.width);
  const _0x301c74 = toPositiveFinite(node?.height);
  if (!rect || !_0x476bb3 || !_0x301c74) {
    return null;
  }
  const _0x4bf444 = rect.width / _0x476bb3;
  const _0xe54f86 = rect.height / _0x301c74;
  if (!Number.isFinite(_0x4bf444) || _0x4bf444 <= 0 || !Number.isFinite(_0xe54f86) || _0xe54f86 <= 0) {
    return null;
  }
  return Object.freeze({
    rect: rect,
    lw: _0x476bb3,
    lh: _0x301c74,
    sx: _0x4bf444,
    sy: _0xe54f86
  });
}
function clampNormalized(_0x26b10f) {
  return Math.max(0, Math.min(1, Number(_0x26b10f) || 0));
}
export function createVideoKeyingProjection({
  video: _0xd9120f,
  layer = null
} = {}) {
  const videoProjection = buildVideoProjection(_0xd9120f);
  if (!videoProjection) {
    return null;
  }
  const layerProjection = buildLayerProjection(layer);
  const _0x5b9a11 = (_0x3d91ea, _0x3c6208) => {
    const _0x1c5d32 = (Number(_0x3d91ea) - videoProjection.rect.left) / videoProjection.sx;
    const _0x357e5c = (Number(_0x3c6208) - videoProjection.rect.top) / videoProjection.sy;
    if (!Number.isFinite(_0x1c5d32) || !Number.isFinite(_0x357e5c)) {
      return null;
    }
    if (videoProjection.fit !== "cover" && (_0x1c5d32 < videoProjection.ox || _0x1c5d32 > videoProjection.ox + videoProjection.dw || _0x357e5c < videoProjection.oy || _0x357e5c > videoProjection.oy + videoProjection.dh)) {
      return null;
    }
    const _0x117077 = (_0x1c5d32 - videoProjection.ox) / videoProjection.scale;
    const _0x198313 = (_0x357e5c - videoProjection.oy) / videoProjection.scale;
    if (!Number.isFinite(_0x117077) || !Number.isFinite(_0x198313)) {
      return null;
    }
    return {
      nx: clampNormalized(_0x117077 / videoProjection.vw),
      ny: clampNormalized(_0x198313 / videoProjection.vh),
      videoProjection: videoProjection
    };
  };
  const _0x55da35 = (_0x4cbdcc, _0x37d6b1) => {
    if (!layerProjection) {
      return null;
    }
    const _0x3e86a9 = videoProjection.ox + clampNormalized(_0x4cbdcc) * videoProjection.vw * videoProjection.scale;
    const _0x38f375 = videoProjection.oy + clampNormalized(_0x37d6b1) * videoProjection.vh * videoProjection.scale;
    const _0x397176 = videoProjection.rect.left + _0x3e86a9 * videoProjection.sx;
    const _0x44c7e5 = videoProjection.rect.top + _0x38f375 * videoProjection.sy;
    const _0x29c1f3 = (_0x397176 - layerProjection.rect.left) / layerProjection.sx;
    const _0x4068e3 = (_0x44c7e5 - layerProjection.rect.top) / layerProjection.sy;
    if (!Number.isFinite(_0x29c1f3) || !Number.isFinite(_0x4068e3)) {
      return null;
    }
    return {
      x: _0x29c1f3,
      y: _0x4068e3
    };
  };
  const _0x13017e = () => {
    const _0x55fdc7 = _0x55da35(0, 0);
    const _0x237d1b = _0x55da35(1, 1);
    if (!_0x55fdc7 || !_0x237d1b) {
      return null;
    }
    return {
      x: _0x55fdc7.x,
      y: _0x55fdc7.y,
      width: Math.max(1, _0x237d1b.x - _0x55fdc7.x),
      height: Math.max(1, _0x237d1b.y - _0x55fdc7.y)
    };
  };
  return Object.freeze({
    video: videoProjection,
    layer: layerProjection,
    pickClientPoint: _0x5b9a11,
    normalizedToLayerPoint: _0x55da35,
    getVideoRectInLayer: _0x13017e
  });
}
function readObjectFit(_0x3ab5c0) {
  const defaultView = _0x3ab5c0?.ownerDocument?.defaultView || globalThis.window;
  return defaultView?.getComputedStyle?.(_0x3ab5c0)?.objectFit || "contain";
}
export function measureVideoKeyingProjection({
  videoElement: element_50bc32,
  layerElement = null
} = {}) {
  if (!element_50bc32?.getBoundingClientRect) {
    return null;
  }
  const _0x2dd022 = layerElement?.getBoundingClientRect ? {
    rect: layerElement.getBoundingClientRect(),
    width: Number(layerElement.offsetWidth) || Number(layerElement.clientWidth),
    height: Number(layerElement.offsetHeight) || Number(layerElement.clientHeight)
  } : null;
  return createVideoKeyingProjection({
    video: {
      rect: element_50bc32.getBoundingClientRect(),
      elementWidth: element_50bc32.offsetWidth,
      elementHeight: element_50bc32.offsetHeight,
      mediaWidth: element_50bc32.videoWidth,
      mediaHeight: element_50bc32.videoHeight,
      objectFit: readObjectFit(element_50bc32)
    },
    layer: _0x2dd022
  });
}
