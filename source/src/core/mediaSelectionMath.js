export function resolveNormalizedMediaCrop(_0xe785af, _0x15273e, _0x376750) {
  if (!_0xe785af) {
    return {
      x: 0,
      y: 0,
      width: _0x15273e,
      height: _0x376750
    };
  }
  const {
    x: x,
    y: y,
    width: width,
    height: height
  } = _0xe785af;
  if (![x, y, width, height].every(Number.isFinite) || x < 0 || y < 0 || width <= 0 || height <= 0 || x + width > 1.000001 || y + height > 1.000001) {
    throw new Error("裁剪范围无效");
  }
  const _0xd805ca = Math.min(_0x15273e - 1, Math.floor(x * _0x15273e));
  const _0x450d6b = Math.min(_0x376750 - 1, Math.floor(y * _0x376750));
  return {
    x: _0xd805ca,
    y: _0x450d6b,
    width: Math.max(1, Math.min(_0x15273e - _0xd805ca, Math.round(width * _0x15273e))),
    height: Math.max(1, Math.min(_0x376750 - _0x450d6b, Math.round(height * _0x376750)))
  };
}
export function normalizedMediaDragRect(node, _0x58e833, _0x34a67e) {
  const _0x5d0f96 = _0x256ffb => Math.min(1, Math.max(0, _0x256ffb));
  const _0x16d737 = {
    x: _0x5d0f96((_0x58e833.x - node.left) / node.width),
    y: _0x5d0f96((_0x58e833.y - node.top) / node.height)
  };
  const _0x8ee57a = {
    x: _0x5d0f96((_0x34a67e.x - node.left) / node.width),
    y: _0x5d0f96((_0x34a67e.y - node.top) / node.height)
  };
  return {
    x: Math.min(_0x16d737.x, _0x8ee57a.x),
    y: Math.min(_0x16d737.y, _0x8ee57a.y),
    width: Math.abs(_0x16d737.x - _0x8ee57a.x),
    height: Math.abs(_0x16d737.y - _0x8ee57a.y)
  };
}
