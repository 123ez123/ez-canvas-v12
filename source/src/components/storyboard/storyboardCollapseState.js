export function calculateStoryboardDimsByAspect(_0x454cd, _0x28b389) {
  const _0x3dacc5 = String(_0x28b389 || "1:1").split(":").map(Number);
  const _0x4f69da = _0x3dacc5[0];
  const _0x34b0d3 = _0x3dacc5[1];
  const width = _0x454cd?.width || 800;
  return {
    w: width,
    h: Math.round(width * (_0x34b0d3 / _0x4f69da))
  };
}
export function buildStoryboardCollapsePatch(node, _0x31553f) {
  const _0x3e688a = {
    isCollapsed: !!_0x31553f
  };
  if (_0x31553f) {
    const aspectRatio = node?.aspectRatio || "1:1";
    const _0x3e998f = aspectRatio.split(":").map(Number);
    const _0x195d00 = _0x3e998f[0];
    const _0x32cb64 = _0x3e998f[1];
    const _0x6c3036 = _0x195d00 / _0x32cb64;
    let _0xd34026;
    let _0xa8bdd3;
    if (_0x6c3036 >= 1) {
      _0xa8bdd3 = 300;
      _0xd34026 = Math.round(_0xa8bdd3 * _0x6c3036);
    } else {
      _0xd34026 = 300;
      _0xa8bdd3 = Math.round(_0xd34026 / _0x6c3036);
    }
    _0x3e688a._originalWidth = node?.width;
    _0x3e688a._originalHeight = node?.height;
    _0x3e688a.width = _0xd34026;
    _0x3e688a.height = _0xa8bdd3;
    return _0x3e688a;
  }
  if (node?._originalWidth && node?._originalHeight) {
    _0x3e688a.width = node._originalWidth;
    _0x3e688a.height = node._originalHeight;
  }
  return _0x3e688a;
}
