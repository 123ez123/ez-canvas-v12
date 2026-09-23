function normalizeOverrideSize(node) {
  const _0x55d5cb = Number(node?.width);
  const _0x1c2f22 = Number(node?.height);
  const _0x5032a6 = Number(node?.x);
  const _0x375fec = Number(node?.y);
  const _0x2734e9 = {};
  if (Number.isFinite(_0x55d5cb) && Number.isFinite(_0x1c2f22)) {
    Object.assign(_0x2734e9, {
      width: _0x55d5cb,
      height: _0x1c2f22
    });
  }
  if (Number.isFinite(_0x5032a6) && Number.isFinite(_0x375fec)) {
    Object.assign(_0x2734e9, {
      x: _0x5032a6,
      y: _0x375fec
    });
  }
  if (Object.keys(_0x2734e9).length) {
    return _0x2734e9;
  } else {
    return null;
  }
}
export function createNodeGeometryOverlay(_0xcc10b7, _0x20ae6d) {
  const _0x2e31b1 = _0xcc10b7 && typeof _0xcc10b7 === "object" ? _0xcc10b7 : {};
  if (!_0x20ae6d || typeof _0x20ae6d !== "object") {
    return _0x2e31b1;
  }
  let _0xe986d5 = null;
  for (const [_0x21cc61, _0x339cb5] of Object.entries(_0x20ae6d)) {
    const _0x56dcad = _0x2e31b1[_0x21cc61];
    const overrideSize = normalizeOverrideSize(_0x339cb5);
    if (!_0x56dcad || !overrideSize) {
      continue;
    }
    if (!_0xe986d5) {
      _0xe986d5 = Object.create(_0x2e31b1);
    }
    Object.defineProperty(_0xe986d5, _0x21cc61, {
      configurable: true,
      enumerable: true,
      value: {
        ..._0x56dcad,
        ...overrideSize
      },
      writable: true
    });
  }
  return _0xe986d5 || _0x2e31b1;
}
