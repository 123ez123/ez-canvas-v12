export function clientToViewportNdc(_0x23ff05, _0x14deac, node) {
  if (!(node.width > 0) || !(node.height > 0)) {
    return null;
  }
  return {
    x: (_0x23ff05 - node.left) / node.width * 2 - 1,
    y: 1 - (_0x14deac - node.top) / node.height * 2
  };
}
export function ndcToViewportPoint(_0x3e98e8, node) {
  if (_0x3e98e8.z < -1 || _0x3e98e8.z > 1) {
    return null;
  }
  return {
    x: (_0x3e98e8.x + 1) * node.width / 2,
    y: (1 - _0x3e98e8.y) * node.height / 2
  };
}
export function intersectRayWithAxisPlane(_0x5e307c, _0x2d44ea, _0x3fe22c, _0x462229) {
  if (Math.abs(_0x2d44ea[_0x3fe22c]) < 1e-7) {
    return null;
  }
  const _0x1ac551 = (_0x462229 - _0x5e307c[_0x3fe22c]) / _0x2d44ea[_0x3fe22c];
  if (_0x1ac551 < 0 || _0x1ac551 > 10000) {
    return null;
  }
  return _0x5e307c.map((_0x33edde, _0x2db2aa) => _0x33edde + _0x2d44ea[_0x2db2aa] * _0x1ac551);
}
export function adjustSpatialCamera(_0x2df9b1, _0x45a423, _0x3c4720, _0x19b802 = false) {
  const _0x2cf73d = structuredClone(_0x2df9b1);
  const _0x15b84e = _0x2df9b1.target.map((_0x46dacf, _0x1435a1) => _0x46dacf - _0x2df9b1.position[_0x1435a1]);
  const _0x5e9920 = Math.max(0.01, Math.hypot(..._0x15b84e));
  if (_0x19b802) {
    const _0x3e66c3 = Math.max(-_0x5e9920 * 0.8, Math.min(_0x5e9920 * 0.8, _0x3c4720 * _0x5e9920 * 0.002));
    _0x2cf73d.position = _0x2df9b1.position.map((_0x1bee5e, _0x844226) => _0x1bee5e + _0x15b84e[_0x844226] / _0x5e9920 * _0x3e66c3);
  } else {
    const _0x5042a4 = Math.atan2(_0x15b84e[0], _0x15b84e[2]) - _0x45a423 * 0.005;
    const _0x5ea551 = Math.max(-1.55, Math.min(1.55, Math.asin(_0x15b84e[1] / _0x5e9920) + _0x3c4720 * 0.005));
    _0x2cf73d.target = [Math.sin(_0x5042a4) * Math.cos(_0x5ea551), Math.sin(_0x5ea551), Math.cos(_0x5042a4) * Math.cos(_0x5ea551)].map((_0x5e4237, _0x2c0ded) => _0x2df9b1.position[_0x2c0ded] + _0x5e4237 * _0x5e9920);
  }
  return _0x2cf73d;
}
export function applyRelativeCameraPose(_0x484317, _0x4b6c77) {
  const _0x443210 = adjustSpatialCamera(_0x484317, -_0x4b6c77.rotation[1] / 0.005, _0x4b6c77.rotation[0] / 0.005);
  const _0x57b068 = _0x443210.target.map((_0xc88082, _0x4aa1c4) => _0xc88082 - _0x443210.position[_0x4aa1c4]);
  const _0x282ac6 = Math.hypot(..._0x57b068) || 1;
  const _0x2b73d9 = _0x57b068.map(_0x3a6f48 => _0x3a6f48 / _0x282ac6);
  const _0x573b3a = Math.hypot(_0x2b73d9[0], _0x2b73d9[2]) || 1;
  const _0x3ae5f8 = [-_0x2b73d9[2] / _0x573b3a, 0, _0x2b73d9[0] / _0x573b3a];
  const _0xd37b4a = _0x2b73d9.map((_0x1b8b96, _0x1220f4) => _0x3ae5f8[_0x1220f4] * _0x4b6c77.translation[0] - _0x1b8b96 * _0x4b6c77.translation[2] + (_0x1220f4 === 1 ? _0x4b6c77.translation[1] : 0));
  _0x443210.position = _0x443210.position.map((_0x27ee4e, _0x7c263d) => _0x27ee4e + _0xd37b4a[_0x7c263d]);
  _0x443210.target = _0x443210.target.map((_0x4dd87a, _0x407571) => _0x4dd87a + _0xd37b4a[_0x407571]);
  _0x443210.roll = (_0x484317.roll || 0) + _0x4b6c77.rotation[2];
  return _0x443210;
}
