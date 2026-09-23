const GRID_DOT_WORLD_SPACING = 22;
const MIN_GRID_DOT_SCREEN_SPACING = 18;
const GRID_DOTS_HIDE_AT_ZOOM = 0.25;
const GRID_DOTS_EMPHASIZE_AT_ZOOM = 1.5;
function toFiniteNumber(_0x490f60, _0x285235) {
  const _0x1e86c4 = Number(_0x490f60);
  if (Number.isFinite(_0x1e86c4)) {
    return _0x1e86c4;
  } else {
    return _0x285235;
  }
}
function resolveScreenSpacing(_0x1e8f8e) {
  let _0x3ce10f = GRID_DOT_WORLD_SPACING * _0x1e8f8e;
  while (_0x3ce10f < MIN_GRID_DOT_SCREEN_SPACING) {
    _0x3ce10f *= 2;
  }
  return _0x3ce10f;
}
export function syncViewportGridDots(_0x1160ff, _0x1659c1 = {}) {
  const parentElement = _0x1160ff?.parentElement;
  if (!parentElement?.style?.setProperty) {
    return false;
  }
  const _0x1ac9db = toFiniteNumber(_0x1659c1.x, 0);
  const _0x3c777f = toFiniteNumber(_0x1659c1.y, 0);
  const _0x46d5e8 = toFiniteNumber(_0x1659c1.zoom, 1);
  const _0x4a9e37 = _0x46d5e8 > 0 ? _0x46d5e8 : 1;
  const _0x3a6d5b = _0x1ac9db + "|" + _0x3c777f + "|" + _0x4a9e37;
  if (parentElement._lastGridDotsViewport === _0x3a6d5b) {
    return false;
  }
  const screenSpacing = resolveScreenSpacing(_0x4a9e37);
  const _0xa28b38 = _0x1ac9db + "px " + _0x3c777f + "px";
  const _0x5659e3 = screenSpacing + "px " + screenSpacing + "px";
  const _0x41cde7 = _0x4a9e37 <= GRID_DOTS_HIDE_AT_ZOOM;
  const _0x277825 = _0x4a9e37 >= GRID_DOTS_EMPHASIZE_AT_ZOOM;
  if (parentElement._lastGridDotsPosition !== _0xa28b38) {
    parentElement.style.setProperty("background-position", _0xa28b38);
    parentElement._lastGridDotsPosition = _0xa28b38;
  }
  if (parentElement._lastGridDotsSize !== _0x5659e3) {
    parentElement.style.setProperty("background-size", _0x5659e3);
    parentElement._lastGridDotsSize = _0x5659e3;
  }
  if (parentElement._lastGridDotsHidden !== _0x41cde7) {
    parentElement.classList?.toggle?.("is-grid-dots-hidden-by-zoom", _0x41cde7);
    parentElement._lastGridDotsHidden = _0x41cde7;
  }
  if (parentElement._lastGridDotsEmphasized !== _0x277825) {
    parentElement.classList?.toggle?.("is-grid-dots-emphasized", _0x277825);
    parentElement._lastGridDotsEmphasized = _0x277825;
  }
  parentElement._lastGridDotsViewport = _0x3a6d5b;
  return true;
}
