export function createRendererRasterPaintSurface(node, {
  createBackingCanvas = (_0x184a52, _0x6a74f6) => typeof globalThis.OffscreenCanvas === "function" ? new globalThis.OffscreenCanvas(_0x184a52, _0x6a74f6) : null
} = {}) {
  const _0x5d262e = node.getContext?.("2d", {
    alpha: true
  }) || null;
  let _0x433644 = null;
  let _0x4d72e2 = _0x5d262e;
  if (_0x5d262e) {
    try {
      const backingCanvas = createBackingCanvas(Math.max(1, node.width), Math.max(1, node.height));
      const _0x35e024 = backingCanvas?.getContext?.("2d", {
        alpha: true
      });
      if (_0x35e024) {
        _0x433644 = backingCanvas;
        _0x4d72e2 = _0x35e024;
      }
    } catch {}
  }
  return {
    context: _0x4d72e2,
    resize(_0x147ad4, _0x6d483) {
      if (node.width !== _0x147ad4) {
        node.width = _0x147ad4;
      }
      if (node.height !== _0x6d483) {
        node.height = _0x6d483;
      }
      if (_0x433644) {
        if (_0x433644.width !== _0x147ad4) {
          _0x433644.width = _0x147ad4;
        }
        if (_0x433644.height !== _0x6d483) {
          _0x433644.height = _0x6d483;
        }
      }
    },
    present() {
      if (!_0x433644) {
        return;
      }
      _0x5d262e.globalCompositeOperation = "copy";
      _0x5d262e.imageSmoothingEnabled = false;
      _0x5d262e.drawImage(_0x433644, 0, 0);
    },
    release() {
      if (_0x433644) {
        _0x433644.width = 1;
        _0x433644.height = 1;
      }
    }
  };
}
