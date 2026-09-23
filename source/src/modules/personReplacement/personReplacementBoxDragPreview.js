export function applyManualBoxPreview(_0x266677, node) {
  _0x266677?.style?.setProperty?.("--box-x", node.x * 100 + "%");
  _0x266677?.style?.setProperty?.("--box-y", node.y * 100 + "%");
  _0x266677?.style?.setProperty?.("--box-width", node.width * 100 + "%");
  _0x266677?.style?.setProperty?.("--box-height", node.height * 100 + "%");
}
export function getPersonReplacementBoxDragDistance(event, _0x55d69b) {
  const _0x2d7cba = Number(event?.clientX);
  const _0x2d61d1 = Number(event?.clientY);
  if (Number.isFinite(_0x2d7cba) && Number.isFinite(_0x2d61d1)) {
    return Math.hypot(_0x2d7cba - _0x55d69b.startClientX, _0x2d61d1 - _0x55d69b.startClientY);
  } else {
    return 0;
  }
}
export function createPersonReplacementBoxDragPreview({
  getSession: _0x80451f,
  applyPreview: _0xa8faf0,
  threshold: _0x4aa2d6,
  windowObject: _0x11b7c9
}) {
  let _0x2db681 = 0;
  let _0x16f48e = null;
  let _0x3f5620 = null;
  const _0x4650a5 = () => {
    _0x2db681 = 0;
    const _0x187c58 = _0x16f48e;
    const _0x209485 = _0x3f5620;
    _0x16f48e = null;
    _0x3f5620 = null;
    if (_0x187c58 && _0x209485 === _0x80451f()) {
      _0xa8faf0(_0x187c58);
    }
  };
  return {
    schedule(event) {
      const _0xabf69b = _0x80451f();
      if (!_0xabf69b) {
        return;
      }
      _0x16f48e = {
        clientX: event.clientX,
        clientY: event.clientY
      };
      _0x3f5620 = _0xabf69b;
      if (getPersonReplacementBoxDragDistance(event, _0xabf69b) >= _0x4aa2d6) {
        _0xabf69b.hasDragged = true;
      }
      if (_0x2db681) {
        return;
      }
      if (typeof _0x11b7c9?.requestAnimationFrame === "function") {
        _0x2db681 = _0x11b7c9.requestAnimationFrame(_0x4650a5);
      } else {
        _0x4650a5();
      }
    },
    cancel() {
      if (_0x2db681) {
        _0x11b7c9?.cancelAnimationFrame?.(_0x2db681);
      }
      _0x2db681 = 0;
      _0x16f48e = null;
      _0x3f5620 = null;
    }
  };
}
